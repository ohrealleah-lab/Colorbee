import AppKit
import ColorbeeCore
import Darwin
import Foundation
@testable import Colorbee

/// Counts each time the document is told it was edited (monkey gaps, R9).
@MainActor
final class MarkCounter {
    private(set) var count = 0

    func watch(_ editor: Editor) {
        editor.onDocumentChange = { [weak self] _ in self?.count += 1 }
    }
}

/// Every editor an episode made, held weakly: once episodes are over, their editors must go away, or a long session
/// would keep every picture it ever had (monkey hardening, S6). Now and then one is still held for a while by the test
/// run itself (its own suspended work, AppKit's), which a real leak can't be told from in one episode; a real leak keeps
/// every episode's, so it's the pile that's reported.
@MainActor
enum MonkeyLeaks {
    private final class Weak {
        weak var editor: Editor?
        weak var page: Page?
        init(editor: Editor?, page: Page?) {
            self.editor = editor
            self.page = page
        }
        var isGone: Bool { editor == nil && page == nil }
    }

    private static var made: [Weak] = []

    static func note(_ editor: Editor) {
        made.append(Weak(editor: editor, page: nil))
        for page in editor.pages.pages { made.append(Weak(editor: nil, page: page)) }
    }

    /// Episodes checked, and how many left an editor held after them, for the report.
    private(set) static var checked = 0
    private(set) static var strays = 0

    /// After an episode, and a moment for background work to let go. About one episode in ten leaves its editor held
    /// by the test run's own suspended work (traced 2026-11-21: a closed window's canvas frees its editor); a real leak
    /// holds every episode's, so it's reported once most episodes leave one (`limit` episodes checked at least).
    static func check(limit: Int = 20) async -> MonkeyFailure? {
        for _ in 0..<80 where made.contains(where: { !$0.isGone }) {
            try? await Task.sleep(for: .milliseconds(25))
        }
        checked += 1
        if made.contains(where: { $0.editor != nil }) { strays += 1 }
        made = []
        guard checked >= limit, strays * 2 > checked else { return nil }
        defer { (checked, strays) = (0, 0) }
        return MonkeyFailure(rule: "Episodes' pictures stay in memory after they end",
                             detail: "\(strays) of the last \(checked) episodes left their editor held. A long session would keep every picture it had.")
    }

    static func forget() { made = [] }

    static func resetCounts() { (checked, strays) = (0, 0) }
}

/// What the monkey must never touch (monkey hardening, S3 and S4): Colorbee's preferences, the settings folders, the network.
/// Taken before the run and compared after each episode. A change is reported once and then watched from: another copy
/// of Colorbee may make it, and the other checks must keep running (monkey, 2026-12-02).
@MainActor
struct MonkeyHygiene {
    private var defaults: [String: String]
    private var folders: [String: [String]]
    private let sockets: Int
    /// Colorbee's own open files once the first episodes have run: the most seen in them, and which they were.
    private var files: Int
    private var filesAtStart: Set<String> = []
    private var episodes = 0

    static let watchedFolders = [SettingsFolder.everyday, SettingsFolder.testBuilds]

    static func take() -> MonkeyHygiene {
        MonkeyHygiene(defaults: preferences(), folders: Dictionary(uniqueKeysWithValues: watchedFolders.map { ($0.path, listing(of: $0)) }),
                      sockets: openDescriptors().sockets, files: openDescriptors().files.count)
    }

    /// Colorbee's saved preferences, each as text, so a change shows which one.
    private static func preferences() -> [String: String] {
        guard let id = Bundle.main.bundleIdentifier, let domain = UserDefaults.standard.persistentDomain(forName: id) else { return [:] }
        return domain.mapValues { "\($0)" }
    }

    /// Every file under `folder`, with its size and when it changed.
    private static func listing(of folder: URL) -> [String] {
        guard let walker = FileManager.default.enumerator(at: folder, includingPropertiesForKeys: [.fileSizeKey, .contentModificationDateKey]) else { return [] }
        var lines: [String] = []
        for case let url as URL in walker {
            let values = try? url.resourceValues(forKeys: [.fileSizeKey, .contentModificationDateKey])
            lines.append("\(url.path.dropFirst(folder.path.count)) \(values?.fileSize ?? -1) \(values?.contentModificationDate?.timeIntervalSince1970 ?? 0)")
        }
        return lines.sorted()
    }

