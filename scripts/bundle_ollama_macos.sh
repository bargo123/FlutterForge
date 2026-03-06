#!/usr/bin/env bash
# Downloads the Ollama macOS binary and places it so the app can use it
# without the user installing Ollama. Run once before building for release.
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RESOURCES_DIR="$(cd "$SCRIPT_DIR/../macos/Runner/Resources" && pwd)"
OLLAMA_VERSION="${OLLAMA_VERSION:-v0.17.4}"
URL="https://github.com/ollama/ollama/releases/download/${OLLAMA_VERSION}/ollama-darwin.tgz"
echo "Downloading Ollama ${OLLAMA_VERSION}..."
TMP="$(mktemp -d)"
trap "rm -rf $TMP" EXIT
curl -fsSL "$URL" -o "$TMP/ollama.tgz"
tar -xzf "$TMP/ollama.tgz" -C "$TMP"
OLLAMA_BIN="$(find "$TMP" -name ollama -type f 2>/dev/null | head -1)"
if [ -z "$OLLAMA_BIN" ]; then
  echo "Could not find ollama binary in archive. Contents:"
  find "$TMP" -type f
  exit 1
fi
cp "$OLLAMA_BIN" "$RESOURCES_DIR/ollama"
chmod +x "$RESOURCES_DIR/ollama"
echo "Done. Ollama binary is at $RESOURCES_DIR/ollama"
echo "Add it to the Xcode project (Runner > Copy Bundle Resources) and rebuild."
