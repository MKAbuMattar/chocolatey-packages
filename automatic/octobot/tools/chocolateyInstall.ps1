$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Drakkar-Software/OctoBot/releases/download/3.0.0/OctoBot_windows_x64.exe'
  checksum64     = '12e5202a024d01f852a1dfebccb5432a5536a4442f3e3cb5548be5bdd87da5da'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'OctoBot.exe'
}

Get-ChocolateyWebFile @packageArgs

# OctoBot is a GUI application, so the shim must not wait for it to exit
New-Item -Path (Join-Path $toolsPath 'OctoBot.exe.gui') -ItemType File -Force | Out-Null
