$ErrorActionPreference = 'Stop'

# A Tauri NSIS installer, so /S. It installs per user, into the account running choco.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ayangweb/BongoCat/releases/download/v2.4.2/BongoCat_2.4.2_x64.exe'
  checksum64     = 'fbfb3c4cdea9211c87427641f3637da1984a6c32b652f1afcea398712ebf6962'
  checksumType64 = 'sha256'
  softwareName   = 'BongoCat'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
