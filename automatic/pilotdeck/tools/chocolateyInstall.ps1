$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.11/PilotDeck-2026.1211.0-win-x64-setup.exe'
  checksum64     = '3f8dc375777ac41ae45fd9e5e8b280a87e27ec0d6b7398665b52b76a776a12c0'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
