import ColorbeeCore
import Foundation
@testable import Colorbee

/// A seeded random number generator, so every monkey episode can be replayed exactly.
struct MonkeyRandom: RandomNumberGenerator {
    private var state: UInt64

    init(seed: UInt64) { state = seed }

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }

    mutating func int(_ range: Range<Int>) -> Int { Int.random(in: range, using: &self) }
    mutating func int(_ range: ClosedRange<Int>) -> Int { Int.random(in: range, using: &self) }
    mutating func chance(_ odds: Double) -> Bool { Double.random(in: 0..<1, using: &self) < odds }
    mutating func pick<T>(_ items: [T]) -> T { items[int(0..<items.count)] }
}

/// A rule the monkey found broken: which one, and what it saw.
struct MonkeyFailure: Error {
    let rule: String
    let detail: String
}

/// One small document and the steps done to it (stage 32). `run` does them and checks the rules after each step, and
/// at the end saves, reopens, and undoes and redoes everything.
@MainActor
struct MonkeyEpisode {
    let seed: UInt64
    var width: Int
    var height: Int
    let background: Pixel
    var steps: [MonkeyStep] = []

    /// A new episode: a small picture, with no steps yet.
    static func random(seed: UInt64) -> MonkeyEpisode {
        var random = MonkeyRandom(seed: seed)
        var episode = MonkeyEpisode(seed: seed, width: random.int(24...140), height: random.int(24...100),
                                    background: random.pick([.white, Pixel(r: 200, g: 200, b: 200), Pixel(r: 30, g: 40, b: 60)]))
        if episode.large { (episode.width, episode.height) = (random.int(260...420), random.int(260...340)) }
        return episode
    }

    /// One episode in sixteen is past a 256-pixel undo tile both ways, as nearly every real picture is; they take about
    /// twenty times as long as the small ones. Two seeds, so one has a tiny history budget and one doesn't.
    var large: Bool { seed % 32 == 11 || seed % 32 == 12 }

    /// Every other episode's history gets a tiny budget, so it spills to disk and frees layers as a long session's
    /// would (monkey gaps, R6).
    var tinyHistory: Bool { seed % 2 == 0 }

    var start: String {
        "A new \(width) × \(height) picture, background \(String(format: "#%02X%02X%02X", background.r, background.g, background.b))"
            + (tinyHistory ? ", with a tiny history budget." : ".")
    }

    func makeEditor() -> Editor {
        let canvas = Canvas(size: IntSize(width: width, height: height), colorSpace: Canvas.defaultColorSpace, background: background)
        return Self.settled(Editor(pages: PageStack(pages: [Page(canvas: canvas, history: Editor.makeHistory())])))
    }

    /// Settings that are saved for real are set here directly, never through the controls that save them.
    private static func settled(_ editor: Editor) -> Editor {
        editor.textIsEditable = false
        editor.smoothing = 0
        return editor
    }

    /// The project saved and opened again, as `ImageDocument` reads one: the page shown is unparked, the rest wait.
    private static func reopened(_ data: Data) throws(MonkeyFailure) -> Editor {
        do {
            let (stored, current) = try ProjectFile.storedPages(data)
            let pages = try stored.map { try Page(stored: $0, history: Editor.makeHistory()) }
            try pages[current].unpark()
            return settled(Editor(pages: PageStack(pages: pages, currentIndex: current)))
        } catch {
            throw MonkeyFailure(rule: "Saving or reopening a project failed", detail: "\(error)")
        }
    }

    /// One page of a saved project, opened on its own for checking.
    private static func page(_ index: Int, of data: Data) throws(MonkeyFailure) -> Canvas {
        do {
            let (stored, _) = try ProjectFile.storedPages(data)
            let page = try Page(stored: stored[index], history: History(byteBudget: .max))
            try page.unpark()
            return page.canvas
        } catch {
            throw MonkeyFailure(rule: "Saving or reopening a project failed", detail: "\(error)")
        }
    }

    private static func project(_ editor: Editor) throws(MonkeyFailure) -> Data {
        do {
            return try editor.encodedProject()
        } catch {
            throw MonkeyFailure(rule: "Saving or reopening a project failed", detail: "\(error)")
        }
    }

    /// Chooses `count` random steps as it goes, from what the document has, checking the rules after each. On a broken
    /// rule, `steps` holds the steps up to it.
    mutating func explore(count: Int) async throws(MonkeyFailureAt) {
        var random = MonkeyRandom(seed: seed &* 31 &+ 7)
        var chosen: [MonkeyStep] = []
        let large = large
        defer { steps = chosen }
        try await withBudget {
            try await Self.drive(makeEditor(), finishing: true) { editor in
                guard chosen.count < count else { return nil }
                let step = MonkeyGenerator.step(&random, editor: editor, large: large)
                chosen.append(step)
                return step
            }
        }
    }

