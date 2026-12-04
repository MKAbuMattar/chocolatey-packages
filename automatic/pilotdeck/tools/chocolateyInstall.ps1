$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.04/PilotDeck-2026.1204.0-win-x64-setup.exe'
  checksum64     = '7b9a4bc3c11bb6d5ad3245a5d989784a0eacec6f50f958bc0a80bd3410f88ec8'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
