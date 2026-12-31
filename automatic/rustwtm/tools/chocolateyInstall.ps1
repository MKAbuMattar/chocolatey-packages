$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/RustWTM/RustWTM/releases/download/v0.47.1/RustWTM-0.47.1-x64.msi'
  checksum64     = '009a7d650f3b45030ccd89545bc4b5fcc93fc77b68a0de8ac2b7a876426e1ca3'
  checksumType64 = 'sha256'
  softwareName   = 'RustWTM*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
