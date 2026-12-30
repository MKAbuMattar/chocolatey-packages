$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/vicanso/zedis/releases/download/v0.21.0/zedis-windows-x86_64.msi'
  checksum64     = '204f6375c170ba952ea48037fb87b7b353dd60d02a2791545f1103afc1ced2bc'
  checksumType64 = 'sha256'
  softwareName   = 'Zedis*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
