# Markdown Viewer

macOS용 미니멀 마크다운 미리보기 앱입니다. `.md` 파일을 열거나 드래그하거나 더블클릭하면 바로 렌더링 결과를 보여줍니다.

## 기능

- **실시간 렌더링** — [marked](https://marked.js.org/) + [github-markdown-css](https://github.com/sindresorhus/github-markdown-css) 기반 GitHub 스타일 마크다운
- **다크 / 라이트 모드** — 시스템 설정 자동跟随
- **드래그 앤 드롭** — `.md` 파일을 창에 끌어다 놓으면 바로 열림
- **핀치 줌** — 트랙패드로 확대/축소 가능
- **지원 확장자** — `.md`, `.markdown`, `.mdown`, `.mdwn`, `.mkd`, 일반 텍스트
- **외부 링크** — 자동으로 기본 브라우저에서 열림

## 빠른 시작

```bash
# 앱 열기
open MarkdownViewer.app

# 터미널에서 파일 열기
open -a MarkdownViewer path/to/file.md
```

Finder에서 `.md` 파일을 더블클릭해도 됩니다 (최초 1회 연결 설정 필요).

## 소스에서 빌드

### 필요 조건

- macOS 13+
- Xcode Command Line Tools: `xcode-select --install`

### 빌드

```bash
git clone https://github.com/Gomtanga/markdown-viewer.git
cd markdown-viewer
bash build.sh
```

결과물: `build/MarkdownViewer.app`

### 설치

```bash
cp -R build/MarkdownViewer.app /Applications/
```

## 동작 방식

| 계층 | 기술 |
|--------|------------|
| 앱 진입 | SwiftUI `App` + `NSApplicationDelegateAdaptor` |
| UI | SwiftUI `Window` (단일 창) + WKWebView |
| Markdown → HTML | [marked](https://marked.js.org/) (번들 포함) |
| 스타일 | [github-markdown-css](https://github.com/sindresorhus/github-markdown-css) (번들 포함) |
| 상태 관리 | `@MainActor` 싱글톤 (`MarkdownStore`) |
| 빌드 | 순수 `swiftc` — Xcode 프로젝트 불필요 |

마크다운 내용은 JSON 안전 문자열로 WebView에 전달되므로 특수문자(`"`, `\`, `` ` ``, `</script>`)가 있어도 렌더링이 깨지지 않습니다.

## 라이선스

MIT
