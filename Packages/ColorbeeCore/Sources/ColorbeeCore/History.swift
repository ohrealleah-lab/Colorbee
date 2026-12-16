import Foundation

public struct TileKey: Hashable, Sendable {
    public let layer: LayerID
    public let column: Int
    public let row: Int
}

/// The logical tile grid used for dirty tracking and undo. Storage stays contiguous.
public enum TileGrid {
    public static let tileSize = 256

    public static func rect(column: Int, row: Int, clippedTo bounds: IntRect) -> IntRect {
        IntRect(x: column * tileSize, y: row * tileSize, width: tileSize, height: tileSize).intersection(bounds)
    }

    /// Tile cells covering `rect`, which must not have negative coordinates.
    public static func cells(covering rect: IntRect) -> [(column: Int, row: Int)] {
        guard !rect.isEmpty else { return [] }
        var cells: [(column: Int, row: Int)] = []
        for row in (rect.minY / tileSize)...((rect.maxY - 1) / tileSize) {
            for column in (rect.minX / tileSize)...((rect.maxX - 1) / tileSize) {
                cells.append((column, row))
            }
        }
        return cells
    }
}

public final class TileSnapshot {
    public let rect: IntRect
    public let pixels: [Pixel]

    init(rect: IntRect, pixels: [Pixel]) {
        self.rect = rect
        self.pixels = pixels
    }
}

/// An in-progress change. Callers announce each region before writing to it, so the
/// original pixels of every touched tile are captured exactly once.
public final class Edit {
    public let name: String
    let canvas: Canvas
    let selectionBefore: SelectionState
    /// Record this edit even when only the selection changed (for example, moving a floating selection).
    public var recordsSelectionChange = false
    /// A layer step that puts back a whole other picture (Go to Snapshot): it can change the size and orientation, so
    /// it counts as a geometry step for Revert Layer, and Undo on Active Layer can't take one layer out of it.
    var replacesPicture = false
    private(set) var geometryBefore: GeometryChange?
    private(set) var orientation: Orientation?
    private(set) var layersBefore: LayerStackState?
    private(set) var snapshots: [TileKey: TileSnapshot] = [:]
    /// Text layers this edit changed or turned into pixels, and layers it renamed, as they were.
    private(set) var textsBefore: [LayerID: TextChange] = [:]
    /// A redaction: it renames a layer whose name came from its words, and names every covered layer's mask after its
    /// layer, so the words don't survive in a name (stage 29; review Y, findings 1 and 2, X, finding 7; monkey,
    /// 2026-11-24). Nothing else renames (Y, finding 9).
    public var isRedaction = false
    public private(set) var dirtyRect: IntRect = .zero
    /// Areas written on layers that lock their transparency, not yet put back (`keepLockedTransparency`).
    private var lockedPending: [(layer: Layer, rect: IntRect)] = []

    /// False for scratch canvases nobody undoes, so no before-images are copied.
    private let recordsPixels: Bool

    init(name: String, canvas: Canvas, recordsPixels: Bool = true) {
        self.name = name
        self.canvas = canvas
        self.recordsPixels = recordsPixels
        selectionBefore = canvas.selection
    }

    public func willModify(_ rect: IntRect, in layer: Layer) {
        precondition(layersBefore == nil, "Pixel edits can't be mixed with layer changes in one step")
        // Its pixels no longer match its words, so it's plain pixels from here: redaction always wins (Q29.2).
        if layer.text != nil {
            willChangeText(of: layer)
            layer.text = nil
        }
        // A name made from the words would give them away under a redaction, even after the layer became pixels.
        if isRedaction, layer.nameFromWords {
            willChangeText(of: layer)
            layer.name = "Text"
            layer.nameFromWords = false
        }
        // A mask made while the layer was named after its words keeps them after the layer is renamed (monkey,
        // 2026-11-24 overnight), so every redaction names the mask after its layer.
        if isRedaction, let mask = layer.mask, mask.name != "\(layer.name) Mask" {
            willChangeText(of: layer)
            mask.name = "\(layer.name) Mask"
        }
        let bounds = layer.buffer.bounds
        let target = rect.intersection(bounds)
        guard !target.isEmpty else { return }
        dirtyRect = dirtyRect.union(target)
        guard recordsPixels else { return }
        for cell in TileGrid.cells(covering: target) {
            let key = TileKey(layer: layer.id, column: cell.column, row: cell.row)
            guard snapshots[key] == nil else { continue }
            let tileRect = TileGrid.rect(column: cell.column, row: cell.row, clippedTo: bounds)
            snapshots[key] = TileSnapshot(rect: tileRect, pixels: layer.buffer.pixels(in: tileRect))
        }
        // Redaction ignores Lock Transparent Pixels, or the letters' outline would survive it (Leah, 2026-10-31; review AA,
        // finding 2).
        if canvas.locksTransparency(layer), !isRedaction {
            if lockedPending.isEmpty { canvas.noteLockedEdit(self) }
            lockedPending.append((layer, target))
        }
    }

