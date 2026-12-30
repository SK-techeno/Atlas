# Atlas Desktop Assistant

Atlas keeps the glowing orb as its home screen and opens the integrated DesktopAssistant multi-chat workspace in a separate window. The workspace includes persistent conversations, streaming, branching, profile settings, and agent/tool approval cards.

## Open Atlas

Double-click `run-atlas.bat`, or launch:

`artifacts\win-x64\Atlas.App.exe`

Rebuild a self-contained Windows x64 executable with:

```powershell
.\build-atlas.ps1
```

## UI and voice

- The Atlas home window keeps the animated orb, Account, Settings, and custom minimize/maximize/close controls.
- The Chat control opens the integrated Atlas Workspace; its close button returns to the orb without terminating Atlas.
- Voice phrases are handled locally: **“Atlas”** and **“Open Atlas”** restore the orb; **“Open Atlas chat”** opens the workspace and enters local dictation mode. Dictated text is sent to the active chat (or prefilled into a new conversation).
- Closing the Atlas home window exits the app and stops wake listening. Wake listening can be turned off in Settings.

## Sign-in

Atlas uses standard Google or Microsoft OAuth Authorization Code + PKCE in the system browser with a localhost callback. It does not use ChatGPT/OpenAI SSO. Configure client IDs in `%LOCALAPPDATA%\Atlas\config.json` from `atlas.config.example.json`, or set `ATLAS_GOOGLE_CLIENT_ID` and `ATLAS_MICROSOFT_CLIENT_ID`. Register the desktop loopback redirect with each OAuth provider. Atlas stores profile metadata only; temporary OAuth tokens are not persisted.

## Chat providers

Open **Atlas Workspace → Settings → Profiles** and set the profile endpoint/model there:

- **Groq via Atlas Worker:** first launch seeds a profile for `openai/gpt-oss-120b` at the configured Worker URL. The client sends OpenAI-compatible requests to the Worker root and removes the SDK's placeholder authorization header before the request leaves Atlas. The real Groq API key stays on the Worker; no Groq key is requested or stored by Atlas. `ATLAS_GROQ_WORKER_URL` can override the existing Worker URL.
- **OpenRouter / OpenAI-compatible endpoints:** add a profile with the provider's base URL, exact model ID, and your own API key. Keys are encrypted with Windows DPAPI for the signed-in Windows user. For Claude Opus or other models through OpenRouter, enter the exact model ID offered by OpenRouter. A model such as “Astra” must be available on your provider before Atlas can use it.
- NVIDIA NIM is not integrated yet.

## Backend features integrated from DesktopAssistant

- SQLite persistence for chats, messages, profiles, and settings under `%LOCALAPPDATA%\Atlas\atlas-chat.db`.
- Streaming chat responses, multiple conversations, conversation branching, manual history summarization, and configurable profiles.
- Semantic Kernel agent backend, sub-agent support, MCP server management, English/Russian UI strings, and DPAPI-backed API-key storage.
- Existing upstream MIT notice and source README are retained under `third_party\DesktopAssistant`; see `THIRD_PARTY_NOTICES.md`.

## Tool execution and safety

The imported backend can execute terminal and filesystem tools and connect to MCP server processes. In Atlas, `CoreTools`, `McpManagement`, and MCP tools are **always approval-gated**: the model may request an action, but it does not run until the user approves that specific tool request. Auto-approval is disabled for these tool groups. Review a server's command and environment before approving an MCP installation or launch. NPX-based servers require Node.js.

The database initializer does not delete or recreate an incompatible database automatically; it leaves the file in place and reports an error for recovery.
