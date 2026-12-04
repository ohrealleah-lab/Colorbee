import AppKit
import ColorbeeCore

/// `make sandbox-check` (stage 37a): Colorbee runs sandboxed, as Leah's copies and the App Store copy do, and checks
/// what the sandbox could break that the unsandboxed tests can't see. `-ColorbeeSandboxCheck YES`, with one picture
/// opened through Launch Services, as Finder would. Prints PASS or FAIL for each check, then quits.
@MainActor
enum SandboxCheck {
    static var isEnabled: Bool { UserDefaults.standard.bool(forKey: "ColorbeeSandboxCheck") }

    static func startIfRequested() {
        guard isEnabled else { return }
        Task {
            var failed = 0
            func check(_ name: String, _ body: @MainActor () async throws -> String?) async {
                do {
                    if let problem = try await body() {
                        failed += 1
                        print("FAIL \(name): \(problem)")
                    } else {
                        print("PASS \(name)")
                    }
                } catch {
                    failed += 1
                    print("FAIL \(name): \(error.localizedDescription)")
                }
            }
            print("Sandboxed: \(ProcessInfo.processInfo.environment["APP_SANDBOX_CONTAINER_ID"] != nil)")
            await check("Settings folder", settingsFolder)
            await check("Scratch files", scratchFiles)
            await check("History on disk", historyOnDisk)
            await check("Help book", { Bundle.main.url(forResource: "Colorbee", withExtension: "help") == nil ? "not in the app" : nil })
            guard let document = await openedPicture() else {
                print("FAIL Opened picture: none opened within 20 seconds")
                exit(1)
            }
            await check("Reading text", { try await readingText(document) })
            await check("Back to its file", { try await backToItsFile(document) })
            await check("Bookmark", { bookmark(document) })
            print(failed == 0 ? "All passed." : "\(failed) failed.")
            fflush(stdout)
            exit(failed == 0 ? 0 : 1)
        }
    }

    private static func settingsFolder() throws -> String? {
        let folder = SettingsFolder.everyday
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let probe = folder.appending(path: "Sandbox Check \(UUID().uuidString).txt")
        try Data("ok".utf8).write(to: probe)
        defer { try? FileManager.default.removeItem(at: probe) }
        return try Data(contentsOf: probe) == Data("ok".utf8) ? nil : "read back something else"
    }

    private static func scratchFiles() throws -> String? {
        let probe = FileManager.default.temporaryDirectory.appending(path: "Colorbee Sandbox Check \(UUID().uuidString).bin")
        try Data([1, 2, 3]).write(to: probe)
        defer { try? FileManager.default.removeItem(at: probe) }
        return try Data(contentsOf: probe) == Data([1, 2, 3]) ? nil : "read back something else"
    }

    /// Steps too big for a small budget go to the scratch file and still undo exactly.
    private static func historyOnDisk() -> String? {
        let canvas = Canvas(size: IntSize(width: 200, height: 200), colorSpace: Canvas.defaultColorSpace, background: .white)
        let history = History(byteBudget: 50 * 50 * 4)
        canvas.activeLayer.buffer.fill(Pixel(r: 255, g: 0, b: 0), in: IntRect(x: 0, y: 0, width: 10, height: 10))
        let original = canvas.activeLayer.buffer.contentHash()
        for size in [180, 160, 140, 120] {
            ImageActions.crop(to: IntRect(x: 0, y: 0, width: size, height: size), canvas: canvas, history: history,
                              context: SelectionContext(color2: .white))
        }
        guard history.spilledEntryCount > 0 else { return "nothing went to disk" }
        while history.canUndo { history.undo(on: canvas) }
        return canvas.activeLayer.buffer.contentHash() == original ? nil : "undo didn't bring the picture back"
    }

    private static func openedPicture() async -> ImageDocument? {
        for _ in 0..<200 {
            if let document = NSDocumentController.shared.documents.first as? ImageDocument, document.editor != nil { return document }
            try? await Task.sleep(for: .milliseconds(100))
        }
        return nil
    }

    /// Apple's text recognition, which Auto-Redact uses, works in the sandbox.
    private static func readingText(_ document: ImageDocument) async throws -> String? {
        guard let editor = document.editor else { return "no editor" }
        let image = try ImageCodec.makeCGImage(editor.canvas.activeLayer.buffer, colorSpace: editor.canvas.colorSpace)
        return try await TextScan.read(image).text.isEmpty ? "found no text" : nil
    }

    /// A picture that became a project goes back to its file and saves into it (stage 34c), outside the sandbox's
    /// own folder.
    private static func backToItsFile(_ document: ImageDocument) async throws -> String? {
        guard let editor = document.editor, let original = document.fileURL, let type = document.fileType else { return "no file" }
        editor.addLayer()
        guard await waitFor({ document.fileURL == nil }) else { return "a second layer didn't make it a project" }
        editor.deleteLayer()
        guard await waitFor({ document.fileURL == original }) else { return "one layer again didn't go back to the file" }
        let before = try original.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate
        try await Task.sleep(for: .seconds(1.1))
        try await document.save(to: original, ofType: type, for: .saveOperation)
        let after = try original.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate
        return after != nil && after != before ? nil : "the file wasn't written"
    }

    /// What lets a project find its file again after a relaunch.
    private static func bookmark(_ document: ImageDocument) -> String? {
        guard let url = document.fileURL else { return "no file" }
        guard let data = try? url.bookmarkData(options: .withSecurityScope, includingResourceValuesForKeys: nil, relativeTo: nil) else {
            return "couldn't make one"
        }
        var stale = false
        guard let reached = try? URL(resolvingBookmarkData: data, options: .withSecurityScope, relativeTo: nil, bookmarkDataIsStale: &stale) else {
            return "couldn't follow it"
        }
        defer { reached.stopAccessingSecurityScopedResource() }
        return reached.startAccessingSecurityScopedResource() ? nil : "it gave no access"
    }

    private static func waitFor(_ condition: () -> Bool) async -> Bool {
        for _ in 0..<50 {
            if condition() { return true }
            try? await Task.sleep(for: .milliseconds(100))
        }
        return false
    }
}