    /// Lock Transparent Pixels (stage 23), for every tool at once: where a pixel was fully clear before this edit, it's
    /// put back exactly, color included, so nothing hides in clear pixels; every other pixel keeps its new color at its
    /// old opacity. It works from the before-images history keeps, on what's been written since it last ran: on each
    /// part of a stroke before it's shown (`Canvas.keepLockedTransparency`), and when the edit is recorded.
    public func keepLockedTransparency() {
        guard !lockedPending.isEmpty else { return }
        let pending = lockedPending
        lockedPending = []
        for (layer, rect) in pending where canvas.locksTransparency(layer) && canvas.layer(withID: layer.id) === layer {
            for cell in TileGrid.cells(covering: rect) {
                guard let snapshot = snapshots[TileKey(layer: layer.id, column: cell.column, row: cell.row)] else { continue }
                let area = rect.intersection(snapshot.rect), tile = snapshot.rect
                ParallelRows.forEach(area.minY..<area.maxY) { rows in
                    for y in rows {
                        let row = layer.buffer.row(y), start = (y - tile.minY) * tile.width - tile.minX
                        for x in area.minX..<area.maxX {
                            let old = snapshot.pixels[start + x], now = row[x]
                            if old.a == 0 {
                                row[x] = old
                            } else if now.a != old.a {
                                row[x] = Pixel(r: now.r, g: now.g, b: now.b, a: old.a)
                            }
                        }
                    }
                }
            }
        }
    }

    /// The tile's pixels as they were before this edit first touched it.
    public func originalTile(_ key: TileKey) -> TileSnapshot? {
        snapshots[key]
    }

    /// Call before replacing the canvas's size or layer buffers. The old buffers are kept, not copied,
    /// since geometry changes swap in new buffers rather than editing the old ones.
    public func willChangeGeometry() {
        precondition(snapshots.isEmpty && orientation == nil, "Geometry changes can't be mixed with pixel edits in one step")
        if geometryBefore == nil { geometryBefore = canvas.currentGeometry }
    }

    /// Call before rotating or flipping every layer. These are undone by turning back, so no pixels are kept.
    public func willTransform(_ orientation: Orientation) {
        precondition(snapshots.isEmpty && geometryBefore == nil && layersBefore == nil && self.orientation == nil,
                     "A rotation or flip can't be mixed with other changes in one step")
        self.orientation = orientation
    }

    /// Call before changing the layer stack: adding, removing, reordering or merging layers, or changing
    /// a layer's name, visibility, opacity, blend mode or lock. Merges swap in new buffers rather than
    /// editing pixels, so they can't be mixed with pixel edits in one step.
    public func willChangeLayers() {
        precondition(snapshots.isEmpty && geometryBefore == nil && orientation == nil, "Layer changes can't be mixed with pixel or geometry edits in one step")
        if layersBefore == nil { layersBefore = canvas.layerStackState }
    }

    /// Call before changing a text layer's `text` in a pixel or geometry step (a layer step keeps it with the layer).
    public func willChangeText(of layer: Layer) {
        if textsBefore[layer.id] == nil { textsBefore[layer.id] = TextChange(layer) }
    }

    /// Puts back every pixel this edit has changed so far, and any text layer it turned into pixels. Used for live
    /// previews that are recomputed or cancelled (review Y, finding 3).
    public func restoreOriginals() {
        for (key, snapshot) in snapshots {
            canvas.layer(withID: key.layer)?.buffer.setPixels(snapshot.pixels, in: snapshot.rect)
        }
        for (id, before) in textsBefore {
            if let layer = canvas.layer(withID: id) { before.apply(to: layer) }
        }
        textsBefore = [:]
    }
}

final class TileChange {
    let key: TileKey
    let rect: IntRect
    /// The pixels to write on the next undo or redo; swapped with the buffer's contents each time.
    /// Nil while the change is spilled to disk.
    var pixels: [Pixel]?
    var spillLocation: SpillStore.Location?

    init(key: TileKey, rect: IntRect, pixels: [Pixel]) {
        self.key = key
        self.rect = rect
        self.pixels = pixels
    }

    var byteCount: Int { rect.area * MemoryLayout<Pixel>.stride }
}

/// A whole-canvas state (size plus every layer's buffer), swapped in and out by undo and redo.
final class GeometryChange {
    let size: IntSize
    /// The layers' buffers. When the step is spilled they stay (other steps may hold the same ones) but their
    /// memory is freed in place; see `History.evict`.
    var buffers: [LayerID: PixelBuffer]?

    init(size: IntSize, buffers: [LayerID: PixelBuffer]) {
        self.size = size
        self.buffers = buffers
    }

    var byteCount: Int {
        (buffers?.count ?? 0) * size.width * size.height * MemoryLayout<Pixel>.stride
    }

    static func bands(of size: IntSize) -> [IntRect] {
        let rows = 256
        return stride(from: 0, to: size.height, by: rows).map { IntRect(x: 0, y: $0, width: size.width, height: min(rows, size.height - $0)) }
    }
}

/// A layer's words and the names that can carry them, as they were before a step.
struct TextChange: Equatable {
    let layer: LayerID
    var text: TextLayer?
    var name: String
    var nameFromWords: Bool
    var maskName: String?

    init(_ layer: Layer) {
        self.layer = layer.id
        text = layer.text
        name = layer.name
        nameFromWords = layer.nameFromWords
        maskName = layer.mask?.name
    }

    func apply(to layer: Layer) {
        layer.text = text
        layer.name = name
        layer.nameFromWords = nameFromWords
        if let maskName { layer.mask?.name = maskName }
    }
}

final class HistoryEntry {
    let id = UUID()
    let name: String
    var changes: [TileChange]
    var geometry: GeometryChange?
    /// For a rotation or flip: what the next undo or redo applies to every layer.
    var transform: Orientation?
    var layers: LayerStackState?
    /// Text layers' `text` and name to put back on the next undo or redo; swapped each time.
    var texts: [TextChange] = []
    /// See `Edit.replacesPicture`.
    var replacesPicture = false
    /// How the image looked after this step, for the History panel.
    var thumbnail: Thumbnail?
    let selectionBefore: SelectionState
    var selectionAfter: SelectionState
    var isSpilled = false
    /// See `Edit.isRedaction`: redoing it puts back covered words, so History Snapshots may not stay (review AH, finding 1).
    var isRedaction = false

