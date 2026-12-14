$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.14/PilotDeck-2026.1214.0-win-x64-setup.exe'
  checksum64     = 'b58fe8ff44b6726e1f7f5fa260702ef136d79fa684891c1d331551d2f766b4d8'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
