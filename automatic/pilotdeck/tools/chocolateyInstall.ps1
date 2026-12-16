$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.16/PilotDeck-2026.1216.0-win-x64-setup.exe'
  checksum64     = '4a84c0c9b74b94db975c48b16ca71a5a009e9ca6b4e47a5bc62cb67c316523c8'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
