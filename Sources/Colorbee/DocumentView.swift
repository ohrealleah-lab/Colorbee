import AppKit
import ColorbeeCore
import SwiftUI

struct DocumentView: View {
    @Bindable var editor: Editor
    let canvasView: CanvasView

    var body: some View {
        VStack(spacing: 0) {
            PaletteBar(editor: editor) { ToolOptions(editor: editor) }
                .disabled(editor.activeEffect != nil)
            Divider()
            // Docked rather than a sheet, so the image stays fully visible while the preview updates.
            if let kind = editor.activeEffect {
                EffectBar(editor: editor, kind: kind)
                Divider()
            }
            if editor.comparison != nil {
                CompareBar(editor: editor)
                Divider()
            }
            CanvasHost(view: canvasView)
                .overlay { RedactionBadges(editor: editor) }
                .overlay(alignment: .top) {
                    if let progress = editor.fillProgress {
                        HStack(spacing: 8) {
                            ProgressView(value: progress)
                                .progressViewStyle(.circular)
                                .controlSize(.small)
                            Text("Filling… Esc stops")
                        }
                        .font(.system(size: 12))
                        .padding(.horizontal, 12)
                        .frame(height: 28)
                        .glassEffect(.regular, in: Capsule())
                        .padding(.top, 12)
                    } else if editor.isFindingSubject || editor.isReadingText || editor.isFindingEyes {
                        Label(editor.isReadingText ? "Reading text…" : editor.isFindingEyes ? "Finding eyes…"
                              : editor.isFindingObject ? "Looking closer… Esc stops"
                              : editor.activeEffect == .pickSubject ? "Looking closer…" : "Finding the subject…",
                              systemImage: editor.isReadingText ? "text.viewfinder" : editor.isFindingEyes ? "eye" : "person.crop.rectangle")
                            .font(.system(size: 12))
                            .padding(.horizontal, 12)
                            .frame(height: 28)
                            .glassEffect(.regular, in: Capsule())
                            .padding(.top, 12)
                    }
                }
                // "Copied 42 words": fades by itself.
                .overlay(alignment: .bottom) {
                    if let notice = editor.notice {
                        Text(notice.text)
                            .font(.system(size: 13))
                            .padding(.horizontal, 14)
                            .frame(height: 30)
                            .glassEffect(.regular, in: Capsule())
                            .padding(.bottom, 16)
                            .transition(.opacity)
                            .id(notice.id)
                            .accessibilityAddTraits(.updatesFrequently)
                    }
                }
                .animation(.easeInOut(duration: 0.3), value: editor.notice)
                .alert("Couldn't use the subject", isPresented: Binding(get: { editor.subjectMessage != nil }, set: { if !$0 { editor.subjectMessage = nil } })) {
                    Button("OK") { editor.subjectMessage = nil }
                } message: {
                    Text(editor.subjectMessage ?? "")
                }
                .overlay {
                    if editor.showsRulers { Rulers(editor: editor) }
                }
                // The pages, down the left (FR-11.6), once there's more than one.
                .overlay(alignment: .leading) {
                    if editor.pageCount > 1, editor.showsPageSidebar {
                        PageSidebar(editor: editor)
                            .transition(.move(edge: .leading).combined(with: .opacity))
                    }
                }
                // Floats over the gray surround rather than narrowing the canvas, as in the mockups.
                .overlay(alignment: .trailing) {
                    if editor.isSidebarOpen {
                        Sidebar(editor: editor)
                            .transition(.move(edge: .trailing).combined(with: .opacity))
                    }
                }
                .animation(.snappy(duration: 0.2), value: editor.isSidebarOpen)
                .sheet(isPresented: autoRedactBinding) {
                    AutoRedactSheet(editor: editor)
                }
            if editor.showsStatusBar {
                Divider()
                StatusBar(editor: editor)
            }
        }
        .toolbar { DocumentToolbar(editor: editor) }
        .sheet(isPresented: $editor.isCanvasPropertiesOpen) {
            CanvasPropertiesSheet(editor: editor)
        }
        .sheet(isPresented: Binding(get: { editor.selectionChange != nil }, set: { if !$0 { editor.cancelSelectionChange() } })) {
            SelectionChangeSheet(editor: editor)
        }
        .sheet(isPresented: $editor.isResizeSkewOpen) {
            ResizeSkewSheet(editor: editor, base: editor.resizeSkewBaseSize, appliesToSelection: editor.hasSelection)
        }
        .alert("Nothing was redacted", isPresented: Binding(get: { editor.redactionMessage != nil }, set: { if !$0 { editor.redactionMessage = nil } })) {
            Button("OK") { editor.redactionMessage = nil }
        } message: {
            Text(editor.redactionMessage ?? "")
        }
        // After a redaction, the image as it was pasted is still in Clipboard History (Leah; review H, finding 2).
        // Text read with Copy Text before the redaction is offered the same way (Leah, 2026-10-11; review N, finding 3).
        .alert(cleanupTitle, isPresented: Binding(get: { editor.clipboardCleanup != nil }, set: { if !$0 { editor.clipboardCleanup = nil } })) {
            Button("Remove") { editor.removeClipboardSources() }
                .keyboardShortcut(.defaultAction)
            Button("Keep", role: .cancel) { editor.clipboardCleanup = nil }
        } message: {
            Text(cleanupMessage)
        }
        // While the Auto-Redact review is open, it asks from there instead.
        .snapshotQuestion(editor, shown: editor.autoRedact == nil)
        // Esc in Adjust Photo with changes made (Leah, 2026-11-20). Keep Editing is the safe default for Return and Esc.
        .alert("Discard your Adjust Photo changes?", isPresented: $editor.asksToDiscardPhoto) {
            Button("Discard", role: .destructive) { editor.cancelEffect() }
            Button("Keep Editing", role: .cancel) {}
                .keyboardShortcut(.defaultAction)
        } message: {
            Text("The picture goes back to how it was before Adjust Photo opened.")
        }
    }
}

