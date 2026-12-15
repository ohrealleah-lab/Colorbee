import AppKit
import ColorbeeCore
import Observation
import SwiftUI

/// The Export As presets, editable in Settings and kept between launches (FR-11.2).
@MainActor
@Observable
final class ExportPresetStore {
    static let shared = ExportPresetStore()
    private static let key = "ExportPresets"

    struct Stored: Codable, Identifiable, Equatable {
        var id = UUID()
        var name: String
        /// Scale to this width, or (when `square`) fit inside a square of this side.
        var pixels: Int
        var square: Bool
        var color = ExportColor.keep

        var preset: ExportPreset { ExportPreset(name: name, size: square ? .fitSquare(pixels) : .width(pixels), color: color) }

        init(name: String, pixels: Int, square: Bool) {
            self.name = name
            self.pixels = pixels
            self.square = square
        }

        init(_ preset: ExportPreset) {
            switch preset.size {
            case .width(let width): self.init(name: preset.name, pixels: width, square: false)
            case .fitSquare(let side): self.init(name: preset.name, pixels: side, square: true)
            }
            color = preset.color
        }

        private enum CodingKeys: String, CodingKey {
            case id, name, pixels, square, color
        }

        /// Presets saved before stage 19 have no color, and keep the document's.
        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            id = try container.decode(UUID.self, forKey: .id)
            name = try container.decode(String.self, forKey: .name)
            pixels = try container.decode(Int.self, forKey: .pixels)
            square = try container.decode(Bool.self, forKey: .square)
            color = (try? container.decodeIfPresent(ExportColor.self, forKey: .color)) ?? .keep
        }
    }

    var items: [Stored] {
        didSet { persist() }
    }

    var presets: [ExportPreset] { items.filter { $0.pixels > 0 && !$0.name.isEmpty }.map(\.preset) }

    /// How presets scale (FR-11.2): nil picks by size (sharp pixels for small pixel art, smooth otherwise).
    var scaling: Resampling? {
        didSet { StoredSettings.set(scaling.map { $0 == .smooth ? "smooth" : "sharp" }, forKey: Self.scalingKey) }
    }
    private static let scalingKey = "ExportPresetScaling"

    private init() {
        items = StoredSettings.list(of: Stored.self, from: StoredSettings.data(forKey: Self.key)) ?? ExportPreset.defaults.map(Stored.init)
        scaling = switch UserDefaults.standard.string(forKey: Self.scalingKey) {
        case "smooth": .smooth
        case "sharp": .nearestNeighbor
        default: nil
        }
    }

    func resetToDefaults() {
        items = ExportPreset.defaults.map(Stored.init)
    }

    private func persist() {
        StoredSettings.save(items, forKey: Self.key)
    }
}

/// Colorbee ▸ Settings… (⌘,).
@MainActor
final class SettingsWindowController: NSWindowController {
    static let shared = SettingsWindowController()

    private init() {
        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 640, height: 560), styleMask: [.titled, .closable], backing: .buffered, defer: false)
        window.title = "Colorbee Paint Settings"
        window.contentView = NSHostingView(rootView: SettingsView())
        window.center()
        super.init(window: window)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }
}

private struct SettingsView: View {
    /// Settings reopens on the tab you last used.
    @AppStorage("SettingsTab") private var tab = "general"

    var body: some View {
        TabView(selection: Binding(
            // The PDFs tab became part of General (Leah, 2026-10-04).
            get: { tab == "pdfs" ? "general" : tab },
            set: { tab = $0 }
        )) {
            GeneralSettings()
                .tabItem { Label("General", systemImage: "circle.lefthalf.filled") }
                .tag("general")
            ShortcutSettings(store: ShortcutStore.shared)
                .tabItem { Label("Shortcuts", systemImage: "keyboard") }
                .tag("shortcuts")
            ExportPresetSettings(store: ExportPresetStore.shared)
                .tabItem { Label("Export Presets", systemImage: "square.and.arrow.up") }
                .tag("exports")
        }
        .padding(20)
        .frame(width: 640, height: 560)
    }
}

/// Appearance, the resolution PDFs open at (FR-11.6), and the file types Colorbee opens from Finder (FR-14.3).
private struct GeneralSettings: View {
    @AppStorage(AppearanceSetting.key) private var appearance = AppearanceSetting.system
    /// Read when a PDF opens, so it changes the next one.
    @AppStorage(ImageDocument.pdfResolutionKey) private var resolution = 200.0
    @Bindable private var defaultApps = DefaultApps.shared

