$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/athasdev/athas/releases/download/v0.21.3/Athas_0.21.3_x64_en-US.msi'
  checksum64     = '781924e96cd336a3be1e1e8f461ed93ac3999bef8e50186e857eabcdd8e04efa'
  checksumType64 = 'sha256'
  softwareName   = 'Athas*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
