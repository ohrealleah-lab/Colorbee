import ColorbeeCore
import CoreGraphics
import Foundation
@testable import Colorbee

/// The rules that must always hold (stage 32), in plain words for the report.
@MainActor
enum MonkeyRules {
    /// What one step can hold in history at most: a crop or resize keeps every layer and mask twice.
    static func stepBytes(_ canvas: Canvas) -> Int {
        2 * (canvas.layers.count + canvas.layers.compactMap(\.mask).count) * canvas.size.width * canvas.size.height * 4
    }

    /// After every step: the document is sound. `slack` is the most one step could have held earlier in the episode,
    /// since a step that shrank the picture still holds the bigger layers it replaced.
    static func checkDocument(_ editor: Editor, slack: Int = 0) throws(MonkeyFailure) {
        let canvas = editor.canvas
        guard !canvas.layers.isEmpty, canvas.layers.indices.contains(canvas.activeLayerIndex) else {
            throw MonkeyFailure(rule: "The active layer went missing", detail: "Active layer \(canvas.activeLayerIndex) of \(canvas.layers.count).")
        }
        for layer in canvas.layers + canvas.layers.compactMap(\.mask) where layer.buffer.size != canvas.size {
            throw MonkeyFailure(rule: "A layer isn't the picture's size",
                                detail: "\"\(layer.name)\" is \(layer.buffer.size.width) × \(layer.buffer.size.height); the picture is \(canvas.size.width) × \(canvas.size.height).")
        }
        // Every group's layers sit just below its row, and nothing names a group that isn't there.
        let ids = Set(canvas.layers.map(\.id))
        for layer in canvas.layers {
            if let group = layer.groupID, !ids.contains(group) || canvas.layers.first(where: { $0.id == group })?.isGroup != true {
                throw MonkeyFailure(rule: "A layer is in a group that doesn't exist", detail: "\"\(layer.name)\" names a group that isn't in the list.")
            }
        }
        for (index, group) in canvas.layers.enumerated() where group.isGroup {
            let members = canvas.layers.filter { canvas.ancestors(of: $0).contains { $0 === group } }.map(\.id)
            guard Array(canvas.layers[canvas.memberRange(ofGroupAt: index)]).map(\.id) == members else {
                throw MonkeyFailure(rule: "A group's layers came apart", detail: "\"\(group.name)\"'s layers aren't all just below it.")
            }
        }
        // A text layer is always its words drawn, so editing it can never lose anything.
        for layer in canvas.layers {
            guard let text = layer.text, text.isUpright, text.hasFont else { continue }
            guard layer.buffer.contentHash() == text.drawn(size: canvas.size, colorSpace: canvas.colorSpace).contentHash() else {
                throw MonkeyFailure(rule: "A text layer's pixels don't match its words", detail: "\"\(layer.name)\" shows something other than its text.")
            }
        }
        try checkReferences(editor)
        let history = editor.history
        // Pictures here are tiny, so one step (a crop holds every layer twice) is a few MB at most; the old 64 MB slack
        // let a history that never spilled pass (review AH, finding 3). The rare larger pictures need more.
        if history.byteCount > history.byteBudget + max(8 << 20, stepBytes(canvas), slack) {
            throw MonkeyFailure(rule: "History went over its memory budget", detail: "\(history.byteCount >> 20) MB held, budget \(history.byteBudget >> 20) MB.")
        }
    }

    /// What points at a layer or the picture still finds it (monkey gaps, R12): a stale one crashes much later than the
    /// step that left it, which makes it hard to find by hand.
    static func checkReferences(_ editor: Editor) throws(MonkeyFailure) {
        let canvas = editor.canvas
        let ids = Set(canvas.layers.map(\.id) + canvas.layers.compactMap(\.mask?.id))
        if let mask = canvas.selection.marquee, mask.bounds.intersection(canvas.bounds) != mask.bounds {
            throw MonkeyFailure(rule: "The selection reaches past the picture", detail: "It covers \(mask.bounds); the picture is \(canvas.size.width) × \(canvas.size.height).")
        }
        if let floating = canvas.selection.floating, !ids.contains(floating.layerID) {
            throw MonkeyFailure(rule: "A floating piece belongs to a layer that's gone", detail: "Layer \(floating.layerID.rawValue) isn't in the list.")
        }
        if let missing = editor.otherChosenLayerIDs.first(where: { !ids.contains($0) }) {
            throw MonkeyFailure(rule: "A chosen layer is gone", detail: "Layer \(missing.rawValue) is still chosen but isn't in the list.")
        }
        if let text = editor.pendingText, let id = text.layerID, !ids.contains(id) {
            throw MonkeyFailure(rule: "An open text box edits a layer that's gone", detail: "Layer \(id.rawValue) isn't in the list.")
        }
    }