    init(name: String, changes: [TileChange], selectionBefore: SelectionState, selectionAfter: SelectionState) {
        self.name = name
        self.changes = changes
        self.selectionBefore = selectionBefore
        self.selectionAfter = selectionAfter
    }

    /// Tile and geometry bytes. Layer buffers are counted by History, since steps can share them.
    var byteCount: Int { changes.reduce(0) { $0 + $1.byteCount } + (geometry?.byteCount ?? 0) }
    var hasSpillableData: Bool { !changes.isEmpty || geometry != nil }
}

/// Linear undo/redo with no step limit. Entries hold tile pre-images; once they use more memory
/// than `byteBudget`, the entries furthest from the present are compressed to a scratch file.
public final class History {
    /// A parked page's history keeps less in memory (FR-11.6); `keepWithinBudget` applies a lower one at once.
    public var byteBudget: Int
    /// Bytes of pixel data history holds in memory: tile pre-images, replaced buffers, and layers that
    /// only undo or redo can bring back.
    public var byteCount: Int { tileBytes + layerBytes }
    private var tileBytes = 0
    /// Layer buffers only history holds, as of the last refresh.
    private var layerBytes = 0
    /// Layer buffers written to the spill file to free their memory, by identity. The weak reference
    /// guards against a new buffer reusing a freed one's identity.
    private var evicted: [ObjectIdentifier: EvictedBuffer] = [:]

    private struct EvictedBuffer {
        weak var buffer: PixelBuffer?
        let locations: [SpillStore.Location]
    }

    /// Layers read back from the spill file, with where their copy is and a hash of the pixels it holds.
    /// If one is moved out again with the same pixels, its copy is reused instead of written again, so
    /// undoing and redoing across it doesn't keep growing the file (review A, finding 3).
    private var diskCopies: [ObjectIdentifier: (copy: EvictedBuffer, hash: Int)] = [:]
    /// Increases whenever a step is recorded, merged, undone or redone.
    public private(set) var revision = 0
    private var undoStack: [HistoryEntry] = []
    private var redoStack: [HistoryEntry] = []
    private var spillStore: SpillStore?
    /// Named copies of the image (History Snapshots), oldest first. See `History+Snapshots.swift`.
    public internal(set) var snapshots: [HistorySnapshot] = []
    /// Where the snapshots' pixels are, compressed; nil while there are none.
    var snapshotStore: SpillStore?

    /// When on, a layer moved out of memory to keep within the budget is compressed on another thread, so the
    /// step that made room (a Flatten or Merge, say) doesn't wait for it (AC-27). Finished work is filed at
    /// History's next call. Off by default, so tests see each step's full effect at once.
    public var evictsInBackground = false
    /// Layers being compressed in the background, until they're filed or taken back by an undo.
    private var evicting: [ObjectIdentifier: PixelBuffer] = [:]
    private let evictionQueue = DispatchQueue(label: "Colorbee history eviction", qos: .utility)
    private let finishedEvictions = FinishedEvictions()

    /// Forgets every step, so nothing can be undone or redone, and lets go of everything kept for them,
    /// the spill file included (Leah, 2026-10-04: after a redacted file's earlier versions are removed).
    /// Snapshots go too, since one from before a redaction would bring the secret back (Q12.3). The canvas stays as
    /// it is.
    public func removeAll() {
        evictionQueue.sync {}
        _ = finishedEvictions.take()
        evicting = [:]
        undoStack = []
        redoStack = []
        evicted = [:]
        diskCopies = [:]
        spillStore = nil
        snapshots = []
        snapshotStore = nil
        tileBytes = 0
        layerBytes = 0
        revision += 1
    }

    /// Waits for background eviction and files it, for tests and for measuring.
    public func finishBackgroundWork() {
        evictionQueue.sync {}
        fileFinishedEvictions()
    }

    public init(byteBudget: Int) {
        self.byteBudget = byteBudget
    }

    /// Moves steps out of memory until history fits `byteBudget`, as it does after each step.
    public func keepWithinBudget(canvas: Canvas) {
        spillToBudget(canvas: canvas)
    }

    public var canUndo: Bool { !undoStack.isEmpty }
    public var canRedo: Bool { !redoStack.isEmpty }
    public var undoCount: Int { undoStack.count }
    public var redoCount: Int { redoStack.count }
    public var undoActionName: String? { undoStack.last?.name }
    /// The step ⌘Z would take back, and the one ⇧⌘Z would bring back. A step keeps its id through undo and redo,
    /// so steps on several pages can be undone together while each is still its page's newest.
    public var undoStepID: UUID? { undoStack.last?.id }
    public var redoStepID: UUID? { redoStack.last?.id }

    /// Makes the History panel's picture of the image after each step. Nil makes none (tests, scratch work).
    public var makeThumbnail: ((Canvas, Pixel?) -> Thumbnail)?
    /// The color a floating piece leaves out in thumbnails while Transparent Selection is on; the app sets it before
    /// recording a step.
    public var thumbnailKey: Pixel?

