# ===========================================
# Script Test untuk Groq Chatbot Endpoint
# ===========================================

param(
    [string]$Message = "Halo! Apa kabar hari ini?",
    [string]$Url = "http://localhost:5678/webhook/chatbot"
)

Write-Host "`n🤖 Testing N8N Groq Chatbot" -ForegroundColor Cyan
Write-Host "=" * 50

# Prepare request body
$body = @{
    message = $Message
    session_id = [System.Guid]::NewGuid().ToString()
} | ConvertTo-Json

Write-Host "`n📤 Request:" -ForegroundColor Yellow
Write-Host "URL: $Url"
Write-Host "Message: $Message"
Write-Host "`nSending request..." -ForegroundColor Gray

try {
    $response = Invoke-RestMethod -Uri $Url -Method Post -Body $body -ContentType "application/json"
    
    Write-Host "`n📥 Response:" -ForegroundColor Green
    Write-Host "Success: $($response.success)"
    Write-Host "Session ID: $($response.session_id)"
    Write-Host "Tokens Used: $($response.tokens_used)"
    Write-Host "`n💬 Bot Response:" -ForegroundColor Magenta
    Write-Host $response.response
}
catch {
    Write-Host "`n❌ Error:" -ForegroundColor Red
    Write-Host $_.Exception.Message
    
    if ($_.Exception.Response) {
        Write-Host "`nStatus Code: $($_.Exception.Response.StatusCode)"
    }
    
    Write-Host "`n💡 Tips:" -ForegroundColor Yellow
    Write-Host "1. Pastikan n8n sudah berjalan (docker compose up)"
    Write-Host "2. Pastikan workflow sudah di-import dan aktif"
    Write-Host "3. Pastikan credentials sudah di-setup"
}

Write-Host "`n" + "=" * 50