    /// Each page, in order, with its History's revision and undo count, to tell what a step recorded.
    static func pageHistories(of editor: Editor) -> [(page: ObjectIdentifier, revision: Int, undoCount: Int)] {
        editor.pages.pages.map { (ObjectIdentifier($0), $0.history.revision, $0.history.undoCount) }
    }

    /// The document is marked edited exactly when its history changes (CLAUDE.md; monkey gaps, R9): a change that isn't
    /// marked isn't autosaved, and closing doesn't ask. A step added or undone, or pages added, removed or moved, must
    /// mark it; nothing recorded must not. (A preview step taken back by Cancel, or older steps written to disk, change
    /// the history without changing the picture, so either is fine then. An undo and its redo in one burst of input mark it
    /// twice but leave it as it was, `leftMarked` false: monkey, 2026-12-08.)
    static func checkMarked(_ editor: Editor, before: [(page: ObjectIdentifier, revision: Int, undoCount: Int)], marked: Bool,
                            leftMarked: Bool) throws(MonkeyFailure) {
        let now = pageHistories(of: editor)
        let samePages = now.map(\.page) == before.map(\.page)
        let stepped = !samePages || zip(now, before).contains { $0.revision != $1.revision && $0.undoCount != $1.undoCount }
        let recorded = !samePages || zip(now, before).contains { $0.revision != $1.revision }
        if stepped, !marked {
            throw MonkeyFailure(rule: "A change wasn't marked as edited",
                                detail: samePages ? "History changed, but the document wasn't told, so autosave wouldn't save it and closing wouldn't ask."
                                    : "The pages changed, but the document wasn't told, so autosave wouldn't save it and closing wouldn't ask.")
        }
        if !recorded, marked, leftMarked {
            throw MonkeyFailure(rule: "The document was marked edited with nothing changed", detail: "History recorded nothing, but closing would now ask to save.")
        }
    }

    /// Each locked layer's pixels and mask, and which of its pixels are clear if its transparent pixels are locked.
    static func lockedLayers(of canvas: Canvas) -> [LayerID: (pixels: Int, mask: Int, clear: [Bool]?)] {
        var locked: [LayerID: (pixels: Int, mask: Int, clear: [Bool]?)] = [:]
        // Allowed (§23, 2026-11-22): a floating piece belongs to the layer it was lifted from, so placing it there isn't a
        // change to a layer locked meanwhile; a text layer's new words need a new outline.
        let floatingOn = canvas.selection.floating?.layerID
        for layer in canvas.layers where layer.isPixelLayer && (floatingOn == nil || layer.id != floatingOn && layer.mask?.id != floatingOn) {
            let fully = canvas.isLocked(layer), clear = canvas.locksTransparency(layer) && layer.text == nil
            guard fully || clear else { continue }
            locked[layer.id] = (fully ? layer.buffer.contentHash() : 0, fully ? layer.mask?.buffer.contentHash() ?? 0 : 0,
                                clear && !fully ? layer.buffer.pixels(in: canvas.bounds).map { $0.a == 0 } : nil)
        }
        return locked
    }

    /// A locked layer is as it was, mask too; on a layer whose transparent pixels are locked, they're still clear
    /// (monkey gaps, R10). The lock is how Leah protects a layer.
    static func checkLocks(before: [LayerID: (pixels: Int, mask: Int, clear: [Bool]?)], canvas: Canvas, step: MonkeyStep) throws(MonkeyFailure) {
        for layer in canvas.layers {
            guard let was = before[layer.id] else { continue }
            if let clear = was.clear {
                // Merging onto such a layer makes a new combined picture, so it may paint there (§23, 2026-11-22); Align and
                // Distribute move its outline with it (§23, 2026-11-23).
                guard canvas.locksTransparency(layer), !canvas.isLocked(layer), layer.text == nil,
                      !step.merges, !step.movesLayers else { continue }
                let pixels = layer.buffer.pixels(in: canvas.bounds)
                if let index = clear.indices.first(where: { clear[$0] && pixels[$0].a != 0 }) {
                    throw MonkeyFailure(rule: "Paint landed on a layer's locked transparent pixels",
                                        detail: "\(step) put paint on \"\(layer.name)\" at (\(index % canvas.size.width), \(index / canvas.size.width)), which was clear.")
                }
            } else if canvas.isLocked(layer) {
                if layer.buffer.contentHash() != was.pixels {
                    throw MonkeyFailure(rule: "A locked layer changed", detail: "\(step) changed \"\(layer.name)\"'s pixels.")
                }
                if (layer.mask?.buffer.contentHash() ?? 0) != was.mask {
                    throw MonkeyFailure(rule: "A locked layer's mask changed", detail: "\(step) changed \"\(layer.name)\"'s mask.")
                }
            }
        }
    }

    /// Each page's History revision, undo count and snapshot count, by page.
    static func histories(of editor: Editor) -> [UUID: (revision: Int, undoCount: Int, snapshots: Int)] {
        Dictionary(uniqueKeysWithValues: editor.pages.pages.map { ($0.id, ($0.history.revision, $0.history.undoCount, $0.history.snapshots.count)) })
    }

