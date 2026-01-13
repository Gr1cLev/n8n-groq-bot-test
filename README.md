# N8N Groq Chatbot with Google Sheets Logging

A learning project to build an AI chatbot using **n8n**, **Groq API** (Llama 3), and **Google Sheets** for conversation logging/database.

## Key Features

- **Smart**: Uses Llama 3.3 70B model via Groq API.
- **Integrated**: Logs all chat history to Google Sheets in real-time.
- **Robust**: Equipped with error handling (JSON parsing & connection stability).
- **Easy to Run**: Uses Docker Compose & Auto-start script.

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop) (Must be installed & running).
- [Groq Cloud](https://console.groq.com) Account (for API Key).
- Google Cloud Account (for Google Sheets OAuth).

## Setup Guide (First Time)

### 1. Clone & Configuration
1. Clone this repository.
2. Copy `.env.example` file to `.env`:
   ```bash
   cp .env.example .env
   ```
3. Fill in `.env` with your API Key & Spreadsheet ID.

### 2. Run n8n
Double click the **`start_chatbot.bat`** file (Windows) or run:
```bash
docker compose up -d
```
This script will automatically open the browser to n8n Dashboard & Chatbot UI.

### 3. Setup Workflow (One Time Only)
1. Open n8n (http://localhost:5678).
2. **Import Workflow**: Select the file `workflows/groq_chatbot.json`.
3. **Setup Google Sheets Credentials**:
   - Click the "Log to Google Sheets" node.
   - Select/Create OAuth2 credential (follow the [SETUP_TUTORIAL.md](SETUP_TUTORIAL.md)).
4. **Activate**: Click the **Activate** button (Toggle Switch) at the top right of the workflow.

## How to Use

1. Run **`start_chatbot.bat`**.
2. Chat via the opened web page (`test_chatbot.html`).
3. Check your Google Sheets, chat data will appear automatically!

## Troubleshooting

- **Error: Access to env vars denied**: Make sure to restart Docker after updating `.env` (the `.bat` script handles this).
- **Bot not replying**: Check the "Executions" tab in n8n to see error logs.
- **CORS Error**: Ensure the workflow is **Active** (not Test mode) and the endpoint URL in HTML is correct (`/webhook/chatbot`).

## Folder Structure

```
n8n/
├── .env                    # Credentials (SECRET: Do not commit!)
├── .env.example            # Credentials template
├── docker-compose.yml      # Docker configuration
├── start_chatbot.bat       # Shortcut script (Windows)
├── test_chatbot.html       # Simple Frontend UI
├── SETUP_TUTORIAL.md       # Detailed Google Cloud setup guide
├── workflows/
│   └── groq_chatbot.json   # Main chatbot logic (n8n JSON)
└── README.md               # This documentation
```
