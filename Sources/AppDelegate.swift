import AppKit

class AppDelegate: NSObject, NSApplicationDelegate {
    func application(_ sender: NSApplication, openFile filename: String) -> Bool {
        openMarkdown(fileURL: URL(fileURLWithPath: filename))
        return true
    }

    func application(_ application: NSApplication, open urls: [URL]) {
        guard let url = urls.first else { return }
        openMarkdown(fileURL: url)
    }

    private func openMarkdown(fileURL: URL) {
        guard let content = try? String(contentsOf: fileURL, encoding: .utf8) else { return }
        Task { @MainActor in
            MarkdownStore.shared.markdown = content
        }
    }
}
