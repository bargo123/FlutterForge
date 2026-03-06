# FlutterForge

**FlutterForge** is a desktop app that acts as an **AI Project Architect for Flutter**: you describe what you want in chat (e.g. “Create a login screen”, “Remove the debug banner”), and the AI generates and applies file operations to your Flutter project—all running **locally** with **Ollama**. No cloud APIs, no paid services.

---

## Features

- **Local AI only** – Uses [Ollama](https://ollama.com) (deepseek-coder or llama3) on your machine. No OpenAI or other cloud APIs.
- **Built-in Ollama (optional)** – You can bundle Ollama with the app so end users don’t need to install it. Or use a system-installed Ollama.
- **Structured operations** – The AI returns a JSON plan: create/update/delete files under `lib/`, or update `pubspec.yaml`. Paths are restricted and path traversal is blocked.
- **Safe execution** – Before applying changes, the app runs `flutter analyze`. If it fails, all changes are rolled back automatically.
- **Flutter dev workflow** – Create projects, open them, run the web dev server with hot reload, and use the in-app chat to modify code.

---

## Requirements

- **Flutter SDK** (for building and running the app, and for `flutter analyze` on target projects)
- **Ollama** (optional if you use the bundled binary; see below)
- **macOS** (primary target; Windows/Linux may work with additional setup for the bundled Ollama path)

---

## Getting started

### 1. Clone and run

```bash
git clone https://github.com/bargo123/FlutterForge.git
cd FlutterForge
flutter pub get
flutter run -d macos
```

### 2. Using the AI

- **With Ollama installed on your system**  
  - Install [Ollama](https://ollama.com) and run `ollama serve` (or open the Ollama app).  
  - Pull a model: `ollama pull deepseek-coder` or `ollama pull llama3`.  
  - In the app, open a project and use the chat to ask for changes (e.g. “Create a login screen”, “Remove the debug banner”).

- **With built-in Ollama (no separate install)**  
  - Run the bundle script once, then rebuild the macOS app so the Ollama binary is inside the app:
    ```bash
    chmod +x scripts/bundle_ollama_macos.sh
    ./scripts/bundle_ollama_macos.sh
    flutter build macos
    ```
  - Open the built app; the first time you use the AI, it will start the bundled server and can pull the model for you.

---

## Project structure (high level)

| Area | Purpose |
|------|--------|
| `lib/ai_architect/` | AI orchestration: Ollama client, JSON schema, file executor, rollback |
| `lib/core/` | Services (Flutter runner, Ollama runner, DB), DI, utils |
| `lib/src/presentation/` | UI: projects, create project, development screen with chat and preview |
| `scripts/` | e.g. `bundle_ollama_macos.sh` to download the Ollama binary for bundling |

---

## How the AI architect works

1. **Chat** – You type a request (e.g. “Create a login screen with email and password”).
2. **Ollama** – The app sends the request to local Ollama with a strict system prompt so the model returns **only** a JSON object with an `operations` array.
3. **Validation** – The app checks the JSON schema and allowed paths (`lib/`, `pubspec.yaml` only; no `ios/`, `android/`, etc.).
4. **Execution** – For each operation it creates/updates/deletes files, then runs `flutter analyze`.
5. **Rollback** – If `flutter analyze` fails, all changes are reverted and you see a clear message.

---

## License

Private or as specified in the repository.

---

## Repository

**FlutterForge** – [https://github.com/bargo123/FlutterForge](https://github.com/bargo123/FlutterForge)
