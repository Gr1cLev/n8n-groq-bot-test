# N8N Groq Chatbot dengan Google Sheets Logging

Proyek pembelajaran membuat chatbot AI menggunakan **n8n**, **Groq API** (Llama 3), dan **Google Sheets** sebagai database logging.

## Fitur Utama

- Menggunakan model Llama 3.3 70B via Groq API.
- Mencatat semua riwayat chat ke Google Sheets secara real-time.
- Dilengkapi error handling (JSON parsing & koneksi).
- Menggunakan Docker Compose & Script auto-start.

## Prasyarat

- [Docker Desktop](https://www.docker.com/products/docker-desktop) (Wajib sudah terinstall & running).
- Akun [Groq Cloud](https://console.groq.com) (untuk API Key).
- Akun Google Cloud (untuk Google Sheets OAuth).

## Cara Setup (Pertama Kali)

### 1. Clone & Konfigurasi
1. Clone repository ini.
2. Copy file `.env.example` menjadi `.env`:
   ```bash
   cp .env.example .env
   ```
3. Isi `.env` dengan API Key & ID Spreadsheet kamu.

### 2. Jalankan n8n
Double click file **`start_chatbot.bat`** (Windows) atau jalankan:
```bash
docker compose up -d
```
Script ini akan otomatis membuka browser ke n8n Dashboard & Chatbot UI.

### 3. Setup Workflow (Sekali Saja)
1. Buka n8n (http://localhost:5678).
2. **Import Workflow**: Pilih file `workflows/groq_chatbot.json`.
3. **Setup Credential Google Sheets**:
   - Klik node "Log to Google Sheets".
   - Pilih/Buat credential OAuth2 (ikuti [SETUP_TUTORIAL.md](SETUP_TUTORIAL.md)).
4. **Aktifkan**: Klik tombol **Activate** (Toggle Switch) di pojok kanan atas workflow.

## Cara Menggunakan

1. Jalankan **`start_chatbot.bat`**.
2. Chat melalui halaman web yang terbuka (`test_chatbot.html`).
3. Cek Google Sheets kamu, data chat akan masuk otomatis!

## Troubleshooting

- **Error: Access to env vars denied**: Pastikan sudah restart Docker setelah update `.env` (script `.bat` melakukan hal ini).
- **Bot tidak membalas**: Cek tab "Executions" di n8n untuk melihat log error.
- **CORS Error**: Pastikan workflow sudah **Active** (bukan Test mode) dan URL endpoint di HTML sudah benar (`/webhook/chatbot`).

## Struktur Folder

```
n8n/
├── .env                    # Credentials (RAHASIA: Jangan dicommit!)
├── .env.example            # Template credentials
├── docker-compose.yml      # Konfigurasi Docker
├── start_chatbot.bat       # Script jalan pintas (Windows)
├── test_chatbot.html       # Frontend UI Sederhana
├── SETUP_TUTORIAL.md       # Panduan detail setuo Google Cloud
├── workflows/
│   └── groq_chatbot.json   # Logic utama chatbot (n8n JSON)
└── README.md               # Dokumentasi ini
```
