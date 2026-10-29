# Qwen Code with OpenRouter

This project launches the **Qwen Code CLI** against an OpenRouter-hosted model. It does not configure Qwen Code's authentication through `/auth`; the launcher reads the OpenRouter key from this project's `.env` file and passes the OpenAI-compatible OpenRouter endpoint to Qwen.

## Requirements

- Node.js 20 or newer
- Qwen Code CLI: `npm install -g @qwen-code/qwen-code`
- An OpenRouter API key

## Setup on Windows

1. Create a `.env` file in this folder:
   ```text
   OPENROUTER_API_KEY=your_openrouter_key
   ```
   Do not commit or share this file.

2. Start Qwen Code from PowerShell:
   ```powershell
   .\start-qwen.ps1
   ```
   If PowerShell blocks the script, run it for this session with:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\start-qwen.ps1
   ```

The launcher uses `nvidia/nemotron-3-ultra-550b-a55b:free` by default. Pass additional Qwen CLI options after the script name, for example:

```powershell
.\start-qwen.ps1 --approval-mode plan
```

To select another model, change `$model` in `start-qwen.ps1` to an OpenRouter model ID.

## Troubleshooting

- **401 `User not found` or `Invalid API key`:** the key is not accepted by OpenRouter. Create a new key in your OpenRouter account and replace the value in `.env`; do not paste it into chat or commit it.
- **`qwen` is not recognized:** install Qwen Code globally, then open a new terminal and check `qwen --version`.
- **Model/tool errors after authentication succeeds:** choose an OpenRouter model that supports the tool/function-calling features Qwen Code needs.

## Legacy chat script

`typescript.js` is a separate, basic OpenRouter chat client. It is not Qwen Code and is not used by the Qwen launcher.