    /// Does the steps again, as they were, checking the rules after each.
    func run() async throws(MonkeyFailureAt) {
        var next = steps.makeIterator()
        try await withBudget {
            try await Self.drive(makeEditor(), finishing: true) { _ in next.next() }
        }
    }

    private func withBudget(_ body: () async throws -> Void) async throws(MonkeyFailureAt) {
        do {
            try await LastPhotoSettings.$frozenForTests.withValue(true) {
                try await HistoryBudget.$forTests.withValue(tinyHistory ? 256 << 10 : nil) { try await body() }
            }
        } catch let failure as MonkeyFailureAt {
            throw failure
        } catch {
            throw MonkeyFailureAt(failure: MonkeyFailure(rule: "The monkey itself failed", detail: "\(error)"), steps: 0)
        }
    }

    /// A save taken in the background while editing goes on (monkey gaps, R5): what it must hold, and when to check.
    private struct BackgroundSave {
        /// Encoding starts when the copy is taken and runs while the next steps edit (review AH, finding 4).
        let encoding: Task<Data, Error>
        let look: Int
        let layers: [String]
        let floatingOn: LayerID?
        let pages: Int
        let due: Int
    }

    /// Does each step `next` gives, checking the rules after each, until it gives nil; then, if `finishing`, the checks
    /// at the end.
    static func drive(_ start: Editor, finishing: Bool, next: (Editor) -> MonkeyStep?) async throws(MonkeyFailureAt) {
        var editor = start
        var tracker = UndoTracker(editor: editor)
        var done = 0
        // Pages left while nothing floated, as they were, to compare when they're shown again (monkey gaps, R2).
        var leftPages: [(page: Page, layers: [String])] = []
        // Each text layer's words, so a redaction can be checked for leaving them anywhere (monkey gaps, R1).
        var words: [LayerID: String] = [:]
        /// Layers whose name Colorbee made from their words, as of the last step: only those names does redaction change.
        var namedFromWords: Set<LayerID> = []
        var pendingSave: BackgroundSave?
        var largestStep = 0
        let lastPhoto = PhotoSettingsStore.shared.last
        // How each History Snapshot looked when taken, to check going to it gives that back (monkey gaps, R7).
        var snapshotLooks: [UUID: [String]] = [:]
        // Each time the document says it was edited (monkey gaps, R9): what autosave and closing go by.
        let marks = MarkCounter()
        marks.watch(editor)
        MonkeyStep.copied = nil
        MonkeyStep.inputFailure = nil
        MonkeyLeaks.note(editor)
        // The canvas view raw input goes to holds its editor; it goes with the episode.
        defer { MonkeyCanvas.reset() }

        func checkPendingSave(force: Bool) async throws(MonkeyFailure) {
            guard let save = pendingSave, force || done >= save.due else { return }
            pendingSave = nil
            let data: Data
            do {
                data = try await save.encoding.value
            } catch {
                throw MonkeyFailure(rule: "Saving in the background failed", detail: "\(error)")
            }
            let (stored, current) = (try? ProjectFile.storedPages(data)) ?? ([], 0)
            guard stored.count == save.pages else {
                throw MonkeyFailure(rule: "A background save kept the wrong pages", detail: "\(stored.count) pages, not \(save.pages).")
            }
            let canvas = try page(current, of: data)
            let floatingOn = save.layers.isEmpty ? nil : save.floatingOn
            let layers = MonkeyRules.layerStates(of: canvas, floatingOn: floatingOn)
            guard layers == save.layers else {
                throw MonkeyFailure(rule: "A background save didn't keep the picture as it was",
                                    detail: "Editing went on while it saved, and in the saved page " + UndoTracker.difference(save.layers, layers))
            }
            guard MonkeyRules.shownHash(canvas.flattened()) == save.look else {
                throw MonkeyFailure(rule: "A background save didn't keep the picture as it was",
                                    detail: "Editing went on while it saved, and the saved page looks different.")
            }
        }

        while let step = next(editor) {
            largestStep = max(largestStep, MonkeyRules.stepBytes(editor.canvas))
            let before = (revision: editor.history.revision, undoCount: editor.history.undoCount,
                          selection: MonkeyRules.selectionState(of: editor.canvas))
            let canvas = editor.canvas, shownPage = editor.page
            // The canvas object itself grows in place (Border, Drop Shadow), so its size is kept apart (monkey, 2026-11-22
            // findings 4, 13, 19).
            let sizeBefore = canvas.size
            // Whatever is still open gets placed by most steps, so what's there now isn't what those steps leave behind.
            let hadOpen = editor.pendingShape != nil || editor.pendingText != nil || editor.pendingBadge != nil
            let landing = MonkeyRules.certainToLand(editor)
            let leaving = canvas.selection.floating == nil && !hadOpen ? MonkeyRules.layerStates(of: canvas, floatingOn: nil) : nil
            let pixelsBefore = step.redacts && leaving != nil ? MonkeyRules.pixels(of: canvas) : [:]
            // Each page's History, for which pages a redaction changed, and that a Cancel changed none (review AH, finding 5).
            let histories = step.redacts ? MonkeyRules.histories(of: editor) : [:]
            // Whether this step really redacted: a redaction that finds nothing, or places a floating piece first, isn't one.
            let redactedBefore = editor.redactedSinceSave
            if step.redacts {
                editor.redactedSinceSave = false
                editor.lastRedaction = []
            }
            let pagesBefore = MonkeyRules.pageHistories(of: editor), marksBefore = marks.count, netBefore = marks.net
            let locksBefore = step.mayChangeLockedLayers ? [:] : MonkeyRules.lockedLayers(of: canvas)
            let snapshotGoneTo: UUID? = if case let .goToSnapshot(index) = step, !editor.history.snapshots.isEmpty {
                editor.history.snapshots[index % editor.history.snapshots.count].id
            } else { nil }
            await step.perform(on: editor)
            // A step that grew the picture (Drop Shadow, Border) holds the bigger layers once undone, and the end's undo
            // and redo of everything may undo it (monkey, 2026-11-25 overnight).
            largestStep = max(largestStep, MonkeyRules.stepBytes(editor.canvas))
            let redacted = step.redacts && editor.redactedSinceSave
            if step.redacts { editor.redactedSinceSave = editor.redactedSinceSave || redactedBefore }
            done += 1
            do {
                if let failure = MonkeyStep.inputFailure {
                    MonkeyStep.inputFailure = nil
                    throw failure
                }
                if case .input = step {} else {
                    try MonkeyRules.checkLanded(editor, open: landing, step: step, page: shownPage, revisionBefore: before.revision)
                }
                switch step {
                // A preview step is marked only at Apply; an autosave while the bar is open is checked below, then Cancel.
                case .saveAndReopen, .forgetHistory, .effectDialog(_, _, _, _, _, .autosaveAtOnce): break
                default: try MonkeyRules.checkMarked(editor, before: pagesBefore, marked: marks.count > marksBefore,
                                                      leftMarked: marks.net != netBefore)
                }
                // A step that resizes the canvas resizes every layer, locked ones too, as Canvas Size does.
                if editor.page === shownPage, editor.canvas.size == sizeBefore {
                    try MonkeyRules.checkLocks(before: locksBefore, canvas: editor.canvas, step: step)
                }
                if case .takeSnapshot = step, let newest = editor.history.snapshots.last, snapshotLooks[newest.id] == nil {
                    snapshotLooks[newest.id] = editor.documentState
                }
                if let id = snapshotGoneTo, let want = snapshotLooks[id], editor.page === shownPage, want != editor.documentState {
                    throw MonkeyFailure(rule: "Going to a History Snapshot didn't give back its picture", detail: UndoTracker.difference(want, editor.documentState))
                }
                switch step {
                case .saveAndReopen:
                    // Carry on in the reopened copy, which must hold what was saved (the save places what's open), every
                    // page of it.
                    editor.placePendingObjects()
                    let data = try project(editor)
                    let copy = try reopened(data)
                    try MonkeyRules.checkSame(editor, copy.canvas, pages: (editor.pages.pages.count, copy.pages.pages.count))
                    for (index, page) in editor.pages.pages.enumerated() where page !== editor.page {
                        guard let left = leftPages.first(where: { $0.page === page }) else { continue }
                        let saved = try Self.page(index, of: data)
                        guard MonkeyRules.layerStates(of: saved, floatingOn: nil) == left.layers else {
                            throw MonkeyFailure(rule: "A saved project reopens with a page changed", detail: "Page \(index + 1) came back different.")
                        }
                    }
                    leftPages = []
                    editor = copy
                    marks.watch(editor)
                    MonkeyLeaks.note(editor)
                    tracker.restart(on: editor, pagesTouched: true)
                    try await checkPendingSave(force: false)
                    continue
                case .saveInBackground:
                    let snapshot = editor.saveSnapshot(placingPending: false)
                    pendingSave = BackgroundSave(encoding: Task.detached { try snapshot.encodedProject() }, look: MonkeyRules.shownHash(editor.shownPicture),
                                                 layers: MonkeyRules.layerStates(of: editor.canvas, floatingOn: editor.canvas.selection.floating?.layerID),
                                                 floatingOn: editor.canvas.selection.floating?.layerID, pages: editor.pages.pages.count, due: done + 3)
                case .forgetHistory:
                    try MonkeyRules.checkForgotten(editor, before: leaving)
                    tracker.restart(on: editor, pagesTouched: false)
                    try MonkeyRules.checkDocument(editor, slack: largestStep)
                    try await checkPendingSave(force: false)
                    continue
                case .autoRedact:
                    // It changes every page.
                    leftPages = []
                case let .photoLayer(edit), let .photoSetting(edit):
                    try MonkeyRules.checkShowsAsExported(edit)
                case let .export(pdf):
                    // As Export does: what's still open is placed first.
                    let snapshot = editor.saveSnapshot()
                    if pdf { try MonkeyRules.checkPDF(snapshot, editor) } else { try MonkeyRules.checkPNG(snapshot, editor) }
                case .effectDialog(_, _, _, _, _, .autosaveAtOnce) where editor.activeEffect != nil:
                    // An autosave while the bar's preview shows must save the picture without it; then Cancel.
                    let snapshot = editor.saveSnapshot(placingPending: false)
                    editor.cancelEffect()
                    let floatingOn = editor.canvas.selection.floating?.layerID
                    pendingSave = BackgroundSave(encoding: Task.detached { try snapshot.encodedProject() }, look: MonkeyRules.shownHash(editor.shownPicture),
                                                 layers: MonkeyRules.layerStates(of: editor.canvas, floatingOn: floatingOn),
                                                 floatingOn: floatingOn, pages: editor.pages.pages.count, due: done + 3)
                default:
                    break
                }
                if case let .effectDialog(_, _, _, _, _, ending) = step, [.cancel, .cancelAtOnce, .autosaveAtOnce].contains(ending),
                   let opened = MonkeyStep.effectOpened, editor.page === shownPage {
                    let now = MonkeyRules.layerStates(of: editor.canvas, floatingOn: nil)
                    guard now == opened else {
                        throw MonkeyFailure(rule: "Cancel didn't put the picture back", detail: UndoTracker.difference(opened, now))
                    }
                }
                try MonkeyRules.checkDocument(editor, slack: largestStep)
                if step.redacts {
                    try MonkeyRules.checkRedacted(editor, before: histories, redacted: redacted,
                                                  placing: leaving == nil ? shownPage.id : nil)
                }
                if case .autoRedact = step { MonkeyTests.autoRedacts.tried += 1; MonkeyTests.autoRedacts.found += redacted ? 1 : 0 }
                if redacted {
                    try MonkeyRules.checkCovered(editor, before: pixelsBefore)
                }
                if redacted, editor.canvas === canvas {
                    // Every layer that had something under the area, whether or not it changed: a layer the redaction
                    // missed mustn't be let off. Placing a floating piece or open object first changes what was there,
                    // so it can't be told then.
                    let under = editor.lastRedaction.filter { $0.page == shownPage.id }.flatMap { MonkeyRules.layersUnder($0.area, in: editor.canvas, before: pixelsBefore) }
                    try MonkeyRules.checkNothingLeft(editor, redacted: under, words: words, namedFromWords: namedFromWords)
                }
                // Another page is shown: the one left must be as it was when it's shown again, and this one as it was left.
                // An effect's bar placed what was open or floating before the page changed: the page was left as then.
                // Raw input may change pages mid-drag and edit on; each page is checked as it came into view.
                let inputChanges: [(left: Page, leftLayers: [String]?, shown: Page, shownLayers: [String])]? = if case .input = step { MonkeyStep.inputPageChanges } else { nil }
                let pageChanges = inputChanges ?? (editor.page === shownPage ? [] : [
                    (shownPage, { if case .effectDialog = step { MonkeyStep.effectOpened } else { leaving } }(), editor.page, editor.documentState)
                ])
                if !pageChanges.isEmpty {
                    for change in pageChanges {
                        leftPages.removeAll { $0.page === change.left }
                        if let left = change.leftLayers { leftPages.append((change.left, left)) }
                        if let index = leftPages.firstIndex(where: { $0.page === change.shown }) {
                            let left = leftPages.remove(at: index)
                            guard left.layers == change.shownLayers else {
                                throw MonkeyFailure(rule: "A page changed while it wasn't shown", detail: UndoTracker.difference(left.layers, change.shownLayers))
                            }
                        }
                    }
                    tracker.showPage(of: editor, leaving: shownPage, revisionBefore: before.revision)
                } else {
                    try tracker.note(step, before: before, hadOpen: hadOpen)
                }
                for layer in editor.canvas.layers {
                    if let text = layer.text { words[layer.id] = text.spec.text }
                    if layer.nameFromWords { namedFromWords.insert(layer.id) } else { namedFromWords.remove(layer.id) }
                }
                try await checkPendingSave(force: false)
            } catch {
                throw MonkeyFailureAt(failure: error as? MonkeyFailure ?? MonkeyFailure(rule: "The monkey itself failed", detail: "\(error)"), steps: done)
            }
        }
        guard finishing else { return }
        do throws(MonkeyFailure) {
            try MonkeyRules.checkLastPhoto(was: lastPhoto)
            try await checkPendingSave(force: true)
            // What's still open is placed as a step of its own, which ends any redo the tracker still expects.
            if editor.pendingShape != nil || editor.pendingText != nil || editor.pendingBadge != nil {
                let before = (revision: editor.history.revision, undoCount: editor.history.undoCount, selection: MonkeyRules.selectionState(of: editor.canvas))
                editor.placePendingObjects()
                try tracker.note(.deselect, before: before)
            }
            try MonkeyRules.checkSaving(editor)
            // Saved the way a window saves, over an older file, and opened the way a window opens (monkey hardening, S5).
            if let failure = MonkeyFiles.checkDocumentSave(editor, seed: UInt64(done)) { throw failure }
            try tracker.undoAndRedoEverything(slack: largestStep)
        } catch {
            throw MonkeyFailureAt(failure: error, steps: done, atEnd: true)
        }
    }
}