    /// Every step, oldest first: the ones that can be undone, then the ones that can be redone.
    public var steps: [(name: String, thumbnail: Thumbnail?, isUndone: Bool)] {
        undoStack.map { ($0.name, $0.thumbnail, false) } + redoStack.reversed().map { ($0.name, $0.thumbnail, true) }
    }
    public var redoActionName: String? { redoStack.last?.name }
    /// Whether the next `count` redos would bring back a redaction.
    public func redoes(redactionWithin count: Int) -> Bool { redoStack.suffix(count).contains(where: \.isRedaction) }
    /// How much has been written to the spill file, for tests.
    var spillFileSize: UInt64 { spillStore?.end ?? 0 }
    public var spilledEntryCount: Int { (undoStack + redoStack).filter(\.isSpilled).count }

    public func beginEdit(_ name: String, on canvas: Canvas) -> Edit {
        Edit(name: name, canvas: canvas)
    }

    /// Whether the most recent step left this floating selection on the canvas.
    public func lastStepLeftFloating(_ id: UUID) -> Bool {
        redoStack.isEmpty && undoStepLeaves(floating: id)
    }

    /// Whether the step Undo would take back left this floating selection on the canvas, with or without steps to redo.
    public func undoStepLeaves(floating id: UUID) -> Bool {
        undoStack.last?.selectionAfter.floating?.id == id
    }

    /// Records `edit` if it changed pixels (or, when it asks to, the selection).
    /// With `mergingIntoPrevious`, the change is folded into the most recent step instead of adding one.
    @discardableResult
    public func commit(_ edit: Edit, mergingIntoPrevious: Bool = false) -> Bool {
        let recorded = record(edit, mergingIntoPrevious: mergingIntoPrevious)
        if recorded, let makeThumbnail, let entry = undoStack.last {
            entry.thumbnail = makeThumbnail(edit.canvas, thumbnailKey)
        }
        return recorded
    }

    private func record(_ edit: Edit, mergingIntoPrevious: Bool) -> Bool {
        edit.keepLockedTransparency()
        let selectionAfter = edit.canvas.selection
        var changes: [TileChange] = []
        for (key, snapshot) in edit.snapshots {
            guard let layer = edit.canvas.layer(withID: key.layer) else { continue }
            if layer.buffer.pixels(in: snapshot.rect) != snapshot.pixels {
                changes.append(TileChange(key: key, rect: snapshot.rect, pixels: snapshot.pixels))
            }
        }
        let selectionChanged = edit.recordsSelectionChange && !edit.selectionBefore.isSame(as: selectionAfter)
        let texts = edit.textsBefore.compactMap { id, before -> TextChange? in
            guard let layer = edit.canvas.layer(withID: id), TextChange(layer) != before else { return nil }
            return before
        }
        if let layers = edit.layersBefore {
            guard !layers.isSame(as: edit.canvas.layerStackState) else { return false }
            discardRedo()
            let entry = HistoryEntry(name: edit.name, changes: [], selectionBefore: edit.selectionBefore, selectionAfter: selectionAfter)
            entry.layers = layers
            entry.replacesPicture = edit.replacesPicture
            undoStack.append(entry)
            revision += 1
            spillToBudget(canvas: edit.canvas)
            return true
        }
        if let orientation = edit.orientation {
            discardRedo()
            let entry = HistoryEntry(name: edit.name, changes: [], selectionBefore: edit.selectionBefore, selectionAfter: selectionAfter)
            entry.transform = orientation.inverse
            undoStack.append(entry)
            revision += 1
            return true
        }
        if let geometry = edit.geometryBefore {
            discardRedo()
            let entry = HistoryEntry(name: edit.name, changes: [], selectionBefore: edit.selectionBefore, selectionAfter: selectionAfter)
            entry.geometry = geometry
            entry.texts = texts
            undoStack.append(entry)
            tileBytes += entry.byteCount
            revision += 1
            spillToBudget(canvas: edit.canvas)
            return true
        }
        guard !changes.isEmpty || selectionChanged || !texts.isEmpty else { return false }

        // Tile changes can only join a step that undoes tiles: a layer, geometry or transform step undoes
        // something else and would never put those pixels back (review A, finding 1).
        if mergingIntoPrevious, redoStack.isEmpty, let previous = undoStack.last,
           previous.layers == nil, previous.geometry == nil, previous.transform == nil, load(previous) {
            // The previous step already holds the older pre-image for any tile it touched.
            let touched = Set(previous.changes.map(\.key))
            let added = changes.filter { !touched.contains($0.key) }
            previous.changes += added
            previous.texts += texts.filter { text in !previous.texts.contains { $0.layer == text.layer } }
            previous.selectionAfter = selectionAfter
            tileBytes += added.reduce(0) { $0 + $1.byteCount }
            revision += 1
        } else {
            discardRedo()
            let entry = HistoryEntry(name: edit.name, changes: changes, selectionBefore: edit.selectionBefore, selectionAfter: selectionAfter)
            entry.texts = texts
            undoStack.append(entry)
            tileBytes += entry.byteCount
            revision += 1
        }
        if edit.isRedaction { undoStack.last?.isRedaction = true }
        spillToBudget(canvas: edit.canvas)
        return true
    }

    /// Returns the region that changed (possibly empty), or nil if there was nothing to undo.
    @discardableResult
    public func undo(on canvas: Canvas) -> IntRect? {
        guard let entry = undoStack.last else { return nil }
        guard load(entry) else {
            discardUndo(through: undoStack.count - 1)
            return nil
        }
        undoStack.removeLast()
        let changed = swapPixels(entry, on: canvas)
        canvas.selection = entry.selectionBefore
        redoStack.append(entry)
        revision += 1
        spillToBudget(canvas: canvas)
        return changed
    }

