$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/athasdev/athas/releases/download/v0.22.0/Athas_0.22.0_x64_en-US.msi'
  checksum64     = '278515e27745e14623b386fa827ae6e08de1a17dfa6954cfef7ec1525c4e9702'
  checksumType64 = 'sha256'
  softwareName   = 'Athas*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
