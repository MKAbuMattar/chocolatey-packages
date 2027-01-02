$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/UCSLabs/mailcraft/releases/download/v0.20.0/mailcraft-0.20.0-windows-x64.msi'
  checksum64     = '98a9039de88f647f12e50825eb5c959354f589521f0bb7d1ebc3d3e08c4326ff'
  checksumType64 = 'sha256'
  softwareName   = 'MailCraft*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
