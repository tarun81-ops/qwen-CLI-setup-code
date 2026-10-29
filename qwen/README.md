# Qwen Code and OpenRouter

The project setup and Windows launcher are documented in the [main README](../README.md). Run `start-qwen.ps1` from the project root; it reads `OPENROUTER_API_KEY` from `.env` and launches Qwen Code against OpenRouter.

The `qwen` command must be installed globally (`npm install -g @qwen-code/qwen-code`). Qwen Code's former `/auth` flow is not available in current versions, so use the project launcher rather than following older instructions to run `/auth`.
