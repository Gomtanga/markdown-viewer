# Markdown Viewer

A minimal macOS markdown preview app with live rendering — just open, drop, or double-click `.md` files.

## Features

- **Live rendering** — GitHub‑style markdown via [marked](https://marked.js.org/) + [github-markdown-css](https://github.com/sindresorhus/github-markdown-css)
- **Dark / Light mode** — automatically follows system appearance
- **Drag & drop** — drag `.md` files directly onto the window
- **Pinch zoom** — trackpad pinch to zoom in/out
- **File‑type support** — `.md`, `.markdown`, `.mdown`, `.mdwn`, `.mkd`, and plain text
- **External links** — open in default browser automatically

## Quick Start

```bash
# Open the app
open MarkdownViewer.app

# Open a file from the terminal
open -a MarkdownViewer path/to/file.md
```

Or simply double‑click a `.md` file in Finder (after associating the app once).

## Build from Source

### Prerequisites

- macOS 13+
- Xcode Command Line Tools: `xcode-select --install`

### Build

```bash
git clone https://github.com/Gomtanga/markdown-viewer.git
cd markdown-viewer
bash build.sh
```

Output: `build/MarkdownViewer.app`

### Install

```bash
cp -R build/MarkdownViewer.app /Applications/
```

## How It Works

| Layer | Technology |
|--------|------------|
| App entry | SwiftUI `App` + `NSApplicationDelegateAdaptor` |
| UI | SwiftUI `Window` (single‑window) + WKWebView |
| Markdown → HTML | [marked](https://marked.js.org/) (bundled) |
| Styling | [github-markdown-css](https://github.com/sindresorhus/github-markdown-css) (bundled) |
| State | `@MainActor` singleton (`MarkdownStore`) |
| Build | Bare `swiftc` — no Xcode project, no SPM |

The app delivers markdown content as a JSON‑safe string to the embedded WebView, so special characters (`"`, `\`, `` ` ``, `</script>`) never cause rendering issues.

## License

MIT