/// A broken rule, how many steps it took, and whether it showed in the checks at the end.
struct MonkeyFailureAt: Error {
    let failure: MonkeyFailure
    let steps: Int
    var atEnd = false
}

/// What the document held at each place in history, so undo and redo can be checked against it.
@MainActor
struct UndoTracker {
    /// One place in history: the layers (with the size first), the selection right after its step, and right before the
    /// next one (drawing a marquee isn't a step, so it can change in between; monkey gaps, R3).
    struct Mark: Equatable {
        var layers: [String]
        var after: String
        var before: String
    }

    private(set) var editor: Editor
    /// Pages were added, switched or reopened: the end then also checks that undo and redo work across pages.
    private var pagesTouched = false
    /// Each undo count along the shown page's line of history; nil where it can't be known.
    private var line: [Mark?]
    /// Whether the line covers all redo can reach. After a restart (a reopen, a page that changed while away) it
    /// doesn't know the steps redo still holds, until a new step clears them.
    private var knowsRedo = true
    /// The lines of pages not shown, by page, each with its page's History revision when it was left. Each page has
    /// its own history, so a page that's shown again carries on with its line, unless it changed meanwhile (an
    /// Auto-Redact on every page, a step placed on the way out); then it starts a new one (review AH, finding 2).
    private var leftLines: [UUID: (line: [Mark?], knowsRedo: Bool, revision: Int)] = [:]
    /// Where each floating piece began: the undo count and picture just before the step that lifted or pasted it, kept
    /// apart from the line (a later placing can blank the line there), so Esc can be checked to stop exactly there
    /// (review AJ, finding 3). When one action made several steps, the piece may have begun floating with any of them
    /// (two nudges with a press between are two steps), so it's the range of counts it can have begun after, and the
    /// picture is nil (monkey, 2026-11-23). A low of -1 means unknown.
    private var floatStarts: [UUID: (low: Int, high: Int, layers: [String]?)] = [:]
    /// The piece floating, and the layers, after the last step.
    private var floatingID: UUID?
    private var lastLayers: [String]