    var body: some View {
        Form {
            Section {
                Picker("Appearance", selection: $appearance) {
                    ForEach(AppearanceSetting.allCases, id: \.self) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                .fixedSize()
                Text("System follows your Mac's Light or Dark setting. The image itself is never tinted.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
            Section {
                // One row for each of `ImageDocument.pdfResolutions`.
                Picker("Open PDFs at", selection: $resolution) {
                    Text("150 DPI · smaller, faster").tag(150.0)
                    Text("200 DPI · recommended").tag(200.0)
                    Text("300 DPI · sharpest, uses more memory").tag(300.0)
                }
                .pickerStyle(.radioGroup)
                Text("Each PDF page becomes an image at this resolution. A letter page is 1700 × 2200 pixels at 200 DPI. "
                     + "It applies to PDFs opened from now on; open ones keep their resolution, and Export as PDF keeps each page's.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Section("Make Colorbee Paint the default for") {
                LazyVGrid(columns: [GridItem(.flexible(), alignment: .leading), GridItem(.flexible(), alignment: .leading)], alignment: .leading) {
                    ForEach(DefaultAppKind.allCases) { kind in
                        Toggle(kind.title, isOn: Binding(
                            get: { defaultApps.checked.contains(kind) },
                            set: { on in change { try await defaultApps.set(kind, on: on) } }
                        ))
                        .toggleStyle(.checkbox)
                    }
                }
                .disabled(defaultApps.isChanging)
                HStack {
                    Text("Double-clicking these in Finder opens them in Colorbee Paint. Unchecking one gives it back to the app "
                         + "it used before, or to Preview.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Spacer()
                    Button("Check All") { change { try await defaultApps.checkAll() } }
                        .disabled(defaultApps.isChanging || defaultApps.checked.count == DefaultAppKind.allCases.count)
                }
            }
        }
        .formStyle(.grouped)
        .onChange(of: appearance) { AppearanceSetting.apply() }
        .onAppear { defaultApps.refresh() }
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in defaultApps.refresh() }
    }

    private func change(_ work: @escaping @MainActor () async throws -> Void) {
        Task {
            do {
                try await work()
            } catch {
                NSApp.presentError(error)
                defaultApps.refresh()
            }
        }
    }
}

private struct ExportPresetSettings: View {
    @Bindable var store: ExportPresetStore

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("File ▸ Export As saves a PNG at each preset's size and in its colors. Images are never enlarged.")
                .font(.callout)
                .foregroundStyle(.secondary)
            Picker("Scaling", selection: $store.scaling) {
                Text("Automatic").tag(Resampling?.none)
                Text("Sharp pixels").tag(Resampling?.some(.nearestNeighbor))
                Text("Smooth").tag(Resampling?.some(.smooth))
            }
            .fixedSize()
            .help("Automatic keeps small pixel art sharp and scales everything else smoothly")
            List {
                ForEach($store.items) { $item in
                    HStack {
                        TextField("Name", text: $item.name)
                            .frame(width: 140)
                        Picker("Size", selection: $item.square) {
                            Text("Width").tag(false)
                            Text("Fits square").tag(true)
                        }
                        .labelsHidden()
                        .fixedSize()
                        TextField("Pixels", value: $item.pixels, format: .number)
                            .frame(width: 70)
                            .multilineTextAlignment(.trailing)
                        Text("px")
                        Picker("Color", selection: $item.color) {
                            ForEach(ExportColor.allCases, id: \.self) { Text($0 == .keep ? "Keep" : $0.title).tag($0) }
                        }
                        .labelsHidden()
                        .fixedSize()
                        .help("The colors the PNG is written in: the document's own, or converted to sRGB or Display P3")
                        Spacer()
                        Button("Remove", systemImage: "minus.circle") { store.items.removeAll { $0.id == item.id } }
                            .labelStyle(.iconOnly)
                            .buttonStyle(.borderless)
                    }
                }
            }
            HStack {
                Button("Add Preset") { store.items.append(.init(name: "New Preset", pixels: 1080, square: false)) }
                Spacer()
                Button("Reset to Defaults") { store.resetToDefaults() }
                HelpButton(anchor: .exportPresets)
            }
        }
    }
}

/// The Services / Quick Actions item "Open in Colorbee Paint" in Finder's right-click menu (FR-14.3).
@MainActor
final class ServicesProvider: NSObject {
    @objc func openInColorbee(_ pasteboard: NSPasteboard, userData: String?, error: AutoreleasingUnsafeMutablePointer<NSString>) {
        let urls = pasteboard.readObjects(forClasses: [NSURL.self], options: [.urlReadingFileURLsOnly: true]) as? [URL] ?? []
        NSApp.activate()
        for url in urls {
            NSDocumentController.shared.openDocument(withContentsOf: url, display: true) { _, _, error in
                // A file that can't be opened says why, rather than nothing happening (review J, finding 27).
                if let error { NSApp.presentError(error) }
            }
        }
    }
}
