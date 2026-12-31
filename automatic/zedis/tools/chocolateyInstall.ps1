$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/vicanso/zedis/releases/download/v0.22.0/zedis-windows-x86_64.msi'
  checksum64     = 'f322cad51a7bce441975194c897a7f877dc4196db074c258ff5d25f177eeff85'
  checksumType64 = 'sha256'
  softwareName   = 'Zedis*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