    @discardableResult
    public func redo(on canvas: Canvas) -> IntRect? {
        guard let entry = redoStack.last else { return nil }
        guard load(entry) else {
            discardRedo()
            return nil
        }
        redoStack.removeLast()
        let changed = swapPixels(entry, on: canvas)
        canvas.selection = entry.selectionAfter
        undoStack.append(entry)
        revision += 1
        spillToBudget(canvas: canvas)
        return changed
    }

    private func swapPixels(_ entry: HistoryEntry, on canvas: Canvas) -> IntRect {
        entry.texts = entry.texts.map { change in
            guard let layer = canvas.layer(withID: change.layer) else { return change }
            defer { change.apply(to: layer) }
            return TextChange(layer)
        }
        if let layers = entry.layers {
            let current = canvas.layerStackState
            canvas.restore(layers)
            entry.layers = current
            let restored = layers.records.filter { record in !current.records.contains { $0.layer === record.layer && $0.matches(record) } }
            redrawStaleText(on: canvas, among: restored.map(\.layer))
            return canvas.bounds
        }
        if let transform = entry.transform {
            canvas.transform(transform)
            entry.transform = transform.inverse
            return canvas.bounds
        }
        if let geometry = entry.geometry, let buffers = geometry.buffers {
            // The step now holds the other size's buffers, so its share of the count changes with it.
            tileBytes -= geometry.byteCount
            entry.geometry = canvas.currentGeometry
            tileBytes += entry.geometry?.byteCount ?? 0
            canvas.replaceContents(size: geometry.size, buffers: buffers)
            redrawStaleText(on: canvas)
            return canvas.bounds
        }
        var changed = IntRect.zero
        for change in entry.changes {
            guard let layer = canvas.layer(withID: change.key.layer), let pixels = change.pixels else { continue }
            change.pixels = layer.buffer.pixels(in: change.rect)
            layer.buffer.setPixels(pixels, in: change.rect)
            changed = changed.union(change.rect)
        }
        return changed
    }

    /// A text layer is always its words drawn. Undo on Active Layer can take an Edit Text step out from under a later
    /// resize or crop, so the buffers that step swaps back may show older words than the layer now has (the overnight
    /// monkey test, 2026-11-03). It can also take out a blur that turned text into pixels in place, and an older layer
    /// change then brings the words back over the blurred buffer; they're drawn sharp, as they were then (the overnight
    /// monkey test, 2026-12-15; Leah).
    private func redrawStaleText(on canvas: Canvas, among layers: [Layer]? = nil) {
        for layer in layers ?? canvas.layers {
            guard let text = layer.text, text.isUpright, text.hasFont else { continue }
            let drawn = text.drawn(size: canvas.size, colorSpace: canvas.colorSpace)
            if layer.buffer.contentHash() != drawn.contentHash() { layer.buffer = drawn }
        }
    }

    /// Forgets the steps that could be redone. Used when a preview that was a real step is cancelled.
    public func forgetRedo() {
        discardRedo()
        revision += 1
    }

    private func discardRedo() {
        for entry in redoStack where !entry.isSpilled {
            tileBytes -= entry.byteCount
        }
        redoStack.removeAll()
    }

    /// Drops undo steps up to and including `index`, oldest first. Used when spilled data can't be read back.
    private func discardUndo(through index: Int) {
        for entry in undoStack[...index] where !entry.isSpilled {
            tileBytes -= entry.byteCount
        }
        undoStack.removeFirst(index + 1)
    }

    // MARK: Undo on Active Layer (FR-8.3)

    /// The step Undo on Active Layer would take back for `layer`, or nil if it isn't available.
    public func undoOnLayerActionName(_ layer: LayerID, canvas: Canvas) -> String? {
        // Placing a floating selection would make a newer step on the layer, so which step would be taken back
        // isn't known until it's placed (review G, finding 1).
        guard canvas.selection.floating?.layerID != layer else { return nil }
        return candidate(for: layer, canvas: canvas).map { undoStack[$0].name }
    }

    /// The most recent step, to ask later with `isDone` whether it's still done (not undone or thrown away).
    public var lastStep: AnyObject? { undoStack.last }

    public func isDone(_ step: AnyObject) -> Bool {
        undoStack.contains { $0 === step }
    }

    /// The crop, resize, rotation and flip steps that brought the canvas to how it is now. Equal lists mean the
    /// same geometry, so Revert Layer can tell whether the image was turned since the save (review G, finding 4).
    public var geometrySteps: [ObjectIdentifier] {
        undoStack.filter { $0.geometry != nil || $0.transform != nil || $0.replacesPicture }.map(ObjectIdentifier.init)
    }

    /// Takes back the most recent step that changed `layer`, leaving later steps on other layers in place.
    /// It becomes a new step itself, so ⌘Z can bring the change back.
    @discardableResult
    public func undoOnLayer(_ layer: LayerID, canvas: Canvas) -> Bool {
        guard let index = candidate(for: layer, canvas: canvas) else { return false }
        let entry = undoStack[index]
        guard load(entry) else { return false }
        let reversal = HistoryEntry(name: "Undo \(entry.name)", changes: [], selectionBefore: canvas.selection, selectionAfter: canvas.selection)
        if let state = entry.layers, let record = state.records.first(where: { $0.layer.id == layer }), let target = canvas.layer(withID: layer) {
            // Put back only this layer's settings and pixels; the step before keeps the rest of the stack as it is now.
            let current = canvas.layerStackState
            // Its group is the same: `candidate` refuses a step that moved it into or out of one.
            target.settings = record.settings
            // Undoing Delete Mask or Apply Mask on one layer brings the mask back (review X, finding 2).
            target.mask = record.mask
            target.buffer = record.buffer
            redrawStaleText(on: canvas, among: [target])
            reversal.layers = current
        } else {
            // Swapping writes the old pixels back and leaves the newer ones in the entry: the reversal's undo.
            _ = swapPixels(entry, on: canvas)
            reversal.changes = entry.changes
            reversal.texts = entry.texts
        }
        tileBytes -= entry.byteCount
        undoStack.remove(at: index)
        discardRedo()
        reversal.thumbnail = makeThumbnail?(canvas, thumbnailKey)
        undoStack.append(reversal)
        tileBytes += reversal.byteCount
        revision += 1
        spillToBudget(canvas: canvas)
        return true
    }

