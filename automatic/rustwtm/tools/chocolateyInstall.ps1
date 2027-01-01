$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/RustWTM/RustWTM/releases/download/v0.47.2/RustWTM-0.47.2-x64.msi'
  checksum64     = '8e7aa1716ac6e81a82dab57f8c695b12e5d73a3af04b427b03a013957278cacd'
  checksumType64 = 'sha256'
  softwareName   = 'RustWTM*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
