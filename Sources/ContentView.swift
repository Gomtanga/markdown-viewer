import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @Binding var markdown: String
    @State private var isTargeted = false

    var body: some View {
        ZStack {
            WebView(markdown: markdown)
                .edgesIgnoringSafeArea(.all)

            if markdown.isEmpty || markdown == MarkdownStore.welcomeText {
                VStack(spacing: 16) {
                    Image(systemName: "doc.text.magnifyingglass")
                        .font(.system(size: 48))
                        .foregroundColor(.secondary)
                    Text(".md 파일을 드래그하거나")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    Button("파일 열기…") {
                        openPanel()
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(nsColor: .windowBackgroundColor))
            }
        }
        .onDrop(
            of: [.fileURL],
            isTargeted: $isTargeted
        ) { providers in
            handleDrop(providers: providers)
        }
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(isTargeted ? Color.accentColor : Color.clear, lineWidth: 3)
                .padding(6)
        )
    }

    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        _ = provider.loadObject(ofClass: URL.self) { url, _ in
            guard let url = url,
                  let content = try? String(contentsOf: url, encoding: .utf8)
            else { return }
            DispatchQueue.main.async { markdown = content }
        }
        return true
    }

    private func openPanel() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = FileTypes.supported
        panel.allowsMultipleSelection = false
        panel.begin { response in
            guard response == .OK, let url = panel.url,
                  let content = try? String(contentsOf: url, encoding: .utf8)
            else { return }
            markdown = content
        }
    }
}

enum FileTypes {
    static var supported: [UTType] {
        [.plainText] + ["md", "markdown", "mdown", "mdwn", "mkd"]
            .compactMap { UTType(filenameExtension: $0) }
    }
}