    /// The newest undo step that changed `layer`, if it changed nothing else.
    private func candidate(for layer: LayerID, canvas: Canvas) -> Int? {
        let now = canvas.layerStackState
        guard let currentRecord = now.records.first(where: { $0.layer.id == layer }) else { return nil }
        for index in undoStack.indices.reversed() {
            let entry = undoStack[index]
            // A whole-canvas change replaced every layer's pixels; nothing older can be pulled out alone.
            if entry.geometry != nil || entry.transform != nil || entry.replacesPicture { return nil }
            if let before = entry.layers {
                // A step that changed the size can't be taken back on one layer alone (review U, finding 1).
                guard before.size == now.size else { return nil }
                // Nothing newer touched this layer, so its record now is what this step left it as.
                guard let record = before.records.first(where: { $0.layer.id == layer }) else { return nil }
                let changedThisLayer = !record.matches(currentRecord)
                guard changedThisLayer else { continue }
                // Going into or out of a group changes the stack's shape, not just this layer (stage 26).
                guard record.settings.groupID == currentRecord.settings.groupID else { return nil }
                // A mask brought back that the layer no longer has: an older crop, resize or turn reached only the
                // masks on the picture then, so ⌘Z back past it would leave this one the wrong size (the overnight
                // monkey, 2026-12-07). Plain Undo still takes the step back.
                if let mask = record.mask, mask !== currentRecord.mask,
                   undoStack[..<index].contains(where: { $0.geometry != nil || $0.transform != nil || $0.replacesPicture }) {
                    return nil
                }
                // Only a step that changed just this layer, and kept the same layers in the same order, stands alone.
                let others = zip(before.records, now.records).allSatisfy { a, b in
                    a.layer === b.layer && (a.layer.id == layer || a.matches(b))
                }
                return before.records.count == now.records.count && others ? index : nil
            }
            // Its mask's strokes are the layer's too (Q28.8).
            let own = Set([layer] + (canvas.layer(withID: layer)?.mask.map { [$0.id] } ?? []))
            let touched = entry.changes.contains { own.contains($0.key.layer) } || entry.texts.contains { own.contains($0.layer) }
            guard touched else { continue }
            let alone = entry.changes.allSatisfy { own.contains($0.key.layer) } && entry.texts.allSatisfy { own.contains($0.layer) }
            return alone ? index : nil
        }
        return nil
    }

    // MARK: Spilling

    /// Spills steps furthest from the present first, never the newest undo or redo step.
    private func spillToBudget(canvas: Canvas) {
        fileFinishedEvictions()
        refreshLayerBytes(canvas: canvas)
        guard byteCount > byteBudget else { return }
        for entry in undoStack.dropLast() + redoStack.dropLast() {
            if !entry.isSpilled, entry.hasSpillableData, !spill(entry, canvas: canvas) { return }
            if entry.layers != nil, !evictLayers(of: entry, canvas: canvas) { return }
            if byteCount <= byteBudget { return }
        }
    }

    /// Layer buffers that steps hold but the canvas doesn't use, still in memory. Untouched buffers
    /// (new empty layers and adjustment layers) cost nothing and are left out.
    private func heldLayerBuffers(of entries: [HistoryEntry], canvas: Canvas) -> [PixelBuffer] {
        // Buffers a geometry step holds are already counted in tileBytes (review A, finding 7).
        let geometryHeld = (undoStack + redoStack).filter { !$0.isSpilled }.flatMap { $0.geometry?.buffers?.values.map(ObjectIdentifier.init) ?? [] }
        let inCanvas = Set(canvas.allLayers.map { ObjectIdentifier($0.buffer) } + geometryHeld)
        var seen = Set<ObjectIdentifier>()
        var buffers: [PixelBuffer] = []
        for entry in entries {
            // A layer's mask too: a deleted or applied mask is held only here (review X, finding 11).
            for buffer in (entry.layers?.records ?? []).flatMap(\.buffers) {
                let id = ObjectIdentifier(buffer)
                guard !inCanvas.contains(id), !isEvicted(buffer), evicting[id] == nil, seen.insert(id).inserted,
                      !buffer.isUntouched else { continue }
                buffers.append(buffer)
            }
        }
        return buffers
    }

    private func refreshLayerBytes(canvas: Canvas) {
        evicted = evicted.filter { $0.value.buffer != nil }
        diskCopies = diskCopies.filter { $0.value.copy.buffer != nil }
        layerBytes = heldLayerBuffers(of: undoStack + redoStack, canvas: canvas).reduce(0) { $0 + $1.width * $1.height * MemoryLayout<Pixel>.stride }
    }

    private func isEvicted(_ buffer: PixelBuffer) -> Bool {
        evicted[ObjectIdentifier(buffer)]?.buffer === buffer
    }