    /// After a redaction step: no page it changed keeps snapshots that show what was redacted (Leah, 2026-11-01), on
    /// any page an Auto-Redact reached too. With nothing redacted (Cancel, or nothing to cover), no page lost a
    /// snapshot or gained a step, except the page `placing` a floating piece first, which is a step of its own when it
    /// can't join the step that made it.
    static func checkRedacted(_ editor: Editor, before: [UUID: (revision: Int, undoCount: Int, snapshots: Int)],
                              redacted: Bool, placing: UUID?) throws(MonkeyFailure) {
        for (index, page) in editor.pages.pages.enumerated() {
            guard let was = before[page.id] else { continue }
            let history = page.history
            if redacted {
                guard history.revision == was.revision || history.snapshots.isEmpty else {
                    throw MonkeyFailure(rule: "A redaction left History Snapshots",
                                        detail: "\(history.snapshots.count) snapshots on page \(index + 1) still show what was redacted.")
                }
            } else {
                let steps = history.undoCount - was.undoCount
                guard history.snapshots.count == was.snapshots, steps == 0 || (steps == 1 && page.id == placing) else {
                    throw MonkeyFailure(rule: "A redaction that did nothing changed History",
                                        detail: "Page \(index + 1) had \(was.snapshots) snapshots and \(was.undoCount) steps; now \(history.snapshots.count) and \(history.undoCount).")
                }
            }
        }
    }

    /// After a redaction (monkey gaps, R1): no layer it changed is still a text layer, still has a name Colorbee made from
    /// those words, or has a mask named with words its layer's name doesn't hold. A name typed by hand is the person's
    /// own and stays (2026-10-31, "Names"). The saved project holds the words nowhere unless a name or a layer it didn't
    /// touch still does.
    static func checkNothingLeft(_ editor: Editor, redacted: [Layer], words: [LayerID: String], namedFromWords: Set<LayerID>) throws(MonkeyFailure) {
        let canvas = editor.canvas
        var gone: [String] = []
        for layer in redacted {
            guard let text = words[layer.id], text.count >= 2 else { continue }
            if layer.text != nil {
                throw MonkeyFailure(rule: "A redacted text layer kept its words", detail: "\"\(layer.name)\" is still a text layer.")
            }
            if namedFromWords.contains(layer.id), layer.name.contains(text) {
                throw MonkeyFailure(rule: "Redacted words survive in a layer's name", detail: "\"\(layer.name)\" still names \"\(text)\".")
            }
            if let mask = layer.mask, mask.name.contains(text), !layer.name.contains(text) {
                throw MonkeyFailure(rule: "Redacted words survive in a layer's name", detail: "\"\(layer.name)\"'s mask \"\(mask.name)\" still names \"\(text)\".")
            }
            gone.append(text)
        }
        let kept = canvas.layers.flatMap { [$0.name, $0.mask?.name ?? "", $0.text?.spec.text ?? ""] }
        let lost = gone.filter { text in text.count >= 4 && !kept.contains { $0.contains(text) } }
        guard !lost.isEmpty else { return }
        let data: Data
        do { data = try ProjectFile.encode(canvas) } catch { return }
        for text in lost where data.range(of: Data(text.utf8)) != nil {
            throw MonkeyFailure(rule: "Redacted words survive in the saved project", detail: "\"\(text)\" is still in the file.")
        }
    }

    /// Adjust Photo is drawn on screen by its own shader and in exports by the core: written apart, so agreeing is real
    /// evidence the math is right. Checked on the photo-like picture `ScreenMatchesExportTests` uses. Once the screen
    /// blurred as the export does (2026-11-10), 300 random settings differed at worst by an average of 0.56 and 0.4% of
    /// values by more than 12; the limits are about twice that. A single value can differ by far more where a narrow
    /// Point Color range turns a level's difference into all or nothing, so the largest isn't limited. A control that's
    /// missing or wrong differs by about as much as it changes the picture, far past the limits.
    static func checkShowsAsExported(_ edit: PhotoEdit) throws(MonkeyFailure) {
        let editor = ScreenMatchesExportTests.picture()
        editor.addAdjustmentLayer(.photo(edit), named: "Adjust Photo")
        // The screen reads Adjust Photo's colors from a table of points and blends between them; exports work each color
        // out exactly. Where the settings are steep (a squeezed tone curve, or Brightness, Contrast and Exposure all near
        // their ends), a level's difference becomes many: the 8-hour run of 2026-11-10 found two such, 1 in many
        // thousands. Steep settings get wider limits, and very steep ones (a Point Color over Warmth moved one level by 14;
        // monkey, 2026-11-30) a wider average still.
        try compare(screen: ScreenMatchesExportTests.screen(editor.canvas), export: editor.canvas.flattened(), steepness: steepness(of: edit))
    }