    init(editor: Editor) {
        self.editor = editor
        let mark = Self.mark(editor)
        line = [mark]
        lastLayers = mark.layers
        floatingID = editor.canvas.selection.floating?.id
    }

    /// Notes a piece that began floating with this step. One seen first after an undo or redo began somewhere unknown.
    /// A piece already floating before was placed by this step, folded into the step that lifted it, so going back to
    /// `before` gives that placed picture, not the one seen (monkey, 2026-11-22 finding 17). ⌘Z inside a burst of input
    /// can undo below `before` and new steps replace those undone, so the piece began somewhere from `lowest` on and
    /// the picture is unknown (monkey, 2026-11-27).
    private mutating func noteFloating(count: Int, before: Int, lowest: Int, layersBefore: [String], floatedBefore: UUID?) {
        let id = editor.canvas.selection.floating?.id
        if let id, floatStarts[id] == nil, count > before {
            floatStarts[id] = count == before + 1 && lowest == before
                ? (before, before, floatedBefore == nil ? layersBefore : nil) : (lowest, count - 1, nil)
        }
        floatingID = id
    }

    private static func mark(_ editor: Editor) -> Mark {
        let selection = MonkeyRules.selectionState(of: editor.canvas)
        return Mark(layers: editor.documentState, after: selection, before: selection)
    }

