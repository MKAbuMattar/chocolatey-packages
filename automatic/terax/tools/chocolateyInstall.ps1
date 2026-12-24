$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/crynta/terax-ai/releases/download/v1.0.1/Terax_1.0.1_x64_en-US.msi'
  checksum64     = '219731b016e09bb2c4292af84719a7fb0e7935ec4f0946f70c5ec30f176b8290'
  checksumType64 = 'sha256'
  softwareName   = 'Terax*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
