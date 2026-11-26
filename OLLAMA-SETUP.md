# Red Dragon AI — Local Ollama Setup

## Requirements

- Windows 10 or 11
- Node.js (LTS) and npm
- Ollama for Windows
- The `llama3.2:latest` model

## First-time setup

1. Install Node.js from https://nodejs.org/
2. Install Ollama from https://ollama.com/download. No Ollama account is needed for local models.
3. Open Command Prompt and run:

   ```cmd
   ollama pull llama3.2:latest
   ```

4. Extract this ZIP.
5. Double-click `START.bat`.
6. Wait for the browser to open at http://localhost:3000.

The first launch runs `npm install`. Keep the terminal window titled **Red Dragon AI Server** open while using the app.

## Verify the local AI connection

Open http://localhost:3000/api/chat in your browser. A successful connection returns JSON containing:

```json
{
  "status": "connected",
  "provider": "ollama",
  "model": "llama3.2:latest"
}
```

You can also test Ollama directly in Command Prompt:

```cmd
ollama run llama3.2:latest
```

## How it works

The browser sends chat messages to this app's `/api/chat` route. The Next.js server sends the conversation to Ollama at `http://127.0.0.1:11434/api/chat`. The model and responses stay on the same computer. No Gemini, OpenAI, cloud AI provider, login, or AI API key is used.

If Ollama is installed on a different computer, set `OLLAMA_BASE_URL` on the computer running Next.js to that computer's reachable Ollama address. Do not expose Ollama directly to the public internet.

## Screenshot limitation

This project currently uses the `llama3.2:latest` text model. It cannot visually inspect an uploaded screenshot. The screenshot attachment UI remains, but the assistant will explain this limitation and ask you to type the visible message text. Do not include UPI PINs, OTPs, CVVs, or passwords.

## Troubleshooting

- **Ollama unavailable:** Start Ollama from the Windows Start menu, then refresh the app.
- **Model not found:** Run `ollama pull llama3.2:latest`.
- **Port 3000 busy:** Stop the other Next.js terminal with Ctrl+C, then double-click `START.bat` again.
- **Do not close the server terminal:** The website stops when the `npm run dev` process is closed.