    /// After a step: undo and redo must give back exactly what was there, selection and floating piece included; a step
    /// that changed the layers must be in history; anything else starts a new line from here.
    mutating func note(_ step: MonkeyStep, before: (revision: Int, undoCount: Int, selection: String), hadOpen: Bool = false) throws(MonkeyFailure) {
        let history = editor.history, count = history.undoCount, now = Self.mark(editor)
        let layersBefore = lastLayers, floatedBefore = floatingID
        defer {
            lastLayers = now.layers
            let lowest = if case .input = step { min(MonkeyStep.inputLowestUndoCount, before.undoCount) } else { before.undoCount }
            noteFloating(count: count, before: before.undoCount, lowest: lowest, layersBefore: layersBefore, floatedBefore: floatedBefore)
        }
        switch step {
        case .undo, .redo, .historyJump:
            // A History panel click is several undos or redos at once (second hardening round, 2026-11-22).
            var undoing = false
            switch step {
            case .undo: undoing = true
            case .historyJump: undoing = count < before.undoCount
            default: break
            }
            if case .historyJump = step, hadOpen {
                // The open object was placed first, as a step of its own, so the steps the click went past weren't seen.
                line = Array(repeating: nil, count: count) + [now]
                knowsRedo = false
                return
            }
            if hadOpen {
                // Undo and Redo place an open text box first, so what happened isn't the step they name (Undo just
                // discards an open shape, which changes nothing).
                if case .undo = step, count == before.undoCount, history.revision - before.revision >= 2 {
                    // Placed, then that undone: back where it was, with the placing to redo.
                    line = Array(line.prefix(count + 1)) + [nil]
                    knowsRedo = true
                    return
                }
                if count > before.undoCount {
                    line = Array(line.prefix(before.undoCount + 1)) + Array(repeating: nil, count: count - before.undoCount - 1) + [now]
                    knowsRedo = false
                    return
                }
            }
            guard count != before.undoCount else { break }
            guard line.indices.contains(count) else {
                guard knowsRedo else {
                    line += Array(repeating: nil, count: count - line.count) + [nil]
                    return
                }
                throw MonkeyFailure(rule: "\(step) went somewhere history never was", detail: "Undo count \(count), but only \(line.count - 1) steps were recorded.")
            }
            if let want = line[count] {
                if want.layers != now.layers {
                    throw MonkeyFailure(rule: "\(step) didn't give back the exact picture", detail: Self.difference(want.layers, now.layers))
                }
                // A floating piece's pixels live only in the selection, so it must come back exactly. A marquee outline
                // kept after placing isn't recorded (drawing one isn't a step), so outlines aren't compared.
                let selection = undoing ? want.before : want.after
                let floats = selection.hasPrefix("a floating") || now.after.hasPrefix("a floating")
                if floats, selection != now.after {
                    throw MonkeyFailure(rule: "\(step) didn't give back the selection", detail: "It should be \(selection), but it's \(now.after).")
                }
            }
            return
        case .escape where count < before.undoCount:
            // Esc on floating pixels (stage 34b): back exactly to before they were lifted or pasted, with nothing to redo.
            if let id = floatedBefore, let start = floatStarts.removeValue(forKey: id), start.low >= 0 {
                if !(start.low...start.high).contains(count) {
                    let began = start.low == start.high ? "\(start.low)" : "somewhere from \(start.low) to \(start.high)"
                    throw MonkeyFailure(rule: "Esc on floating pixels didn't stop where they began floating",
                                        detail: "It stopped at undo count \(count), but they began floating after \(began).")
                }
                if let layers = start.layers, layers != now.layers {
                    throw MonkeyFailure(rule: "Esc on floating pixels didn't give back the picture from before they floated",
                                        detail: Self.difference(layers, now.layers))
                }
            }
            if line.indices.contains(count), let want = line[count] {
                if want.layers != now.layers {
                    throw MonkeyFailure(rule: "Esc on floating pixels didn't give back the picture from before they floated",
                                        detail: Self.difference(want.layers, now.layers))
                }
                if want.before.hasPrefix("a floating") || now.after.hasPrefix("a floating"), want.before != now.after {
                    throw MonkeyFailure(rule: "Esc on floating pixels didn't give back the selection", detail: "It should be \(want.before), but it's \(now.after).")
                }
            }
            if let redo = history.redoActionName {
                throw MonkeyFailure(rule: "Esc on floating pixels left something to redo", detail: "Redo \(redo) is still there.")
            }
            line = line.indices.contains(count) ? Array(line.prefix(count + 1)) : line + Array(repeating: nil, count: count - line.count) + [now]
            knowsRedo = true
            return
        default:
            break
        }
        // Placing a floating piece is folded into the step that made it (`commit(_:mergingIntoPrevious:)`), so that
        // step's picture changed too, when this step also added one of its own.
        if history.revision - before.revision > max(1, count - before.undoCount), line.indices.contains(before.undoCount), before.undoCount > 0 {
            line[before.undoCount] = nil
        }
        if history.revision == before.revision {
            // Nothing recorded, so the layers must be as they were. The selection may change (drawing a marquee isn't a
            // step).
            if line.indices.contains(count), let want = line[count] {
                if want.layers != now.layers {
                    throw MonkeyFailure(rule: "The picture changed without an undo step",
                                        detail: "\(step) changed it, but History recorded nothing, so Undo can't take it back. " + Self.difference(want.layers, now.layers))
                }
            }
            return
        }
        // A new step began from the selection there was just before it: that's what undoing it gives back.
        if count > before.undoCount, line.indices.contains(before.undoCount) {
            line[before.undoCount]?.before = before.selection
        }
        // A step that ended in an undo (Undo while an effect's bar was open) can leave redo steps this line never saw.
        knowsRedo = history.redoActionName == nil
        let lowest = if case .input = step { MonkeyStep.inputLowestUndoCount } else { before.undoCount }
        if case .undoOnActiveLayer = step {
            // It took one older step out of history, leaving its change in the steps before: none of them can be checked.
            line = Array(repeating: nil, count: count) + [now]
        } else if lowest < before.undoCount, count > lowest {
            // ⌘Z inside a burst of input undid steps from before it, and new steps replaced them (monkey, 2026-11-26
            // overnight): only the line up to where it undid to still holds.
            line = Array(line.prefix(lowest + 1)) + Array(repeating: nil, count: count - lowest - 1) + [now]
        } else if count > before.undoCount + 1 {
            // One action, several steps (a paste can place what floated first): the ones in between weren't seen.
            line = Array(line.prefix(before.undoCount + 1)) + Array(repeating: nil, count: count - before.undoCount - 1) + [now]
        } else {
            line = Array(line.prefix(count)) + Array(repeating: nil, count: max(0, count - line.count)) + [now]
        }
    }

