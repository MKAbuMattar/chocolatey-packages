$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenBMB/PilotDeck/releases/download/v2026.12.25-r2/PilotDeck-2026.1225.1-win-x64-setup.exe'
  checksum64     = 'e419ef2206dcfcba62e53524f2004670735cf2949acf4f52b95140fc493adaa5'
  checksumType64 = 'sha256'
  softwareName   = 'PilotDeck*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