    /// The most one level of input moves any channel of the output, along ramps of gray and of six colors.
    static func steepness(of edit: PhotoEdit) -> Int {
        let transform = edit.colorTransform
        var steepest = 0
        for (r, g, b) in [(1.0, 1.0, 1.0), (1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0), (0, 1, 1), (1, 0, 1)] {
            var last: Pixel?
            for level in 0...255 {
                let v = Double(level)
                let out = transform(Pixel(r: UInt8(v * r), g: UInt8(v * g), b: UInt8(v * b)))
                if let last {
                    steepest = max(steepest, abs(Int(out.r) - Int(last.r)), abs(Int(out.g) - Int(last.g)), abs(Int(out.b) - Int(last.b)))
                }
                last = out
            }
        }
        return steepest
    }

    static func compare(screen: PixelBuffer, export: PixelBuffer, steepness: Int = 0) throws(MonkeyFailure) {
        let steep = steepness >= 4
        let mismatch = ScreenMatchesExportTests.difference(screen, export)
        var farOff = 0
        for y in 0..<export.height {
            for x in 0..<export.width {
                let p = screen[x, y], q = export[x, y]
                for (u, v) in [(p.r, q.r), (p.g, q.g), (p.b, q.b), (p.a, q.a)] where abs(Int(u) - Int(v)) > 12 { farOff += 1 }
            }
        }
        let share = Double(farOff) / Double(max(mismatch.count, 1)), allowedShare = steep ? 0.03 : 0.01, allowedAverage = steepness >= 10 ? 2 : steep ? 1.5 : 1
        guard mismatch.average <= allowedAverage, share <= allowedShare else {
            throw MonkeyFailure(rule: "Adjust Photo looks different on screen than exported",
                                detail: "Screen against export: \(mismatch), \(String(format: "%.1f", share * 100))% off by more than 12; "
                                    + "allowed average \(allowedAverage), \(Int(allowedShare * 100))%.")
        }
    }

    /// A PNG export, read back, is the picture exactly, in the document's colors (monkey gaps, R4). A partly see-through
    /// pixel may move by the rounding its opacity allows, since a PNG reader may premultiply.
    static func checkPNG(_ snapshot: SaveSnapshot, _ editor: Editor) throws(MonkeyFailure) {
        let canvas = editor.canvas
        let decoded: DecodedImage
        do {
            decoded = try ImageCodec.decode(try snapshot.encoded(as: .png))
        } catch {
            throw MonkeyFailure(rule: "Exporting a PNG failed", detail: "\(error)")
        }
        guard decoded.colorSpace.name == canvas.colorSpace.name else {
            throw MonkeyFailure(rule: "An exported PNG lost the picture's colors",
                                detail: "It's in \(decoded.colorSpace.name.map { "\($0)" } ?? "an unnamed profile"), not \(canvas.colorSpace.name.map { "\($0)" } ?? "?").")
        }
        let picture = editor.shownPicture, exported = decoded.buffer
        guard exported.width == picture.width, exported.height == picture.height else {
            throw MonkeyFailure(rule: "An exported PNG is the wrong size", detail: "\(exported.width) × \(exported.height), not \(picture.width) × \(picture.height).")
        }
        var apart = 0, first: (Int, Int, Pixel, Pixel)?
        for y in 0..<picture.height {
            for x in 0..<picture.width {
                let want = picture[x, y], got = exported[x, y]
                guard want.a > 0 || got.a > 0 else { continue }
                let slack = want.a == 255 ? 0 : max(1, 255 / max(Int(want.a), 1))
                let off = max(abs(Int(want.r) - Int(got.r)), abs(Int(want.g) - Int(got.g)), abs(Int(want.b) - Int(got.b)))
                if abs(Int(want.a) - Int(got.a)) > 0 || off > slack {
                    apart += 1
                    if first == nil { first = (x, y, want, got) }
                }
            }
        }
        if let (x, y, want, got) = first {
            throw MonkeyFailure(rule: "An exported PNG doesn't match the picture", detail: "\(apart) pixels differ; at (\(x), \(y)) \(got), not \(want).")
        }
    }