    /// Starts again on `editor`'s shown page, as nothing in the document can be checked against what came before (a
    /// reopen, or Forget History).
    mutating func restart(on editor: Editor, pagesTouched: Bool) {
        self.editor = editor
        self.pagesTouched = self.pagesTouched || pagesTouched
        leftLines = [:]
        startLine()
        lastLayers = editor.documentState
        floatingID = editor.canvas.selection.floating?.id
        // A piece already floating began somewhere this line can't see.
        if let floatingID { floatStarts[floatingID] = (-1, -1, nil) }
    }

    private mutating func startLine() {
        line = Array(repeating: nil, count: editor.history.undoCount) + [Self.mark(editor)]
        knowsRedo = false
        // Pieces floating before can't be followed into another page's or a reopened history.
        floatStarts = [:]
    }

    /// Another page is shown. The page left keeps its line if nothing was recorded on it on the way out
    /// (`revisionBefore` is its revision before the step); the page shown takes back its own.
    mutating func showPage(of editor: Editor, leaving old: Page, revisionBefore: Int) {
        if old.history.revision == revisionBefore { leftLines[old.id] = (line, knowsRedo, revisionBefore) }
        self.editor = editor
        pagesTouched = true
        takeLine()
        lastLayers = editor.documentState
        floatingID = editor.canvas.selection.floating?.id
        // A piece already floating began somewhere this line can't see.
        if let floatingID { floatStarts[floatingID] = (-1, -1, nil) }
    }

