# ============================================================
#  Agency Agents AI 角色庫｜Windows 桌面一鍵安裝
#  Desktop one-click installer for Windows
#  Repo: https://github.com/msn14911491-blip/agency-agents
# ============================================================
$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

$RepoUrl   = 'https://github.com/msn14911491-blip/agency-agents.git'
$ZipUrl    = 'https://github.com/msn14911491-blip/agency-agents/archive/refs/heads/main.zip'
$FolderName = 'Agency-Agents-AI角色庫'
$Desktop   = [Environment]::GetFolderPath('Desktop')
if ([string]::IsNullOrWhiteSpace($Desktop)) { $Desktop = Join-Path $env:USERPROFILE 'Desktop' }
$Target    = Join-Path $Desktop $FolderName

Write-Host ''
Write-Host '=== Agency Agents AI 角色庫 安裝程式 / Installer ===' -ForegroundColor Cyan
Write-Host "安裝位置 / Install location: $Target"
Write-Host ''

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$git = Get-Command git -ErrorAction SilentlyContinue

if (Test-Path $Target) {
    if ((Test-Path (Join-Path $Target '.git')) -and $git) {
        Write-Host '資料夾已存在，正在更新到最新版本... / Folder exists, updating...'
        git -C $Target pull --ff-only
    } else {
        Write-Host '資料夾已存在，為避免覆蓋你的檔案，這次不安裝。' -ForegroundColor Yellow
        Write-Host '如需重新安裝，請先將舊資料夾改名或移除後再執行一次。'
        Start-Process explorer.exe $Target
        exit 0
    }
} elseif ($git) {
    Write-Host '偵測到 Git，使用 git clone 下載... / Git found, cloning...'
    git clone --depth 1 --branch main $RepoUrl $Target
} else {
    Write-Host '未偵測到 Git，改為下載 ZIP 並解壓縮... / Git not found, downloading ZIP...'
    $tmpZip = Join-Path $env:TEMP ('agency-agents-' + [guid]::NewGuid().ToString() + '.zip')
    $tmpDir = Join-Path $env:TEMP ('agency-agents-' + [guid]::NewGuid().ToString())
    try {
        Invoke-WebRequest -Uri $ZipUrl -OutFile $tmpZip -UseBasicParsing
        Expand-Archive -Path $tmpZip -DestinationPath $tmpDir -Force
        $inner = Get-ChildItem -Path $tmpDir -Directory | Select-Object -First 1
        Move-Item -Path $inner.FullName -Destination $Target
    } finally {
        Remove-Item $tmpZip -Force -ErrorAction SilentlyContinue
        Remove-Item $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}

if (Test-Path (Join-Path $Target 'README.md')) {
    Write-Host ''
    Write-Host '安裝完成！/ Installation complete!' -ForegroundColor Green
    Write-Host "桌面資料夾 / Desktop folder: $Target"
    Write-Host '下一步：打開資料夾中的 desktop-installer\UNIVERSAL-AI-GUIDE.md 學習如何在各種 AI 工具中使用角色。'
    Start-Process explorer.exe $Target
} else {
    Write-Host '安裝似乎沒有完成，請檢查網路連線後再試一次。' -ForegroundColor Red
    exit 1
}