    /// A PDF export has every page, in order, each looking as its page does over white (monkey gaps, R4). A PDF reader
    /// draws in sRGB, so each page is compared after the same conversion, a shade or two apart at most.
    static func checkPDF(_ snapshot: SaveSnapshot, _ editor: Editor) throws(MonkeyFailure) {
        let data: Data
        do { data = try snapshot.encodedPDF() } catch { throw MonkeyFailure(rule: "Exporting a PDF failed", detail: "\(error)") }
        let count = (try? PDFPages.pageCount(data)) ?? 0
        guard count == editor.pages.pages.count else {
            throw MonkeyFailure(rule: "An exported PDF has the wrong pages", detail: "\(count) pages, not \(editor.pages.pages.count).")
        }
        guard let sRGB = CGColorSpace(name: CGColorSpace.sRGB) else { return }
        for (index, page) in editor.pages.pages.enumerated() {
            let picture = page === editor.page ? editor.canvas : (try? page.projectData()).flatMap { try? ProjectFile.decode($0) }
            guard let picture else { continue }
            let flat = page === editor.page ? editor.shownPicture : picture.flattened()
            let overWhite = PixelBuffer(width: flat.width, height: flat.height)
            for y in 0..<flat.height {
                let source = flat.row(y), target = overWhite.row(y)
                for x in 0..<flat.width {
                    let p = source[x], alpha = Int(p.a), white = 255 * (255 - alpha) + 127
                    target[x] = Pixel(r: UInt8((Int(p.r) * alpha + white) / 255), g: UInt8((Int(p.g) * alpha + white) / 255),
                                      b: UInt8((Int(p.b) * alpha + white) / 255))
                }
            }
            let expected: PixelBuffer, drawn: PixelBuffer
            do {
                expected = try ImageCodec.converted(overWhite, from: picture.colorSpace, to: sRGB)
                drawn = try PDFPages.render(data, page: index, resolution: page.resolution).canvas.flattened()
            } catch {
                throw MonkeyFailure(rule: "Reading an exported PDF failed", detail: "Page \(index + 1): \(error)")
            }
            guard abs(drawn.width - expected.width) <= 1, abs(drawn.height - expected.height) <= 1 else {
                throw MonkeyFailure(rule: "An exported PDF page is the wrong size",
                                    detail: "Page \(index + 1) is \(drawn.width) × \(drawn.height), not \(expected.width) × \(expected.height).")
            }
            var total = 0, farOff = 0, values = 0
            for y in 0..<min(drawn.height, expected.height) {
                for x in 0..<min(drawn.width, expected.width) {
                    let p = drawn[x, y], q = expected[x, y]
                    for (u, v) in [(p.r, q.r), (p.g, q.g), (p.b, q.b)] {
                        let d = abs(Int(u) - Int(v))
                        total += d
                        values += 1
                        if d > 12 { farOff += 1 }
                    }
                }
            }
            let average = Double(total) / Double(max(values, 1)), share = Double(farOff) / Double(max(values, 1))
            guard average <= 2, share <= 0.01 else {
                throw MonkeyFailure(rule: "An exported PDF page doesn't look like its page",
                                    detail: "Page \(index + 1): average \(String(format: "%.2f", average)) apart, \(String(format: "%.1f", share * 100))% by more than 12.")
            }
        }
    }

    /// Nothing the monkey applied became Leah's "last used" Adjust Photo settings.
    static func checkLastPhoto(was: PhotoEdit?) throws(MonkeyFailure) {
        guard PhotoSettingsStore.shared.last == was else {
            throw MonkeyFailure(rule: "The monkey changed the last Adjust Photo settings", detail: "Same as Last would now use the monkey's.")
        }
    }

    /// Each pixel layer's pixels, to compare with after a redaction.
    static func pixels(of canvas: Canvas) -> [LayerID: [Pixel]] {
        Dictionary(uniqueKeysWithValues: canvas.layers.filter(\.isPixelLayer).map { ($0.id, $0.buffer.pixels(in: canvas.bounds)) })
    }

    /// The layers that had something under `area` before the redaction.
    static func layersUnder(_ area: SelectionMask, in canvas: Canvas, before: [LayerID: [Pixel]]) -> [Layer] {
        canvas.layers.filter { layer in
            guard let pixels = before[layer.id] else { return false }
            return points(of: area).contains { pixels[$0.y * canvas.size.width + $0.x].a > 0 }
        }
    }

    private static func points(of area: SelectionMask) -> [IntPoint] {
        var points: [IntPoint] = []
        for y in area.bounds.minY..<area.bounds.maxY {
            for x in area.bounds.minX..<area.bounds.maxX where area[x, y] > 0 { points.append(IntPoint(x: x, y: y)) }
        }
        return points
    }

    /// Whether two pixels look different by enough that blurring or pixelating them together must change something.
    private static func differ(_ a: Pixel, _ b: Pixel) -> Bool {
        if abs(Int(a.a) - Int(b.a)) >= 8 { return true }
        guard a.a >= 128, b.a >= 128 else { return false }
        return max(abs(Int(a.r) - Int(b.r)), abs(Int(a.g) - Int(b.g)), abs(Int(a.b) - Int(b.b))) >= 8
    }