    private mutating func takeLine() {
        let page = editor.page
        if let left = leftLines.removeValue(forKey: page.id), left.revision == page.history.revision {
            (line, knowsRedo) = (left.line, left.knowsRedo)
        } else {
            startLine()
        }
    }

    /// At the end: undo all the way back, checking each picture, then redo all the way, likewise. With pages, each
    /// page is checked like that in turn, then undo and redo are checked to work across pages.
    mutating func undoAndRedoEverything(slack: Int = 0) throws(MonkeyFailure) {
        guard pagesTouched else { return try walk(undo: { $0.undo() }, redo: { $0.redoAnsweringSnapshots() }) }
        let shown = editor.pages.currentIndex
        for index in editor.pages.pages.indices {
            show(index)
            // ⌘Z undoes a page change before the page's own steps, so they're stepped directly, as ⌘Z does otherwise.
            try walk(undo: { $0.stepShownPageAnsweringSnapshots(undoing: true) },
                     redo: { $0.stepShownPageAnsweringSnapshots(undoing: false) })
        }
        show(shown)
        try undoAndRedoAcrossPages(slack: slack)
    }

    private mutating func show(_ index: Int) {
        let old = editor.page, revision = old.history.revision
        guard index != editor.pages.currentIndex else { return }
        editor.showPage(at: index)
        showPage(of: editor, leaving: old, revisionBefore: revision)
    }

