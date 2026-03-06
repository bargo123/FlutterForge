# Bundled Ollama (built-in AI)

The app can start Ollama automatically so users don't need to install it.

1. **Get the binary** (one-time, before building for release):
   ```bash
   ./scripts/bundle_ollama_macos.sh
   ```
   This downloads the Ollama macOS binary and places it here as `ollama`.

2. **Build the app** — the binary is already added to the Xcode project and will be copied into the app bundle.

3. **Models** — On first use, the app will use the built-in server; the user may need to download a model once (e.g. deepseek-coder) from the chat or we can trigger `ollama pull` when needed.

If `ollama` is missing, the app falls back to using `ollama` from the system PATH if the user has installed Ollama.