extension View {
    /// Before a redaction that deletes History Snapshots (Leah, 2026-11-01). Redacting is the default.
    func snapshotQuestion(_ editor: Editor, shown: Bool) -> some View {
        let count = editor.snapshotQuestion?.count ?? 0
        return alert(count == 1 ? "Delete 1 History Snapshot?" : "Delete \(count) History Snapshots?",
                     isPresented: Binding(get: { shown && editor.snapshotQuestion != nil }, set: { if !$0 { editor.snapshotQuestion = nil } })) {
            Button("Delete Snapshots and Redact", role: .destructive) { editor.deleteSnapshotsAndRedact() }
                .keyboardShortcut(.defaultAction)
            Button("Cancel", role: .cancel) { editor.snapshotQuestion = nil }
        } message: {
            Text("Snapshots taken before this redaction still show what it covers, so they're deleted with it. Undo won't bring them back.")
        }
    }
}

extension DocumentView {
    fileprivate var cleanupTitle: String {
        switch (editor.clipboardCleanup?.images.isEmpty == false, editor.clipboardCleanup?.text == true) {
        case (true, true): "Remove the unredacted image and text from Clipboard History and the clipboard?"
        case (false, true): "Remove the unredacted text from the clipboard?"
        default: "Remove the unredacted image from Clipboard History and the clipboard?"
        }
    }

    fileprivate var cleanupMessage: String {
        let images = editor.clipboardCleanup?.images.isEmpty == false, text = editor.clipboardCleanup?.text == true
        var parts: [String] = []
        if images { parts.append("Clipboard History still has the image this was pasted from, before the redaction. If it's still on the clipboard, that's cleared too.") }
        if text { parts.append("The clipboard still has the text Copy Text read from this image before the redaction.") }
        parts.append("Anything you've copied since is left alone.")
        return parts.joined(separator: " ")
    }

    fileprivate var autoRedactBinding: Binding<Bool> {
        Binding(get: { editor.autoRedact != nil }, set: { if !$0, editor.autoRedact != nil { editor.cancelAutoRedact() } })
    }
}

private struct CanvasHost: NSViewRepresentable {
    let view: CanvasView

