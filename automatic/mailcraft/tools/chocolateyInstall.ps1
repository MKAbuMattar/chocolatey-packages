$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/UCSLabs/mailcraft/releases/download/v0.18.0/mailcraft-0.18.0-windows-x64.msi'
  checksum64     = 'c5dafdf536ea77abf7b8a4379c73f4540d97cacce84f2857f118919b5fe548e8'
  checksumType64 = 'sha256'
  softwareName   = 'MailCraft*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