    /// After a redaction: what's under the area is really covered on every layer, hidden ones too. A Solid Fill leaves
    /// only its color on a layer that had anything there. Blur and Pixelate can only be told apart from nothing where
    /// the layer wasn't flat, and need `before`; without it (a floating piece was placed first) they aren't checked.
    /// Both work on each separate piece of the area by itself (AC-8), so a piece that's flat stays as it was.
    static func checkCovered(_ canvas: Canvas, area: SelectionMask, effect: Effect, before: [LayerID: [Pixel]]) throws(MonkeyFailure) {
        let inArea = points(of: area), width = canvas.size.width
        let pieces = switch effect {
        case .gaussianBlur, .pixelate: area.hardened().connectedRegions().map(points(of:))
        default: [[IntPoint]]()
        }
        for layer in canvas.layers where layer.isPixelLayer {
            if case .solidFill(let color) = effect {
                let left = inArea.first { point in
                    let pixel = layer.buffer[point.x, point.y]
                    return pixel.a > 0 && pixel != color
                }
                if let left {
                    throw MonkeyFailure(rule: "A redaction left pixels showing",
                                        detail: "\"\(layer.name)\" still has something other than the fill at (\(left.x), \(left.y)).")
                }
                continue
            }
            guard let was = before[layer.id] else { continue }
            let mustChange: Bool
            switch effect {
            case .pixelate(let cellSize):
                // A cell averages only the part of it in one piece (monkey, 2026-12-02).
                mustChange = pieces.contains { piece in
                    Dictionary(grouping: piece) { IntPoint(x: $0.x / cellSize, y: $0.y / cellSize) }.values.contains { cell in
                        cell.dropFirst().contains { differ(was[$0.y * width + $0.x], was[cell[0].y * width + cell[0].x]) }
                    }
                }
            case .gaussianBlur:
                mustChange = pieces.contains { piece in
                    guard let first = piece.first else { return false }
                    return piece.contains { differ(was[$0.y * width + $0.x], was[first.y * width + first.x]) }
                }
            default:
                continue
            }
            let changed = inArea.contains { layer.buffer[$0.x, $0.y] != was[$0.y * width + $0.x] }
            if mustChange, !changed {
                throw MonkeyFailure(rule: "A redaction skipped a layer", detail: "\"\(layer.name)\" had something under \(effect.name) and didn't change.")
            }
        }
    }

    /// `checkCovered` for everything the newest redaction reports, on whichever pages it reached.
    static func checkCovered(_ editor: Editor, before: [LayerID: [Pixel]]) throws(MonkeyFailure) {
        for record in editor.lastRedaction {
            guard let page = editor.pages.pages.first(where: { $0.id == record.page }) else { continue }
            if page === editor.page {
                try checkCovered(editor.canvas, area: record.area, effect: record.effect, before: before)
            } else if let canvas = (try? page.projectData()).flatMap({ try? ProjectFile.decode($0) }) {
                try checkCovered(canvas, area: record.area, effect: record.effect, before: [:])
            }
        }
    }

    /// What an open shape or text box is, if placing it is certain to leave a step: words on a text layer of their own,
    /// or a plain outline in Color 1 between two points well inside the picture, on a layer that can take it.
    static func certainToLand(_ editor: Editor) -> String? {
        if let text = editor.pendingText, editor.textIsEditable, text.layerID == nil, !text.string.isEmpty { return "text" }
        guard let shape = editor.pendingShape, !shape.swapped, !shape.isBuilding, editor.shapeOutline != nil else { return nil }
        let canvas = editor.canvas, layer = canvas.activeLayer
        guard canvas.bounds.contains(IntPoint(x: Int(shape.start.x), y: Int(shape.start.y))),
              canvas.bounds.contains(IntPoint(x: Int(shape.end.x), y: Int(shape.end.y))),
              abs(shape.start.x - shape.end.x) >= 4, abs(shape.start.y - shape.end.y) >= 4,
              layer.isPixelLayer, !canvas.isLocked(layer), !canvas.isHidden(layer), !canvas.locksTransparency(layer),
              !canvas.editsMask else { return nil }
        // Placing it records nothing if it changes nothing: Color 1 on a picture already that color, inside the
        // selection (monkey, 2026-11-23 overnight).
        guard let spec = editor.pendingShapeSpec,
              let drawn = ShapeRenderer.render(spec, colorSpace: canvas.colorSpace, clippedTo: canvas.bounds) else { return nil }
        let marquee = canvas.selection.marquee
        let changes = (0..<drawn.pixels.height).contains { y in
            (0..<drawn.pixels.width).contains { x in
                let pixel = drawn.pixels[x, y], at = IntPoint(x: drawn.origin.x + x, y: drawn.origin.y + y)
                return pixel.a > 0 && (marquee.map { $0[at.x, at.y] > 0 } ?? true)
                    && layer.buffer[at.x, at.y] != Pixel(r: pixel.r, g: pixel.g, b: pixel.b)
            }
        }
        return changes ? "shape" : nil
    }

