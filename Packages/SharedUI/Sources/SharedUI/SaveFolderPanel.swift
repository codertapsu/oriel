import AppKit
import Foundation

/// Asks where Oriel saves a kind of file, with the standard open panel. The App Store edition's sandbox reaches only
/// the folders the user chose, so it asks before its first save rather than choosing a folder itself (App Review
/// Guidelines 2.4.5(i), PLAN §19.1). The caller keeps the answer as a security-scoped bookmark (`FolderBookmark`).
public enum SaveFolderPanel {
    /// Shows the panel in the user's `startingFolder` (such as "Pictures"), where New Folder can make one for Oriel.
    /// Returns the folder chosen, which Oriel may use until it quits, or nil when the user cancels.
    public static func choose(message: String, startingIn startingFolder: String) async -> URL? {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.canCreateDirectories = true
        panel.allowsMultipleSelection = false
        panel.prompt = "Choose"
        panel.message = message
        panel.directoryURL = userFolder(named: startingFolder)
        // The panel needs Oriel active; the app the user was in gets the focus back afterwards.
        let previous = NSWorkspace.shared.frontmostApplication.flatMap { $0 == NSRunningApplication.current ? nil : $0 }
        NSApplication.shared.activate()
        let response = await panel.begin()
        previous?.activate()
        guard response == .OK else { return nil }
        return panel.url
    }

    /// The folder `name` in the user's home folder. In the sandbox `FileManager` and `NSHomeDirectory()` name the
    /// container instead, whose Pictures and Movies are links into the home folder (docs/os-quirks.md).
    public static func userFolder(named name: String) -> URL? {
        guard let entry = getpwuid(getuid()), let directory = entry.pointee.pw_dir else { return nil }
        return URL(filePath: String(cString: directory), directoryHint: .isDirectory)
            .appending(path: name, directoryHint: .isDirectory)
    }
}
