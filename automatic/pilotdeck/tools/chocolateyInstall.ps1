$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.21/PilotDeck-2026.1221.0-win-x64-setup.exe'
  checksum64     = '023c40200f456b53309e648b9a27dd34b9a21190867a4b767f6e26e2bbbdeb8c'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
