# Tutorial Setup Credentials n8n

## 1. Setup Groq API Credential

Pada popup **Header Auth account** yang muncul, isi seperti ini:

| Field | Value |
|-------|-------|
| **Name** | `Authorization` |
| **Value** | `Bearer gsk_XXXXXXX` (ganti dengan API key Groq kamu) |

> **Contoh Value**: `Bearer gsk_abc123xyz456...`

Lalu klik **Save**.

---

## 2. Setup Google Sheets

### Langkah A: Buat Google Cloud Project & Enable API

1. Buka [Google Cloud Console](https://console.cloud.google.com/)
2. Buat project baru atau pilih existing project
3. Pergi ke **APIs & Services** → **Library**
4. Cari dan enable:
   - **Google Sheets API**
   - **Google Drive API**

### Langkah B: Buat OAuth 2.0 Credentials

1. Di Google Cloud Console, pergi ke **APIs & Services** → **Credentials**
2. Klik **+ CREATE CREDENTIALS** → **OAuth client ID**
3. Jika diminta, configure consent screen dulu:
   - User Type: **External**
   - App name: `n8n Chatbot`
   - User support email: (email kamu)
   - Developer contact: (email kamu)
   - Scopes: tambahkan `https://www.googleapis.com/auth/spreadsheets`
4. Kembali ke Credentials → **Create OAuth client ID**:
   - Application type: **Web application**
   - Name: `n8n`
   - Authorized redirect URIs: 
     ```
     http://localhost:5678/rest/oauth2-credential/callback
     ```
5. Copy **Client ID** dan **Client Secret**

### Langkah C: Setup di n8n

1. Di n8n, buka node **Log to Google Sheets**
2. Klik pada credential dropdown → **Create New**
3. Pilih **Google Sheets OAuth2 API**
4. Isi:
   - **Client ID**: (paste dari Google Cloud)
   - **Client Secret**: (paste dari Google Cloud)
5. Klik **Sign in with Google** → Login dengan akun Google kamu
6. Klik **Save**

---

## 3. Buat Google Spreadsheet

1. Buka [Google Sheets](https://sheets.google.com)
2. Buat spreadsheet baru
3. Rename sheet pertama menjadi: `ChatLog`
4. Di baris pertama, buat header:

| A | B | C | D | E | F |
|---|---|---|---|---|---|
| Timestamp | Session ID | User Input | Bot Response | Model | Tokens Used |

5. Copy **Spreadsheet ID** dari URL:
   ```
   https://docs.google.com/spreadsheets/d/SPREADSHEET_ID_DISINI/edit
   ```

6. Update `.env` dengan ID tersebut:
   ```
   GOOGLE_SHEETS_ID=1abc2defghijk...
   ```

---

## Checklist

- [ ] Groq Header Auth credential tersimpan
- [ ] Google Sheets OAuth2 credential tersimpan  
- [ ] Spreadsheet dengan kolom header sudah dibuat
- [ ] GOOGLE_SHEETS_ID sudah diisi di .env
- [ ] Workflow sudah di-import dan aktif

---

## Test

Setelah semua selesai:

1. Aktifkan workflow (toggle di pojok kanan atas)
2. Buka `test_chatbot.html` di browser
3. Ketik pesan dan kirim
4. Cek Google Sheets - data harus tercatat!