    func makeNSView(context: Context) -> CanvasView { view }
    func updateNSView(_ nsView: CanvasView, context: Context) {}
}

/// Smoothing (stage 31): one value for every tool that has it (Q31.2), remembered; only this slider saves it.
private struct SmoothingControl: View {
    @Bindable var editor: Editor

    var body: some View {
        let smoothing = Binding(get: { editor.smoothing }, set: {
            editor.smoothing = $0
            UserDefaults.standard.set($0, forKey: Editor.smoothingKey)
        })
        Text("Smoothing")
        Slider(value: smoothing, in: 0...1)
            .frame(width: 70)
            .accessibilityLabel("Smoothing")
            .help("Steadies the line: it follows the pointer on a string and ignores small wobbles, then catches up when you let go. 0% is off.")
        Text("\(Int((editor.smoothing * 100).rounded()))%")
            .monospacedDigit()
            .frame(width: 36, alignment: .trailing)
            .scrubs(smoothing, in: 0...1, step: 0.01)
    }
}

/// Settings for the active tool.
private struct ToolOptions: View {
    @Bindable var editor: Editor

    var body: some View {
        switch editor.tool {
        case .brush:
            SmoothingControl(editor: editor)
            hint("\(editor.brush.name) · Shift keeps the stroke straight · pressure \(editor.usesPressure ? "on" : "off")")
        case .eraser:
            SmoothingControl(editor: editor)
            Toggle("Color Eraser", isOn: $editor.colorEraserMode)
                .help("On: dragging replaces only Color 1 with Color 2. Right-drag always does.")
            Text("Tolerance")
            Slider(value: $editor.colorEraserTolerance, in: 0...1)
                .frame(width: 100)
                .accessibilityLabel("Color Eraser tolerance")
            Text("\(Int((editor.colorEraserTolerance * 100).rounded()))%")
                .monospacedDigit()
                .frame(width: 36, alignment: .trailing)
                .scrubs($editor.colorEraserTolerance, in: 0...1, step: 0.01)
            hint(editor.colorEraserMode ? "Drag replaces Color 1 with Color 2 · [ and ] change the size"
                 : "Right-drag replaces Color 1 with Color 2 · [ and ] change the size")
        case .fill:
            Text("Tolerance")
            Slider(value: $editor.fillTolerance, in: 0...1)
                .frame(width: 120)
                .accessibilityLabel("Fill tolerance")
            Text("\(Int((editor.fillTolerance * 100).rounded()))%")
                .monospacedDigit()
                .frame(width: 36, alignment: .trailing)
                .scrubs($editor.fillTolerance, in: 0...1, step: 0.01)
            Toggle("Sample All Layers", isOn: $editor.fillSamplesAllLayers)
                .help("Find the area to fill in all visible layers together, and fill it on this layer")
        case .eyedropper:
            Picker("Sample Size", selection: $editor.eyedropperSampleSize) {
                Text("1 px").tag(1)
                Text("3 × 3").tag(3)
                Text("5 × 5").tag(5)
            }
            .fixedSize()
            .help("Pick one pixel, or the average of the pixels around it, which smooths out noise and blended edges")
            hint("Click: Color 1 · Right-click: Color 2 · Option: all layers")
            Button("Add Color 1 to Custom Colors") { CustomColors.shared.add(editor.color1) }
                .help("Keep Color 1 in the next custom-color slot")
        case .gradient:
            Picker("Gradient", selection: $editor.gradientMode) {
                ForEach(GradientMode.allCases, id: \.self) { Text($0.name).tag($0) }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
            hint("Right-drag reverses")
        case .measure:
            hint("Drag between two points · the status bar shows the distance")
        case .magnifier:
            hint("Click to zoom in · right-click or Option-click to zoom out")
        case .magicWand:
            Picker("Select by", selection: $editor.wandMode) {
                ForEach(Editor.WandMode.allCases, id: \.self) { Text($0.name).tag($0) }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
            .help("Color selects similar colors; Object selects the thing you click, found on this Mac")
            Group {
                Text("Tolerance")
                Slider(value: $editor.wandTolerance, in: 0...1)
                    .frame(width: 100)
                Text("\(Int((editor.wandTolerance * 100).rounded()))%")
                    .monospacedDigit()
                    .frame(width: 36, alignment: .trailing)
                    .scrubs($editor.wandTolerance, in: 0...1, step: 0.01)
                Toggle("Contiguous", isOn: $editor.wandContiguous)
                    .help("Contiguous selects only the connected area; off selects every matching pixel")
            }
            .disabled(editor.wandMode == .object)
            Toggle("Sample All Layers", isOn: $editor.wandSamplesAllLayers)
                .help(editor.wandMode == .object ? "Look for the object in all visible layers together, not just this layer"
                      : "Select by the colors of all visible layers together, not just this layer")
            selectionOptions
        case .rectangleSelect, .ellipseSelect, .lassoSelect:
            Text("Feather")
            HStack(spacing: 2) {
                TextField("Feather", value: Binding(get: { Int(editor.selectionFeather) }, set: { editor.selectionFeather = Double(min(100, max(0, $0))) }),
                          format: .number)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 44)
                    .labelsHidden()
                Text("px").foregroundStyle(Theme.secondaryInk)
            }
            .help("How soft each new selection's edge is: 0 for a hard edge, up to 100 px")
            selectionOptions
        case .shape:
            hint(editor.shapeKind.hint)
        case .text:
            TextStyleMenu(editor: editor, store: TextStyleStore.shared)
            TextOptions(style: $editor.textStyle)
            // Remembered for next time; only this switch saves it.
            Toggle("Editable", isOn: Binding(get: { editor.textIsEditable }, set: {
                editor.textIsEditable = $0
                UserDefaults.standard.set($0, forKey: Editor.editableTextKey)
            }))
            .toggleStyle(.checkbox)
            .fixedSize()
            .help("On: placed text becomes a text layer you can double-click to edit later. Off: it becomes pixels, as in Paint.")
        case .pencil:
            hint("1 px · Shift draws straight lines")
        case .retouch:
            let kind = editor.retouchKind
            SmoothingControl(editor: editor)
            if kind.hasRange {
                Picker("Range", selection: $editor.toneRange) {
                    Text("Shadows").tag(ToneRange.shadows)
                    Text("Midtones").tag(ToneRange.midtones)
                    Text("Highlights").tag(ToneRange.highlights)
                }
                .pickerStyle(.segmented)
                .labelsHidden()
                .fixedSize()
                .help("Which tones change most")
            }
            if kind.hasStrength {
                Text("Strength")
                Slider(value: $editor.retouchStrength, in: 0.01...1)
                    .frame(width: 90)
                    .accessibilityLabel("Strength")
                Text("\(Int((editor.retouchStrength * 100).rounded()))%").monospacedDigit()
            }
            if !kind.fillsArea {
                Text("Hardness")
                Slider(value: $editor.retouchHardness, in: 0...1)
                    .frame(width: 70)
                    .accessibilityLabel("Hardness")
                Text("\(Int((editor.retouchHardness * 100).rounded()))%").monospacedDigit()
            }
            if kind == .cloneStamp {
                Toggle("Aligned", isOn: $editor.cloneAligned)
                    .help("On: the offset stays from stroke to stroke. Off: every stroke starts again from the source")
                Toggle("Match Tone", isOn: $editor.cloneMatchesTone)
                    .help("Blend the copy's brightness and color into what's around it, for patching like with like (sky over sky, skin over skin). Turn it off to copy an object")
            }
            if kind.canSampleAllLayers {
                Toggle("Sample All Layers", isOn: $editor.retouchSamplesAllLayers)
                    .fixedSize()
                    .help("Read what all visible layers show and write into this one, so you can retouch on an empty layer above")
            }
            hint(kind.hint)
            HelpButton(anchor: kind == .cloneStamp ? .cloneStamp : .retouchTools)
                .controlSize(.small)
        case .redactBrush:
            Picker("Treatment", selection: $editor.redactTreatment) {
                Text("Solid Fill").tag(RedactionTreatment.solidFill)
                Text("Blur").tag(RedactionTreatment.blur)
                Text("Pixelate").tag(RedactionTreatment.pixelate)
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
            .help("How what you paint over is hidden. Solid Fill (Color 1) is the safest")
            SmoothingControl(editor: editor)
            hint("Applied when you let go, on every layer · Shift paints a straight line")
        case .stepBadge:
            Picker("Badges", selection: $editor.badgeStyle) {
                Text("1, 2, 3").tag(BadgeStyle.numbers)
                Text("A, B, C").tag(BadgeStyle.letters)
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
            .help("Number the badges, or letter them")
            Text("Next")
            TextField("Next", text: Binding(
                get: { StepBadge.label(for: editor.nextBadge, style: editor.badgeStyle) },
                set: { if let value = StepBadge.value(of: $0, style: editor.badgeStyle) { editor.nextBadge = value } }))
                .textFieldStyle(.roundedBorder)
                .frame(width: 52)
                .labelsHidden()
                .help("What the next badge shows")
            hint("Drag to point an arrow · Right-click swaps the colors")
        }
    }

    private func hint(_ text: String) -> some View {
        Text(text).foregroundStyle(Theme.secondaryInk).lineLimit(1)
    }

    @ViewBuilder
    private var selectionOptions: some View {
        Picker("Resize", selection: $editor.smoothResize) {
            Text("Smooth").tag(true)
            Text("Sharp pixels").tag(false)
        }
        .fixedSize()
        .help("How resized selections are scaled. Drag a handle to stretch; hold Shift to keep proportions.")
    }
}

/// The dialog for an effect, with a live preview on the canvas.
private struct EffectBar: View {
    @Bindable var editor: Editor
    let kind: EffectKind
    @State private var curvesChannel = Curves.Channel.rgb

    /// Esc, or ⌘., the Mac's other Cancel key.
    private static func isEscape(_ event: NSEvent) -> Bool {
        event.type == .keyDown && (event.keyCode == 53 || (event.modifierFlags.contains(.command) && event.charactersIgnoringModifiers == "."))
    }

    var body: some View {
        HStack(alignment: kind == .curves ? .top : .center, spacing: 14) {
            Text(kind.title).font(.headline).fixedSize()
            if kind == .levels {
                HistogramView(histogram: editor.effectHistogram, black: editor.effectValues[safe: 0] ?? 0, white: editor.effectValues[safe: 2] ?? 255)
                    .frame(width: 160, height: 34)
                    .help("How many pixels have each brightness, darkest on the left")
            }
            if kind == .curves {
                CurvesEditor(curves: editor.effectCurves, channel: $curvesChannel) { curves in
                    editor.effectCurves = curves
                    editor.previewEffect()
                }
                .frame(width: 180)
                Button("Reset") {
                    editor.effectCurves = .identity
                    editor.previewEffect()
                }
                .help("Back to a straight line")
            }
            if kind == .luminanceRange {
                LuminanceRangeControls(editor: editor)
            }
            ForEach(Array(kind.parameters.enumerated()).filter { kind != .luminanceRange || $0.offset > 1 }, id: \.offset) { index, parameter in
                HStack(spacing: 6) {
                    // Labels stay on one line when the bar is short of room; the sliders give way instead.
                    Text(parameter.label).fixedSize()
                    if let options = parameter.options {
                        Picker(parameter.label, selection: value(at: index, step: 1)) {
                            ForEach(Array(options.enumerated()), id: \.offset) { option, title in
                                Text(title).tag(Double(option))
                            }
                        }
                        .pickerStyle(.segmented)
                        .labelsHidden()
                        .fixedSize()
                    } else {
                        Slider(value: value(at: index, step: parameter.step), in: parameter.range)
                            .accessibilityLabel(parameter.label)
                            .accessibilityValue(EffectBar.formatted(editor.effectValues[safe: index] ?? 0, parameter))
                            .frame(minWidth: 90, maxWidth: 180)
                        Text(EffectBar.formatted(editor.effectValues[safe: index] ?? 0, parameter))
                            .monospacedDigit()
                            .frame(width: 44, alignment: .trailing)
                    }
                }
            }
            if kind == .adjustPhoto {
                Text("Use the sliders and filters in the panel at the right.")
                    .foregroundStyle(.secondary)
            }
            if kind == .crop {
                CropOptions(editor: editor)
            }
            if kind == .colorRange || kind == .luminanceRange {
                Toggle(isOn: Binding(get: { editor.rangeSamplesAllLayers }, set: { editor.rangeSamplesAllLayers = $0 })) {
                    Text("Sample All Layers").fixedSize()
                }
                    .disabled(!editor.canvas.activeLayer.isPixelLayer)
                    .help("Read every visible layer together, as the Magic Wand's Sample All Layers does")
                    .fixedSize()
            }
            if kind == .graduatedSelection {
                Text(editor.graduatedLine == nil ? "Drag from where it's fully selected to where it fades out."
                     : "Drag an end to move it, or drag again elsewhere. Shift keeps the line straight or at 45°.")
                    .foregroundStyle(.secondary)
                    .fixedSize()
            }
            if kind == .colorRange {
                Text(editor.rangeColors.isEmpty ? "Click a color in the picture." : "Shift-click to add more colors.")
                    .foregroundStyle(.secondary)
                    .fixedSize()
            }
            if kind == .pickSubject {
                Text(editor.pickSubjectCount > 1 ? "Click the subject you want, even a small one. Shift-click to pick several, then press Return. Return alone takes all of them."
                     : editor.pickSubjectCount == 1 ? "Click the subject you want, even a small one. Shift-click to pick several, then press Return. Return alone takes the one outlined."
                     : "Colorbee Paint didn't find a subject by itself. Click the one you want, and it looks closer. Shift-click to pick several.")
                    .foregroundStyle(.secondary)
            }
            if kind == .perspective {
                Text(editor.isFindingCorners ? "Finding corners…" : "Drag the four corners onto the corners of what should be a rectangle.")
                    .foregroundStyle(.secondary)
                Button("Reset") { editor.resetPerspectiveCorners() }
                    .disabled(editor.isFindingCorners || editor.perspectiveCorners == editor.perspectiveStartCorners)
                    .help("Put the corners back where they started")
            }
            if kind == .straighten {
                Text("Or drag along something that should be level.")
                    .foregroundStyle(.secondary)
                    .fixedSize()
            }
            if kind == .levels {
                Button("Auto") { editor.autoLevels() }
                    .help("Set the black and white points to the darkest and lightest pixels")
            }
            Spacer(minLength: 0)
            if kind != .pickSubject && !kind.choosesSelection {
                Text(kind.appliesToWholeImage ? "Applies to every layer"
                     : editor.effectCoversAllLayers ? (editor.hasSelection ? "Redacts every layer in the selection" : "Redacts every layer")
                     : editor.hasSelection ? "Applies to the selection" : "Applies to the whole layer")
                    .foregroundStyle(.secondary)
                    .fixedSize()
            }
            // Esc (or ⌘.) arrives here as a key press, and Adjust Photo asks before it discards changes. A click, or Space
            // on the focused button, just cancels (review AK, finding 5).
            Button("Cancel", role: .cancel) {
                if NSApp.currentEvent.map(Self.isEscape) == true { editor.escapeEffect() } else { editor.cancelEffect() }
            }
                .keyboardShortcut(.cancelAction)
            Button("Apply") { editor.applyEffect() }
                .keyboardShortcut(.defaultAction)
                .disabled(kind == .pickSubject && !editor.pickHasSubjects || kind == .colorRange && editor.rangeColors.isEmpty
                          || kind == .graduatedSelection && editor.graduatedLine == nil)
        }
        .controlSize(.small)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .onChange(of: editor.effectValues) { editor.previewEffect() }
    }

    static func formatted(_ value: Double, _ parameter: EffectKind.Parameter) -> String {
        let text = parameter.step < 0.1 ? String(format: "%.2f", value) : parameter.step < 1 ? String(format: "%.1f", value) : "\(Int(value.rounded()))"
        let signed = parameter.range.lowerBound < 0 && value > 0 && parameter.step >= 1 ? "+" + text : text
        return signed + parameter.unit
    }

    private func value(at index: Int, step: Double) -> Binding<Double> {
        Binding(
            get: { editor.effectValues[safe: index] ?? 0 },
            set: { if editor.effectValues.indices.contains(index) { editor.effectValues[index] = ($0 / step).rounded() * step } }
        )
    }
}

extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

private struct TextOptions: View {
    @Binding var style: TextStyle
    @FocusState private var typingSize: Bool
    private static let families = NSFontManager.shared.availableFontFamilies

    var body: some View {
        Picker("Font", selection: $style.fontFamily) {
            ForEach(Self.families, id: \.self) { Text($0).tag($0) }
        }
        .labelsHidden()
        .frame(width: 160)
        HStack(spacing: 2) {
            TextField("Size", value: $style.fontSize, format: .number)
                .focused($typingSize)
                .frame(width: 40)
                .multilineTextAlignment(.trailing)
                .scrubs($style.fontSize, in: 6...500, focus: $typingSize)
            Stepper("Size", value: $style.fontSize, in: 6...500)
                .labelsHidden()
            Text("pt")
        }
        HStack(spacing: 2) {
            Toggle("Bold", systemImage: "bold", isOn: $style.bold)
            Toggle("Italic", systemImage: "italic", isOn: $style.italic)
            Toggle("Underline", systemImage: "underline", isOn: $style.underline)
            Toggle("Strikethrough", systemImage: "strikethrough", isOn: $style.strikethrough)
        }
        .toggleStyle(.button)
        .labelStyle(.iconOnly)
        Picker("Alignment", selection: $style.alignment) {
            Label("Left", systemImage: "text.alignleft").tag(ColorbeeCore.TextAlignment.left)
            Label("Center", systemImage: "text.aligncenter").tag(ColorbeeCore.TextAlignment.center)
            Label("Right", systemImage: "text.alignright").tag(ColorbeeCore.TextAlignment.right)
        }
        .pickerStyle(.segmented)
        .labelStyle(.iconOnly)
        .labelsHidden()
        .fixedSize()
        Picker("Background", selection: $style.opaqueBackground) {
            Text("Transparent").tag(false)
            Text("Opaque").tag(true)
        }
        .fixedSize()
        .help("Opaque puts Color 2 behind the text")
        // FR-6.4: left bends the lines down like a frown, right up like a smile.
        HStack(spacing: 4) {
            Text("Curve")
            Slider(value: $style.curve, in: -100...100, step: 1)
                .frame(width: 100)
            Text("\(Int(style.curve.rounded()))")
                .monospacedDigit()
                .frame(width: 32, alignment: .trailing)
        }
        .help("Bend the text into an arc: left for a frown, right for a smile, the middle for straight")
    }
}

/// The Before/After controls (FR-11.3).
private struct CompareBar: View {
    @Bindable var editor: Editor

    var body: some View {
        HStack(spacing: 14) {
            Label("Compare", systemImage: "square.split.2x1")
                .font(.headline)
            Text("Edited against")
                .foregroundStyle(.secondary)
            Picker("Baseline", selection: baseline) {
                Text("As Opened").tag(Comparison.Baseline.asOpened)
                Text("Last Saved").tag(Comparison.Baseline.lastSaved)
                    .selectionDisabled(!editor.hasLastSaved)
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
            .help(!editor.hasLastSaved ? ShortcutStore.shared.hint("Last Saved is available after you save", command: "saveDocument:") : "")
            Spacer()
            Picker("Layout", selection: layout) {
                Label("Side by side", systemImage: "rectangle.split.2x1").tag(Comparison.Layout.sideBySide)
                Label("Split", systemImage: "square.split.2x1").tag(Comparison.Layout.split)
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
            Button("Done") { editor.comparison = nil }
                .keyboardShortcut(.cancelAction)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
    }

    private var baseline: Binding<Comparison.Baseline> {
        Binding(get: { editor.comparison?.baseline ?? .asOpened }, set: { editor.comparison?.baseline = $0 })
    }

    private var layout: Binding<Comparison.Layout> {
        Binding(get: { editor.comparison?.layout ?? .split }, set: { editor.comparison?.layout = $0 })
    }
}

/// Edit ▸ Feather… and Modify Selection ▸ Expand…, Contract… and Smooth… (FR-3.4, FR-9.7 item 3): by how many pixels,
/// previewed with a tint over what isn't selected.
private struct SelectionChangeSheet: View {
    @Bindable var editor: Editor
    /// The number box's text. It sets the radius on every keystroke, since Return is OK's shortcut and would otherwise
    /// apply before the box hands on its value (review P, finding 13).
    @State private var typed = ""

    var body: some View {
        let change = editor.selectionChange ?? .feather
        let radius = editor.selectionChangeRadius
        VStack(alignment: .leading, spacing: 14) {
            Text(change.title).font(.headline)
            HStack(spacing: 10) {
                Slider(value: Binding(get: { radius }, set: { editor.setSelectionChangeRadius($0) }), in: 1...100)
                    .frame(width: 220)
                    .accessibilityLabel("Radius")
                TextField("Radius", text: $typed)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 50)
                    .labelsHidden()
                    .onAppear { typed = "\(Int(radius))" }
                    .onChange(of: typed) {
                        if let value = Int(typed), value >= 1, value != Int(radius) { editor.setSelectionChangeRadius(Double(min(value, 100))) }
                    }
                    .onChange(of: radius) {
                        if Int(typed) != Int(radius) { typed = "\(Int(radius))" }
                    }
                Text("px")
            }
            Text(Self.explanation(change))
                .font(.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            if editor.selectionChangeLeavesNothing && !editor.isWorkingOnSelectionChange {
                Label("Nothing would be left selected.", systemImage: "exclamationmark.triangle")
                    .font(.callout)
                    .foregroundStyle(.orange)
            }
            HStack {
                if editor.isWorkingOnSelectionChange {
                    ProgressView().controlSize(.small)
                    Text("Working…").font(.callout).foregroundStyle(.secondary)
                }
                Spacer()
                Button("Cancel", role: .cancel) { editor.cancelSelectionChange() }
                    .keyboardShortcut(.cancelAction)
                Button("OK") { editor.applySelectionChange() }
                    .keyboardShortcut(.defaultAction)
                    .disabled(editor.selectionChangeLeavesNothing && !editor.isWorkingOnSelectionChange)
            }
        }
        .padding(20)
        .frame(width: 360)
    }

    private static func explanation(_ change: SelectionModification) -> String {
        switch change {
        case .feather: "The red tint shows what isn't selected; across the soft edge it fades."
        case .expand: "The selection grows outward on every side. The red tint shows what isn't selected."
        case .contract: "The selection shrinks inward from every edge. The red tint shows what isn't selected."
        case .smooth: "Ragged edges round off, small gaps fill in and stray specks go. The red tint shows what isn't selected."
        }
    }
}

/// Luminance Range's bounds as one two-handle slider, with buttons for the usual three ranges (FR-9.7 item 3).
private struct LuminanceRangeControls: View {
    @Bindable var editor: Editor

    var body: some View {
        let lower = editor.effectValues[safe: 0] ?? 0, upper = editor.effectValues[safe: 1] ?? 100
        HStack(spacing: 6) {
            RangeSlider(lower: Binding(get: { lower }, set: { editor.effectValues[0] = $0.rounded() }),
                        upper: Binding(get: { upper }, set: { editor.effectValues[1] = $0.rounded() }),
                        bounds: 0...100)
            Text("\(Int(lower))–\(Int(upper))")
                .monospacedDigit()
                .fixedSize()
                .frame(width: 52, alignment: .leading)
            // Shows the preset in use; none is chosen once the handles are dragged off every preset.
            Picker("Preset", selection: Binding(get: { editor.luminancePresetIndex }, set: { index in
                if let index { editor.setLuminanceRange(Editor.luminancePresets[index].range) }
            })) {
                ForEach(Array(Editor.luminancePresets.enumerated()), id: \.offset) { index, preset in
                    Text(preset.title).tag(Int?.some(index))
                }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
        }
    }
}
