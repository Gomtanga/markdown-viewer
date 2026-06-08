import SwiftUI
import WebKit

struct WebView: NSViewRepresentable {
    let markdown: String

    func makeNSView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.setValue(false, forKey: "drawsBackground")
        webView.allowsMagnification = true
        return webView
    }

    func updateNSView(_ webView: WKWebView, context: Context) {
        guard let html = renderHTML(markdown: markdown) else { return }
        webView.loadHTMLString(html, baseURL: Bundle.main.resourceURL)
    }

    private func renderHTML(markdown: String) -> String? {
        guard let templateURL = Bundle.main.url(forResource: "template", withExtension: "html"),
              var template = try? String(contentsOf: templateURL)
        else { return nil }

        guard let data = try? JSONEncoder().encode(markdown),
              let jsonString = String(data: data, encoding: .utf8)
        else { return nil }

        template = template.replacingOccurrences(
            of: "{{MARKDOWN_JSON}}",
            with: jsonString
        )
        return template
    }
}
