import Foundation
import Testing
@testable import ColorbeeCore

/// Overnight monkey test, 2026-11-03: Undo on Active Layer on an Edit Text, then Undo of the Resize Canvas before it.
struct TextGeometryUndoTests {
    private let context = SelectionContext(color2: .white)
    @Test func undoingAResizeAfterUndoOnLayerKeepsTextMatchingItsWords() throws {
        let canvas = Canvas(size: IntSize(width: 114, height: 59), colorSpace: Canvas.defaultColorSpace, background: Pixel(r: 200, g: 200, b: 200))
        let history = History(byteBudget: .max)
        let s = TextSpec(text: "x", origin: Point2D(x: 6, y: 28), fontFamily: "Helvetica Neue", fontSize: 18, color: Pixel(r: 0x4B, g: 0x9C, b: 0x27))
        LayerActions.addText(s, canvas: canvas, history: history, context: context)
        ImageActions.resizeCanvas(to: IntSize(width: 134, height: 75), canvas: canvas, history: history, context: context)
        var s2 = s; s2.text = "API key"
        #expect(LayerActions.setText(s2, layerAt: 1, canvas: canvas, history: history, context: context))
        let layer = canvas.layers[1]
        func ok() -> Bool { layer.buffer.contentHash() == layer.text!.drawn(size: canvas.size, colorSpace: canvas.colorSpace).contentHash() }
        #expect(ok(), "after edit")
        #expect(history.undoOnLayer(layer.id, canvas: canvas))
        #expect(layer.text?.spec.text == "x", "text after undo: \(layer.text?.spec.text ?? "nil")")
        #expect(ok(), "after undoOnLayer")
        history.undo(on: canvas); #expect(ok(), "undo1")
        history.undo(on: canvas); #expect(ok(), "undo2")
        history.redo(on: canvas); history.redo(on: canvas); #expect(ok(), "redo")
    }

    /// Overnight monkey test, 2026-12-15: a blur on text, Undo on Active Layer on it, then ⌘Z back past the blend mode
    /// change before it gave the words back over the blurred pixels. They're drawn sharp, as they were then (Leah).
    @Test func undoingAnOlderLayerChangeAfterUndoOnLayerKeepsTextMatchingItsWords() throws {
        let canvas = Canvas(size: IntSize(width: 80, height: 40), colorSpace: Canvas.defaultColorSpace, background: Pixel(r: 200, g: 200, b: 200))
        let history = History(byteBudget: .max)
        let s = TextSpec(text: "Hello", origin: Point2D(x: 6, y: 24), fontFamily: "Helvetica Neue", fontSize: 18, color: Pixel(r: 200, g: 30, b: 30))
        LayerActions.addText(s, canvas: canvas, history: history, context: context)
        let layer = canvas.layers[1]
        func ok() -> Bool { layer.text.map { layer.buffer.contentHash() == $0.drawn(size: canvas.size, colorSpace: canvas.colorSpace).contentHash() } ?? true }
        #expect(LayerActions.update("Blend Mode", layerAt: 1, canvas: canvas, history: history) { $0.blendMode = .hardLight })
        let all = try #require(SelectionMask.rectangle(canvas.bounds, clippedTo: canvas.bounds))
        #expect(AutoRedact.apply(.gaussianBlur(radius: 4), in: all, canvas: canvas, history: history) == .redacted)
        #expect(layer.text == nil, "the blur makes the text pixels")
        #expect(history.undoOnLayer(layer.id, canvas: canvas))
        #expect(layer.text != nil && ok(), "after Undo on Active Layer")
        history.undo(on: canvas)
        #expect(layer.text == nil, "⌘Z brings the blur back")
        history.undo(on: canvas)
        #expect(layer.text != nil && layer.blendMode == .normal, "back before the blend mode change")
        #expect(ok(), "the words are drawn sharp")
        history.redo(on: canvas); #expect(layer.text == nil, "redo the blend mode change")
        history.redo(on: canvas); #expect(ok(), "redo")
    }
}
