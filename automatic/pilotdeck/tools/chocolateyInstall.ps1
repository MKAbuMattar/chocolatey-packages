$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.18/PilotDeck-2026.1218.0-win-x64-setup.exe'
  checksum64     = '24a260166702dd413318c507aeb2ac1feb0d2adf4bad78d2e2ff43ff16e75727'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
