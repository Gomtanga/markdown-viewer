import Foundation

@MainActor
final class MarkdownStore: ObservableObject {
    static let welcomeText = "# Welcome\n\nOpen a `.md` file to preview rendered markdown."
    static let shared = MarkdownStore()

    @Published var markdown: String = MarkdownStore.welcomeText

    private init() {}
}
