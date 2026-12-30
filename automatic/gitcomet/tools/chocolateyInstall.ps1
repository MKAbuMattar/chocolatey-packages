$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/Auto-Explore/GitComet/releases/download/v0.4.0/gitcomet-v0.4.0-windows-x86_64.msi'
  checksum64     = 'ce8b34baaa5714ec2d7ecb44beea2ea3392105e3ad28ba4d206aeee7465aade2'
  checksumType64 = 'sha256'
  softwareName   = 'GitComet*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
