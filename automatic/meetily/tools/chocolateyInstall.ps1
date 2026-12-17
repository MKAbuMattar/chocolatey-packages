$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/Zackriya-Solutions/meetily/releases/download/v0.5.1/meetily_0.5.1_x64_en-US.msi'
  checksum64     = '858644363b839b5c653d91fc5b85793e9a09e6a80241134cf779f2e936b1f8ea'
  checksumType64 = 'sha256'
  softwareName   = 'meetily*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