    /// This process's open internet sockets, and its open files (history's scratch files among them). Files of the
    /// system's own (fonts, Vision's models, dictionaries), opened once on first use and kept, aren't counted
    /// (monkey, 2026-11-22 finding 7).
    static func openDescriptors() -> (sockets: Int, files: [String]) {
        let pid = getpid()
        let size = proc_pidinfo(pid, PROC_PIDLISTFDS, 0, nil, 0)
        guard size > 0 else { return (0, []) }
        let count = Int(size) / MemoryLayout<proc_fdinfo>.stride
        var descriptors = [proc_fdinfo](repeating: proc_fdinfo(), count: count + 16)
        let used = descriptors.withUnsafeMutableBytes { proc_pidinfo(pid, PROC_PIDLISTFDS, 0, $0.baseAddress, Int32($0.count)) }
        guard used > 0 else { return (0, []) }
        var sockets = 0, files: [String] = []
        for descriptor in descriptors.prefix(Int(used) / MemoryLayout<proc_fdinfo>.stride) {
            switch Int32(descriptor.proc_fdtype) {
            case PROX_FDTYPE_VNODE:
                var info = vnode_fdinfowithpath()
                let read = proc_pidfdinfo(pid, descriptor.proc_fd, PROC_PIDFDVNODEPATHINFO, &info, Int32(MemoryLayout<vnode_fdinfowithpath>.size))
                let path = read > 0 ? withUnsafeBytes(of: info.pvip.vip_path) { String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self) } : ""
                if !["/System/", "/Library/", "/usr/", "/Applications/"].contains(where: path.hasPrefix) { files.append(path) }
            case PROX_FDTYPE_SOCKET:
                var info = socket_fdinfo()
                let read = proc_pidfdinfo(pid, descriptor.proc_fd, PROC_PIDFDSOCKETINFO, &info, Int32(MemoryLayout<socket_fdinfo>.size))
                if read > 0, [AF_INET, AF_INET6].contains(info.psi.soi_family) { sockets += 1 }
            default:
                break
            }
        }
        return (sockets, files)
    }

    /// After an episode: nothing above changed, and no files were left open. Another copy of Colorbee running (Leah's
    /// everyday one) shares the preferences and folders, so a change it made is said to be possible.
    mutating func check() -> [MonkeyFailure] {
        var failures: [MonkeyFailure] = []
        episodes += 1
        let others = NSRunningApplication.runningApplications(withBundleIdentifier: Bundle.main.bundleIdentifier ?? "").count > 1
        let maybe = others ? " Another copy of Colorbee was running and may have made this change." : ""
        let now = Self.preferences()
        if now != defaults {
            let changed = Set(now.keys).union(defaults.keys).filter { now[$0] != defaults[$0] }.sorted()
            failures.append(MonkeyFailure(rule: "The monkey changed Colorbee's preferences",
                                          detail: "Changed: \(changed.joined(separator: ", ")). Tests must never save a preference.\(maybe)"))
            defaults = now
        }
        for folder in Self.watchedFolders {
            let was = folders[folder.path] ?? [], listing = Self.listing(of: folder)
            guard listing != was else { continue }
            let changed = Set(listing).symmetricDifference(was).map { $0.split(separator: " ").first.map(String.init) ?? $0 }
            failures.append(MonkeyFailure(rule: "The monkey wrote to a settings folder",
                                          detail: "In \(folder.lastPathComponent): \(Set(changed).sorted().joined(separator: ", ")).\(maybe)"))
            folders[folder.path] = listing
        }
        let open = Self.openDescriptors()
        if open.sockets > sockets {
            failures.append(MonkeyFailure(rule: "Colorbee opened a network connection", detail: "\(open.sockets - sockets) internet socket\(open.sockets - sockets == 1 ? "" : "s") open. Colorbee does no networking at all."))
        }
        if episodes <= 5 {
            if open.files.count >= files { (files, filesAtStart) = (open.files.count, Set(open.files)) }
            return failures
        }
        // About one picture in ten is held a while by the test run itself (MonkeyLeaks), its history's scratch file open
        // with it: a few an hour. Scratch files left open by every episode would pass this within a hundred or so.
        if open.files.count > files + 40 + episodes / 20 {
            failures.append(MonkeyFailure(rule: "Files stayed open after an episode",
                                          detail: "\(open.files.count) files open, \(files) at the start. \(Self.describe(open.files.filter { !filesAtStart.contains($0) }))"))
        }
        return failures
    }

    /// Files opened since the start, by folder, with a few names from each, so a report says what they were.
    private static func describe(_ paths: [String]) -> String {
        let byFolder = Dictionary(grouping: paths) { path in path.isEmpty ? "(no path)" : (path as NSString).deletingLastPathComponent }
        let parts = byFolder.sorted { $0.value.count > $1.value.count }.prefix(6).map { folder, paths in
            let names = paths.map { ($0 as NSString).lastPathComponent }.sorted().prefix(3).joined(separator: ", ")
            return "\(paths.count) in \(folder) (\(names)\(paths.count > 3 ? ", …" : ""))"
        }
        return "Opened since: " + (parts.isEmpty ? "none of them new." : parts.joined(separator: "; ") + ".")
    }
}
