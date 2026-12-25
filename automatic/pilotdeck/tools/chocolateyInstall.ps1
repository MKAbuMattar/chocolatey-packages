$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.25/PilotDeck-2026.1225.0-win-x64-setup.exe'
  checksum64     = '22e264314ab91b3eb2a0bd81902bda56c2746c88dd235abe1d4ed8b44e6f85e7'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