    /// An open object that's gone must be in history. Not after Undo or Esc, which discard an open shape, or after a new shape
    /// or text: its settings land on the open one first, and None or Editable off can rightly leave nothing to place.
    static func checkLanded(_ editor: Editor, open: String?, step: MonkeyStep, page: Page, revisionBefore: Int) throws(MonkeyFailure) {
        switch step {
        case .undo, .escape, .shape, .text: return
        default: break
        }
        guard let open, editor.pendingShape == nil, editor.pendingText == nil, page.history.revision == revisionBefore else { return }
        throw MonkeyFailure(rule: "A \(open) left open vanished", detail: "\(step) closed it, but nothing was placed.")
    }

    /// After Forget History (monkey gaps, R1b): no page can undo, redo or go to a snapshot, no page change can be undone
    /// or redone (bringing back a deleted page), the picture is as it was, and Before/After's As Opened is the picture
    /// now on every page (review AH, finding 7).
    static func checkForgotten(_ editor: Editor, before: [String]?) throws(MonkeyFailure) {
        for (index, page) in editor.pages.pages.enumerated() {
            let history = page.history
            guard history.undoCount == 0, history.redoActionName == nil, history.snapshots.isEmpty else {
                throw MonkeyFailure(rule: "Forget History left something behind",
                                    detail: "Page \(index + 1) can still undo, redo or go to a snapshot.")
            }
        }
        guard editor.undoActionName == nil, editor.redoActionName == nil, editor.pages.restorablePages.isEmpty else {
            throw MonkeyFailure(rule: "Forget History left something behind",
                                detail: "Undo or Redo can still bring back \(editor.undoActionName ?? editor.redoActionName ?? "a deleted page").")
        }
        guard let before else { return }
        if before != layerStates(of: editor.canvas, floatingOn: nil) {
            throw MonkeyFailure(rule: "Forget History changed the picture", detail: UndoTracker.difference(before, layerStates(of: editor.canvas, floatingOn: nil)))
        }
        for (index, page) in editor.pages.pages.enumerated() {
            let opened: PixelBuffer?, now: PixelBuffer?
            if page === editor.page {
                (opened, now) = (editor.asOpened, editor.canvas.flattened())
            } else {
                guard let memory = editor.pageMemory[page.id] else { continue }
                opened = memory.opened.flattened
                now = (try? page.projectData()).flatMap { try? ProjectFile.decode($0) }?.flattened()
            }
            guard let opened, let now, shownHash(opened) == shownHash(now) else {
                throw MonkeyFailure(rule: "Forget History kept an older As Opened picture",
                                    detail: "Before/After on page \(index + 1) can still show the picture as it was.")
            }
        }
    }

    /// A picture's hash as it shows: a fully clear pixel's color can't be seen, and a save may keep a leftover one.
    static func shownHash(_ buffer: PixelBuffer) -> Int {
        var hasher = Hasher()
        for y in 0..<buffer.height {
            for x in 0..<buffer.width {
                let pixel = buffer[x, y]
                hasher.combine(pixel.a == 0 ? Pixel.clear : pixel)
            }
        }
        return hasher.finalize()
    }

    /// The size, then each layer's state with its id; a layer a piece floats on (or whose mask it floats on) without its
    /// pixels, since saving stamps the piece in.
    static func layerStates(of canvas: Canvas, floatingOn: LayerID?) -> [String] {
        ["\(canvas.size.width) × \(canvas.size.height)"] + canvas.layers.map { layer in
            state(of: layer, pixels: floatingOn == nil || (layer.id != floatingOn && layer.mask?.id != floatingOn)) + "|\(layer.id.rawValue)"
        }
    }

    /// The marquee or floating piece, as text (monkey gaps, R3): a floating piece's pixels live only here until placed.
    static func selectionState(of canvas: Canvas) -> String {
        if let floating = canvas.selection.floating {
            return "a floating piece on layer \(floating.layerID.rawValue) at \(floating.destination), pixels \(floating.pixels.contentHash())"
        }
        guard let mask = canvas.selection.marquee else { return "no selection" }
        var hasher = Hasher()
        for y in mask.bounds.minY..<mask.bounds.maxY {
            for x in mask.bounds.minX..<mask.bounds.maxX { hasher.combine(mask[x, y]) }
        }
        return "a marquee over \(mask.bounds), \(hasher.finalize())"
    }

    /// A layer's pixels, mask and settings, as text, for comparing.
    static func state(of layer: Layer, pixels: Bool) -> String {
        var words = "\(layer.name)|\(layer.isVisible)|\(layer.opacity)|\(layer.blendMode.rawValue)|\(layer.isLocked)|\(layer.locksTransparency)"
        // An adjustment by its hash: the dictionaries inside Adjust Photo's settings print in no fixed order.
        words += "|\(layer.clipsToLayerBelow)|\(layer.passesThrough)|\(layer.groupID.map { "\($0.rawValue)" } ?? "-")|\(layer.adjustment.map { "\($0.hashValue)" } ?? "-")"
        // Whether a mask is on means nothing without one, and isn't saved then.
        words += "|\(layer.text.map { "\($0)" } ?? "-")|\(layer.mask == nil || layer.maskEnabled)"
        if pixels {
            words += "|\(layer.isPixelLayer ? layer.buffer.contentHash() : 0)|\(layer.mask.map { $0.buffer.contentHash() } ?? 0)"
        } else {
            words += "|\(layer.mask != nil)"
        }
        return words
    }

