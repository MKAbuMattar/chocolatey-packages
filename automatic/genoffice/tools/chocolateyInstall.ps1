$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.14.953/GenOfficeSetup-v0.14.953-x64.exe'
  checksum64     = '56dea5c5e5ea6691fab2cdc57447a886a69b561da3202ed42a2a1dd9c9edd1be'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
