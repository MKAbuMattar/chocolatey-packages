$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/RustWTM/RustWTM/releases/download/v0.47.0/RustWTM-0.47.0-x64.msi'
  checksum64     = '9f82536c3330fe46272e8a48947e95e7ce4832f577df98ece037d5ebef4002f1'
  checksumType64 = 'sha256'
  softwareName   = 'RustWTM*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
