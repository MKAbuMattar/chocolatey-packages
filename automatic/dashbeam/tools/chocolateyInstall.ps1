$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/tonyantony300/dashbeam/releases/download/v0.7.3/DashBeam_0.7.3_x64_en-US.msi'
  checksum64     = '1edd3c5ab9d5f383ddbabee792352a3f2e8962c4b0b18a17c08f9cadff14b310'
  checksumType64 = 'sha256'
  softwareName   = 'DashBeam*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
