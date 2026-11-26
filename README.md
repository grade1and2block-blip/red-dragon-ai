# Red Dragon AI – UPI Safety Coach

An AI-powered UPI Fraud Awareness Assistant developed by Team Red Dragon.

## Project Overview

Red Dragon AI helps users understand UPI fraud, identify suspicious activities, and learn how to stay safe while making digital payments.

## Features

- AI-powered UPI safety assistant.
- 15 UPI scam scenarios with detailed explanations.
- Scam prevention tips and warning signs.
- Tamil and English language support.
- Cybercrime complaint guidance.
- Five fictional fraud-pattern supplier profiles with illustrative risk scores.
- Five separate UPI fraud awareness posters.
- Interactive safety quiz with 20 questions, displayed 10 per round.
- Futuristic Red Dragon AI interface.

## Scam Explanation Updates

Each of the 15 scam scenarios includes:

1. What happens?
2. Why does it happen?
3. What are the causes?
4. How can we prevent it?

Additional information includes warning signs, fictional case studies, immediate actions, prevention tips, and reporting information.

## Run Locally with Ollama (No API Key)

1. Install Node.js and Ollama for Windows.
2. Download the local model once: `ollama pull llama3.2:latest`
3. Extract this project and double-click `START.bat`.
4. Open http://localhost:3000 if the browser does not open automatically.

The app calls Ollama locally through `http://127.0.0.1:11434`. No Gemini, OpenAI, cloud AI provider, login, or AI API key is used. See `OLLAMA-SETUP.md` for details and troubleshooting.

## Technologies Used

- Next.js
- React
- TypeScript
- Tailwind CSS\n- Ollama (local Llama 3.2 model)

## Team

**Team Name:** Red Dragon

**School:** KLN Vidyalaya, Madurai

**Project:** UPI Safety Coach

**Tagline:** Think Before You Click. Stay Safe Before You Pay!

## Disclaimer

Supplier profiles and risk scores are fictional educational examples, not real businesses or consumer reviews.

## Ollama response troubleshooting

The chat API requests a structured JSON response from Ollama using a JSON schema. If the model returns an empty or invalid response, the app displays an error rather than showing an empty `{}` as an answer. Make sure `ollama list` shows `llama3.2:latest`, then restart the app with `START.bat`.
