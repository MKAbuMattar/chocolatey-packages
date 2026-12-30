$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.30/PilotDeck-2026.1230.0-win-x64-setup.exe'
  checksum64     = '10919f53ce439c25270c4e3a1f29e17e8f30bf605c2afd6bc58f63f44f1fb023'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
