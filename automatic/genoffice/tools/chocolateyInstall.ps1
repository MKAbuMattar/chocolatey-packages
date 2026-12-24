$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.15.549/GenOfficeSetup-v0.15.549-x64.exe'
  checksum64     = '5604850f818ac6dcf45ddfc1c55b08231e694a30789c4b8516d324a8ce5af365'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
