$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/UCSLabs/mailcraft/releases/download/v0.19.0/mailcraft-0.19.0-windows-x64.msi'
  checksum64     = 'b5ab2464c50dd017a749a3b4fc7a379d6d87c54adf6e558c68b61a3fd76a2af7'
  checksumType64 = 'sha256'
  softwareName   = 'MailCraft*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
