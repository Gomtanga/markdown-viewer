import SwiftUI

@main
struct MarkdownViewerApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var store = MarkdownStore.shared

    var body: some Scene {
        Window("Markdown Viewer", id: "main") {
            ContentView(markdown: $store.markdown)
                .frame(minWidth: 480, minHeight: 360)
        }
        .windowResizability(.contentSize)
    }
}
