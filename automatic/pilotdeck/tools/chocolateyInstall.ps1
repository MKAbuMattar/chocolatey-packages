$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.12-r2/PilotDeck-2026.1212.1-win-x64-setup.exe'
  checksum64     = '4939af50e0b6f2ff5796672402842b57b519651701073361486b9bce0e2d0784'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