    private func walk(undo: (Editor) -> Void, redo: (Editor) -> Void) throws(MonkeyFailure) {
        let history = editor.history
        let end = history.undoCount
        var guardSteps = 0
        while history.undoCount > 0, guardSteps < 10_000 {
            let count = history.undoCount, name = history.undoActionName ?? "a step"
            undo(editor)
            guardSteps += 1
            guard history.undoCount < count else {
                throw MonkeyFailure(rule: "Undo stopped working", detail: "Undo did nothing with \(count) steps still in History.")
            }
            let now = history.undoCount
            if line.indices.contains(now), let want = line[now], want.layers != editor.documentState {
                throw MonkeyFailure(rule: "Undoing everything didn't give back each picture",
                                    detail: "Undoing \(name), back to step \(now): " + Self.difference(want.layers, editor.documentState))
            }
        }
        while history.undoCount < end, guardSteps < 20_000 {
            let count = history.undoCount, name = history.redoActionName ?? "a step"
            redo(editor)
            guardSteps += 1
            guard history.undoCount > count else {
                throw MonkeyFailure(rule: "Redo stopped working", detail: "Redo did nothing at step \(count) of \(end).")
            }
            let now = history.undoCount
            if line.indices.contains(now), let want = line[now], want.layers != editor.documentState {
                throw MonkeyFailure(rule: "Redoing everything didn't give back each picture",
                                    detail: "Redoing \(name), to step \(now): " + Self.difference(want.layers, editor.documentState))
            }
        }
    }

    private func undoAndRedoAcrossPages(slack: Int) throws(MonkeyFailure) {
        for redoing in [false, true] {
            for _ in 0..<10_000 {
                guard let name = redoing ? editor.redoActionName : editor.undoActionName else { break }
                let canvas = editor.canvas, count = editor.history.undoCount, order = editor.pages.pages.map(ObjectIdentifier.init)
                if redoing { editor.redoAnsweringSnapshots() } else { editor.undo() }
                // Two page changes in a row can share a name, and undoing one may leave the page shown as it was.
                guard editor.canvas !== canvas || editor.history.undoCount != count || editor.pages.pages.map(ObjectIdentifier.init) != order
                        || (redoing ? editor.redoActionName : editor.undoActionName) != name else {
                    throw MonkeyFailure(rule: "\(redoing ? "Redo" : "Undo") stopped working", detail: "\(name) did nothing, across pages.")
                }
                try MonkeyRules.checkDocument(editor, slack: slack)
            }
        }
    }

    /// What differs, in words: the size, the layers, or the first layer that changed and how.
    static func difference(_ want: [String], _ got: [String]) -> String {
        guard want.first == got.first else { return "the picture's size is \(got.first ?? "?"), not \(want.first ?? "?")." }
        guard want.count == got.count else { return "\(got.count - 1) layers instead of \(want.count - 1)." }
        guard let index = want.indices.first(where: { want[$0] != got[$0] }) else { return "nothing differs." }
        let fields = ["name", "shown", "opacity", "blend mode", "lock", "transparency lock", "Only the layer below", "Pass Through",
                      "group", "adjustment", "text", "mask on", "pixels", "mask pixels", "id"]
        let a = want[index].components(separatedBy: "|"), b = got[index].components(separatedBy: "|")
        let changed = zip(fields, zip(a, b)).filter { $0.1.0 != $0.1.1 }.map(\.0)
        return "layer \(index) (\"\(b.first ?? "")\") differs in its \(changed.joined(separator: ", "))."
    }
}

extension Editor {
    /// Everything undo and saving must keep, hidden or not (review Z, finding 2): the picture's size, then each layer's
    /// settings, pixels and mask.
    var documentState: [String] { MonkeyRules.layerStates(of: canvas, floatingOn: nil) }
}

extension Editor {
    /// The picture as the screen shows it and saving and exporting stamp it: a stretched floating piece resampled and
    /// keyed with the editor's settings, not `flattened()`'s defaults (monkey, 2026-11-22 findings 1-3, 5, 8, 15, 16, 20).
    var shownPicture: PixelBuffer {
        canvas.flattened(transparentKey: selectionContext.transparentKey, resampling: selectionContext.resampling)
    }
}

extension Editor {
    /// Redo, answering "Delete Snapshots and Redact" when it asks because the redo brings a redaction back over a
    /// History Snapshot (review AH, finding 1). Like the Redact steps, the monkey always agrees.
    func redoAnsweringSnapshots() {
        redo()
        if snapshotQuestion != nil { deleteSnapshotsAndRedact() }
    }

    /// Undo or redo of the shown page's own newest step, as ⌘Z and ⇧⌘Z do when no page change is newer, answering the
    /// snapshot question as `redoAnsweringSnapshots` does.
    func stepShownPageAnsweringSnapshots(undoing: Bool) {
        finishInteractions()
        if !undoing, askBeforeRedoingRedaction(steps: 1, then: { [weak self] in self?.stepShownPage(undoing: false) }) {
            deleteSnapshotsAndRedact()
        } else {
            stepShownPage(undoing: undoing)
        }
    }
}
