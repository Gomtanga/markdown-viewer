#!/bin/bash
set -euo pipefail

APP="MarkdownViewer"
PROJECT_DIR="$HOME/Projects/$APP"
SRC="$PROJECT_DIR/Sources"
RES="$PROJECT_DIR/Resources"
BUILD="$PROJECT_DIR/build"

rm -rf "$BUILD"
mkdir -p "$BUILD/$APP.app/Contents/MacOS"
mkdir -p "$BUILD/$APP.app/Contents/Resources"

echo "🔨 Compiling Swift sources..."
swiftc -o "$BUILD/$APP" \
  "$SRC/MarkdownViewerApp.swift" \
  "$SRC/AppDelegate.swift" \
  "$SRC/MarkdownStore.swift" \
  "$SRC/ContentView.swift" \
  "$SRC/WebView.swift" \
  -framework SwiftUI \
  -framework WebKit \
  -target arm64-apple-macosx13.0

echo "📦 Creating .app bundle..."
cp "$BUILD/$APP" "$BUILD/$APP.app/Contents/MacOS/"
cp "$PROJECT_DIR/Info.plist" "$BUILD/$APP.app/Contents/"
cp "$RES/template.html" "$BUILD/$APP.app/Contents/Resources/"
cp "$RES/marked.min.js" "$BUILD/$APP.app/Contents/Resources/"
cp "$RES/github-markdown.min.css" "$BUILD/$APP.app/Contents/Resources/"

# Copy icon if available
ICON="$RES/AppIcon.icns"
if [ -f "$ICON" ]; then
  cp "$ICON" "$BUILD/$APP.app/Contents/Resources/"
fi

echo ""
echo "✅ $APP.app created at: $BUILD/$APP.app"
echo "   Size: $(du -sh "$BUILD/$APP.app" | cut -f1)"
echo ""
echo "🚀 Run with: open \"$BUILD/$APP.app\""
echo "   Or copy to /Applications: cp -R \"$BUILD/$APP.app\" /Applications/"