    /// Writes the step's layer buffers that only history holds to the spill file and frees their memory.
    /// The buffer objects stay, so undo puts back the very same buffers.
    private func evictLayers(of entry: HistoryEntry, canvas: Canvas) -> Bool {
        let buffers = heldLayerBuffers(of: [entry], canvas: canvas)
        guard !buffers.isEmpty else { return true }
        if spillStore == nil { spillStore = try? SpillStore() }
        guard let store = spillStore else { return false }
        for buffer in buffers {
            let id = ObjectIdentifier(buffer)
            // A layer read back unchanged reuses its copy on disk, which is quick, so only fresh ones go to the background.
            if evictsInBackground, !(diskCopies[id].map { $0.copy.buffer === buffer } ?? false) {
                evictInBackground(buffer)
            } else {
                guard evict(buffer, store: store) else { return false }
            }
            layerBytes -= buffer.width * buffer.height * MemoryLayout<Pixel>.stride
        }
        return true
    }

    private func evictInBackground(_ buffer: PixelBuffer) {
        evicting[ObjectIdentifier(buffer)] = buffer
        let job = EvictionJob(buffer: buffer)
        let finished = finishedEvictions
        evictionQueue.async {
            // One core, band by band: it isn't waited for, and the other cores stay free for the next step (AC-27).
            finished.add(job.buffer, SpillStore.compressedBands(of: job.buffer, parallel: false))
        }
    }

    /// Writes background-compressed layers to the spill file and frees them, unless an undo took them back.
    private func fileFinishedEvictions() {
        for (buffer, compressed) in finishedEvictions.take() {
            let id = ObjectIdentifier(buffer)
            guard evicting[id] === buffer else { continue }
            evicting[id] = nil
            // If compressing failed, the layer stays in memory and is counted again.
            guard let compressed else { continue }
            if spillStore == nil { spillStore = try? SpillStore() }
            guard let store = spillStore else { continue }
            guard let locations = store.appendAll(compressed) else { continue }
            diskCopies[id] = nil
            buffer.discardContents()
            evicted[id] = EvictedBuffer(buffer: buffer, locations: locations)
        }
    }

    /// Writes `buffer` to the spill file (or reuses its copy there, if its pixels haven't changed since it was
    /// read back) and frees its memory in place.
    private func evict(_ buffer: PixelBuffer, store: SpillStore) -> Bool {
        let id = ObjectIdentifier(buffer)
        let locations: [SpillStore.Location]
        if let earlier = diskCopies[id], earlier.copy.buffer === buffer, earlier.hash == buffer.fingerprint() {
            locations = earlier.copy.locations
        } else {
            guard let compressed = SpillStore.compressedBands(of: buffer), let written = store.appendAll(compressed) else { return false }
            locations = written
        }
        diskCopies[id] = nil
        buffer.discardContents()
        evicted[id] = EvictedBuffer(buffer: buffer, locations: locations)
        return true
    }

    /// Reads an evicted layer buffer back from the spill file.
    private func restore(_ buffer: PixelBuffer) -> Bool {
        let id = ObjectIdentifier(buffer)
        if evicting[id] === buffer {
            // Still in memory: wait for the compression to stop reading it, then keep it.
            evictionQueue.sync {}
            evicting[id] = nil
            return true
        }
        guard let stored = evicted[id], stored.buffer === buffer else { return true }
        guard let store = spillStore, let hashes = store.readBands(stored.locations, into: buffer, preparing: { buffer.reuseContents() }) else {
            return false
        }
        evicted[id] = nil
        diskCopies[id] = (stored, PixelBuffer.fingerprint(combining: hashes))
        return true
    }

    private func spill(_ entry: HistoryEntry, canvas: Canvas) -> Bool {
        if spillStore == nil { spillStore = try? SpillStore() }
        guard let store = spillStore else { return false }
        // Compressing is the slow part, so the tiles compress on all cores and are then written in order.
        let compressed = ParallelRows.map(entry.changes.count) { index in
            entry.changes[index].pixels.flatMap { try? SpillStore.compress($0) }
        }
        var locations: [SpillStore.Location] = []
        for data in compressed {
            guard let data, let location = try? store.append(data) else { return false }
            locations.append(location)
        }
        // A crop or resize step keeps its buffers' identity: other steps may hold the same buffers, so they're
        // written out and freed in place like history-only layers, never replaced by new objects. Empty and
        // adjustment layers have nothing to write (overnight soak; review A, finding 4).
        if let buffers = entry.geometry?.buffers {
            let inCanvas = Set(canvas.allLayers.map { ObjectIdentifier($0.buffer) })
            for buffer in buffers.values where !inCanvas.contains(ObjectIdentifier(buffer)) && !isEvicted(buffer) && !buffer.isUntouched {
                guard evict(buffer, store: store) else { return false }
            }
        }
        let bytes = entry.byteCount
        for (change, location) in zip(entry.changes, locations) {
            change.pixels = nil
            change.spillLocation = location
        }
        entry.isSpilled = true
        tileBytes -= bytes
        return true
    }

