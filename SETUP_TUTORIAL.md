# n8n Credentials Setup Tutorial

## 1. Setup Groq API Credential

In the **Header Auth account** popup within n8n, fill in the details as follows:

| Field | Value |
|-------|-------|
| **Name** | `Authorization` |
| **Value** | `Bearer gsk_XXXXXXX` (replace with your actual Groq API key) |

> **Value Example**: `Bearer gsk_abc123xyz456...`

Then click **Save**.

---

## 2. Setup Google Sheets

### Step A: Create Google Cloud Project & Enable API

1. Go to [Google Cloud Console](https://console.cloud.google.com/).
2. Create a new project or select an existing one.
3. Go to **APIs & Services** → **Library**.
4. Search for and enable:
   - **Google Sheets API**
   - **Google Drive API**

### Step B: Create OAuth 2.0 Credentials

1. In Google Cloud Console, go to **APIs & Services** → **Credentials**.
2. Click **+ CREATE CREDENTIALS** → **OAuth client ID**.
3. If prompted, configure the **OAuth consent screen** first:
   - User Type: **External**
   - App name: `n8n Chatbot`
   - User support email: (your email)
   - Developer contact: (your email)
   - Scopes: Add `https://www.googleapis.com/auth/spreadsheets`
4. Back to Credentials → **Create OAuth client ID**:
   - Application type: **Web application**
   - Name: `n8n`
   - Authorized redirect URIs: 
     ```
     http://localhost:5678/rest/oauth2-credential/callback
     ```
5. Copy the **Client ID** and **Client Secret**.

### Step C: Configure in n8n

1. In n8n, open the **Log to Google Sheets** node.
2. Click on the credential dropdown → **Create New**.
3. Select **Google Sheets OAuth2 API**.
4. Fill in:
   - **Client ID**: (paste from Google Cloud)
   - **Client Secret**: (paste from Google Cloud)
5. Click **Sign in with Google** → Login with your Google account.
6. Click **Save**.

---

## 3. Create Google Spreadsheet

1. Open [Google Sheets](https://sheets.google.com).
2. Create a new spreadsheet.
3. Rename the first sheet to: `ChatLog`.
4. In the first row, create these headers:

| A | B | C | D | E | F |
|---|---|---|---|---|---|
| Timestamp | Session ID | User Input | Bot Response | Model | Tokens Used |

5. Copy the **Spreadsheet ID** from the URL:
   ```
   https://docs.google.com/spreadsheets/d/YOUR_SPREADSHEET_ID/edit
   ```

6. Update your `.env` file with this ID:
   ```
   GOOGLE_SHEETS_ID=1abc2defghijk...
   ```

---

## Checklist

- [ ] Groq Header Auth credential saved
- [ ] Google Sheets OAuth2 credential saved  
- [ ] Spreadsheet created with correct headers
- [ ] GOOGLE_SHEETS_ID updated in .env
- [ ] Workflow imported and activated

---

## Test

Once everything is set up:

1. Activate the workflow (toggle at the top right).
2. Open `test_chatbot.html` in your browser.
3. Type a message and send.
4. Check Google Sheets - the data should be logged!
