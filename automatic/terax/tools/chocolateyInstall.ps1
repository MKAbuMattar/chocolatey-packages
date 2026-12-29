$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/crynta/terax-ai/releases/download/v1.0.2/Terax_1.0.2_x64_en-US.msi'
  checksum64     = '1e0dd4304bd62ff5db26cdb7e037b6f5f43842a63a89f6cfd6e0230f57a05a1e'
  checksumType64 = 'sha256'
  softwareName   = 'Terax*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
