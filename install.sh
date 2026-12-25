#!/bin/bash
# Installs or updates Ai Usage Reader on macOS:
#   curl -fsSL https://github.com/wonderschcom/ai-usage-reader-installer/releases/latest/download/install.sh | bash
set -euo pipefail

url="https://github.com/wonderschcom/ai-usage-reader-installer/releases/latest/download/AiUsageReader-macos.zip"
name="Ai Usage Reader"
folder="$HOME/Applications"
app="$folder/$name.app"
tmp=""

fail() {
  echo "Error: $1" >&2
  exit 1
}

# A function, so that bash runs nothing when the script itself is only partly downloaded.
main() {
  [ "$(uname)" = Darwin ] || fail "this installer is for macOS only."
  [ "$(sw_vers -productVersion | cut -d. -f1)" -ge 12 ] || fail "$name needs macOS 12 or later."

  mkdir -p "$folder"
  # Same folder as the app, so the final move cannot stop halfway between two disks.
  tmp="$(mktemp -d "$folder/.ai-usage-reader.XXXXXX")"
  trap 'rm -rf "$tmp"' EXIT

  echo "Downloading $name..."
  curl -fL --progress-bar -o "$tmp/app.zip" "$url" || fail "download failed. Check your internet connection."
  ditto -x -k "$tmp/app.zip" "$tmp" || fail "the downloaded file is damaged. Try again."
  codesign --verify --deep "$tmp/$name.app" || fail "the downloaded app is damaged. Try again."

  # Matches the full path, so only the installed copy is closed.
  local running="^$app/Contents/MacOS/"
  if pkill -U "$(id -u)" -f "$running"; then
    echo "Closing the running version..."
    for _ in 1 2 3 4 5 6 7 8 9 10; do
      pgrep -U "$(id -u)" -f "$running" > /dev/null || break
      sleep 0.5
    done
  fi

  rm -rf "$app"
  mv "$tmp/$name.app" "$app"
  echo "Installed in $app"
  open "$app" || fail "could not open the app. Open it from $folder."
}

main