    /// Brings a spilled entry back into memory. Returns false if its data can't be read.
    private func load(_ entry: HistoryEntry) -> Bool {
        // A layer step and a crop or resize can share a buffer, so either may find it written out.
        let shared = (entry.layers?.records.flatMap(\.buffers) ?? []) + (entry.geometry?.buffers.map { Array($0.values) } ?? [])
        for buffer in shared {
            guard restore(buffer) else { return false }
        }
        guard entry.isSpilled else { return true }
        guard let store = spillStore else { return false }
        var stored: [(data: Data, count: Int)] = []
        for change in entry.changes {
            guard let location = change.spillLocation, let data = try? store.readCompressed(location) else { return false }
            stored.append((data, change.rect.area))
        }
        let decoded = ParallelRows.map(stored.count) { index in try? SpillStore.decompress(stored[index].data, count: stored[index].count) }
        var loaded: [[Pixel]] = []
        for pixels in decoded {
            guard let pixels else { return false }
            loaded.append(pixels)
        }
        for (change, pixels) in zip(entry.changes, loaded) {
            change.pixels = pixels
            change.spillLocation = nil
        }
        entry.isSpilled = false
        tileBytes += entry.byteCount
        return true
    }
}

/// An append-only scratch file of LZ4-compressed tile data, deleted when the history goes away.
/// The scratch file undo steps and History Snapshots are written to, compressed (LZ4). A whole buffer goes in bands of
/// rows (`GeometryChange.bands`), each compressed on its own, so they compress and decompress on all cores.
final class SpillStore {
    struct Location {
        let offset: UInt64
        let length: Int
    }

    enum Failure: Error {
        case corrupt
    }

    private let url: URL
    private let handle: FileHandle
    private(set) var end: UInt64 = 0

    init() throws {
        url = FileManager.default.temporaryDirectory.appending(path: "colorbee-history-\(UUID().uuidString).bin")
        guard FileManager.default.createFile(atPath: url.path, contents: nil) else {
            throw CocoaError(.fileWriteUnknown)
        }
        handle = try FileHandle(forUpdating: url)
        // The open handle keeps working without a name on disk, and the data goes when Colorbee does, even
        // after a crash: it can hold pixels from before a redaction (review H, finding 5).
        try? FileManager.default.removeItem(at: url)
    }

    var path: String { url.path }

    deinit {
        try? handle.close()
        try? FileManager.default.removeItem(at: url)
    }

    static func compress(_ pixels: [Pixel]) throws -> Data {
        let raw = pixels.withUnsafeBytes { Data($0) }
        return try (raw as NSData).compressed(using: .lz4) as Data
    }

    static func decompress(_ compressed: Data, count: Int) throws -> [Pixel] {
        let raw = try (compressed as NSData).decompressed(using: .lz4) as Data
        guard raw.count == count * MemoryLayout<Pixel>.stride else { throw Failure.corrupt }
        return raw.withUnsafeBytes { Array($0.bindMemory(to: Pixel.self)) }
    }

    func append(_ compressed: Data) throws -> Location {
        try handle.seek(toOffset: end)
        try handle.write(contentsOf: compressed)
        let location = Location(offset: end, length: compressed.count)
        end += UInt64(compressed.count)
        return location
    }

    /// `buffer`'s bands compressed, on all cores or, with `parallel` off, on this one; nil if any band couldn't be.
    static func compressedBands(of buffer: PixelBuffer, parallel: Bool = true) -> [Data]? {
        let bands = GeometryChange.bands(of: buffer.size)
        let compress = { (index: Int) in try? Self.compress(buffer.pixels(in: bands[index])) }
        let compressed = parallel ? ParallelRows.map(bands.count, compress) : bands.indices.map(compress)
        return compressed.allSatisfy { $0 != nil } ? compressed.map { $0! } : nil
    }

    /// Appends each in order; nil if any couldn't be written.
    func appendAll(_ compressed: [Data]) -> [Location]? {
        var locations: [Location] = []
        for data in compressed {
            guard let location = try? append(data) else { return nil }
            locations.append(location)
        }
        return locations
    }

    /// Reads a buffer's bands back into it, on all cores, calling `preparing` once they're all read and before any is
    /// written. Each band's fingerprint, hashed while its rows are in cache; nil if anything couldn't be read.
    func readBands(_ locations: [Location], into buffer: PixelBuffer, preparing: () -> Void = {}) -> [Int]? {
        let bands = GeometryChange.bands(of: buffer.size)
        guard locations.count == bands.count else { return nil }
        var data: [Data] = []
        for location in locations {
            guard let compressed = try? readCompressed(location) else { return nil }
            data.append(compressed)
        }
        preparing()
        // Each band writes only its own rows.
        let decoded = ParallelRows.map(bands.count) { index -> Int? in
            guard let pixels = try? Self.decompress(data[index], count: bands[index].area) else { return nil }
            buffer.setPixels(pixels, in: bands[index])
            return PixelBuffer.fingerprint(band: pixels, width: buffer.width)
        }
        let hashes = decoded.compactMap { $0 }
        return hashes.count == bands.count ? hashes : nil
    }

    func readCompressed(_ location: Location) throws -> Data {
        try handle.seek(toOffset: location.offset)
        guard let compressed = try handle.read(upToCount: location.length), compressed.count == location.length else {
            throw Failure.corrupt
        }
        return compressed
    }
}

/// A layer handed to the eviction queue. History doesn't touch it while it's there: an undo that needs it waits.
private struct EvictionJob: @unchecked Sendable {
    let buffer: PixelBuffer
}

/// Compressed layers waiting to be filed by History on its own thread.
private final class FinishedEvictions: @unchecked Sendable {
    private let lock = NSLock()
    private var items: [(PixelBuffer, [Data]?)] = []

    func add(_ buffer: PixelBuffer, _ compressed: [Data]?) {
        lock.withLock { items.append((buffer, compressed)) }
    }

    func take() -> [(PixelBuffer, [Data]?)] {
        lock.withLock {
            defer { items = [] }
            return items
        }
    }
}