    /// A project reopened mid-way holds what was saved: as many pages, and the shown one with the same layers.
    static func checkSame(_ editor: Editor, _ reopened: Canvas, pages: (Int, Int)) throws(MonkeyFailure) {
        let saved = editor.canvas
        guard pages.0 == pages.1 else {
            throw MonkeyFailure(rule: "A saved project reopens with different pages", detail: "\(pages.1) pages came back, not \(pages.0).")
        }
        let floatingOn = saved.selection.floating?.layerID
        let before = saved.layers.map { state(of: $0, pixels: $0.id != floatingOn && $0.mask?.id != floatingOn) }
        let after = reopened.layers.map { state(of: $0, pixels: $0.id != floatingOn && $0.mask?.id != floatingOn) }
        guard shownHash(reopened.flattened()) == shownHash(editor.shownPicture) else {
            throw MonkeyFailure(rule: "A saved project reopens looking different", detail: "The page shown came back looking different.")
        }
        guard before == after else {
            throw MonkeyFailure(rule: "A saved project reopens with different layers", detail: "The page shown came back with different layers.")
        }
    }

    /// At the end: a saved project reopens the same, and the thumbnail matches the export.
    static func checkSaving(_ editor: Editor) throws(MonkeyFailure) {
        editor.placePendingObjects()
        let canvas = editor.canvas
        let flat = canvas.flattened()
        // Thumbnails are a quick sketch by design: they leave out blurs and sharpening (adjustments with no color
        // transform). They show a floating piece, and round where the export does (review round 11).
        // Posterize turns a rounding difference of one level into a whole step, so it's left out too.
        let sketched = canvas.shownLayers.contains { layer in
            guard let adjustment = layer.adjustment else { return false }
            if case .posterize = adjustment { return true }
            // Adjust Photo's detail and vignette are left out of thumbnails by design (stage 15), color noise reduction
            // too, which works with no slider moved.
            if case .photo(let edit) = adjustment,
               [.sharpness, .definition, .texture, .noiseReduction, .vignette, .grain].contains(where: { edit.adjustments[$0] != 0 })
                || (edit.detail?.color ?? 0) > 0 { return true }
            return adjustment.colorTransform == nil
        }
        if !sketched {
            let thumbnail = canvas.thumbnail(maxSide: max(canvas.size.width, canvas.size.height))
            let exported = flat.pixels(in: canvas.bounds)
            // Clear pixels' colors don't show, and a hue shift can magnify a lone pixel's rounding: a few are allowed.
            let apart = zip(thumbnail.pixels, exported).filter { a, b in
                let alphaA = Int(a.a), alphaB = Int(b.a)
                func shown(_ value: UInt8, _ alpha: Int) -> Int { Int(value) * alpha / 255 }
                return max(abs(shown(a.r, alphaA) - shown(b.r, alphaB)), abs(shown(a.g, alphaA) - shown(b.g, alphaB)),
                           abs(shown(a.b, alphaA) - shown(b.b, alphaB)), abs(alphaA - alphaB)) > 6
            }.count > 3
            guard !apart else {
                throw MonkeyFailure(rule: "The thumbnail doesn't match the export", detail: "The History and Layers thumbnails would show a different picture than Export writes.")
            }
        }
        let reopened: Canvas
        do {
            reopened = try ProjectFile.decode(try ProjectFile.encode(canvas))
        } catch {
            throw MonkeyFailure(rule: "Saving or reopening a project failed", detail: "\(error)")
        }
        guard shownHash(reopened.flattened()) == shownHash(flat) else {
            throw MonkeyFailure(rule: "A saved project reopens looking different", detail: "The reopened picture differs from what was saved.")
        }
        // Every layer as it was, hidden ones too (review Z, finding 2); a floating piece is saved stamped in, so its layer's
        // pixels are left out of the comparison.
        let floatingOn = canvas.selection.floating?.layerID
        let saved = canvas.layers.map { state(of: $0, pixels: $0.id != floatingOn && $0.mask?.id != floatingOn) }
        let back = reopened.layers.map { layer in
            state(of: layer, pixels: layer.id != floatingOn && layer.mask?.id != floatingOn)
        }
        guard reopened.layers.map(\.id) == canvas.layers.map(\.id), back == saved else {
            let first = saved.indices.first { $0 >= back.count || saved[$0] != back[$0] } ?? 0
            throw MonkeyFailure(rule: "A saved project reopens with different layers",
                                detail: "Layer \(first + 1) (\"\(canvas.layers[min(first, canvas.layers.count - 1)].name)\") came back changed.")
        }
    }
}
