$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.14.559/GenOfficeSetup-v0.14.559-x64.exe'
  checksum64     = '4ae931cbec4a919a3d1916743c4b892cf18d81b5d93bca6f62c8b4aecf8b7ae6'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
