$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.14.835/GenOfficeSetup-v0.14.835-x64.exe'
  checksum64     = '78f6cfa42d9117eefad81f5e756b09a0ebdc99573a2d995ff1c07ffc188ec7e4'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
