$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/tonyantony300/dashbeam/releases/download/v0.7.4/DashBeam_0.7.4_x64_en-US.msi'
  checksum64     = 'e54f48e17a91c578b56bf46de2dbf0c680ddb674cb19bb29b7968f8b373b35b6'
  checksumType64 = 'sha256'
  softwareName   = 'DashBeam*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
