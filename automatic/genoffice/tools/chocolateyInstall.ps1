$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.15.259/GenOfficeSetup-v0.15.259-x64.exe'
  checksum64     = '11de70dc1a60322ff7b82681ce3ad2b00923e7f77aee457c54792f791fd3a5b8'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
