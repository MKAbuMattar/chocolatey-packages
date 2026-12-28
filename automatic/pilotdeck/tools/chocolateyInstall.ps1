$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.28/PilotDeck-2026.1228.0-win-x64-setup.exe'
  checksum64     = 'bfcdcbc91120c0dbdfa65570072578f8e6a8a68474b814b644c0e14b5f574ae1'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
