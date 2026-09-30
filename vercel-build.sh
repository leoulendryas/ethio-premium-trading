#!/bin/bash
set -e

echo "=== Starting Flutter Web Build for Vercel ==="

# Check if flutter is installed
if command -v flutter >/dev/null 2>&1; then
  echo "Flutter is already installed: $(flutter --version | head -n 1)"
else
  FLUTTER_HOME="$HOME/flutter"
  if [ ! -d "$FLUTTER_HOME" ]; then
    echo "Cloning Flutter SDK (stable branch)..."
    git clone https://github.com/flutter/flutter.git --depth 1 -b stable "$FLUTTER_HOME"
  fi
  export PATH="$FLUTTER_HOME/bin:$PATH"
fi

echo "Flutter version:"
flutter --version

echo "Enabling Flutter Web..."
flutter config --enable-web

echo "Fetching dependencies..."
flutter pub get

echo "Building Flutter Web (release)..."
flutter build web --release

echo "=== Build Complete! Output directory: build/web ==="
