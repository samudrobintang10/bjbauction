#!/usr/bin/env bash
# Build Flutter web di Netlify. Netlify tidak menyediakan Flutter,
# jadi SDK diunduh dulu (versi dipatok lewat FLUTTER_VERSION di netlify.toml).
set -euo pipefail

FLUTTER_VERSION="${FLUTTER_VERSION:-3.50.2}"
FLUTTER_DIR="$HOME/flutter"

if [ ! -d "$FLUTTER_DIR" ]; then
  git clone https://github.com/flutter/flutter.git --depth 1 -b "$FLUTTER_VERSION" "$FLUTTER_DIR"
fi

export PATH="$FLUTTER_DIR/bin:$PATH"

flutter --version
flutter config --no-analytics
flutter precache --web
flutter pub get
flutter build web --release
