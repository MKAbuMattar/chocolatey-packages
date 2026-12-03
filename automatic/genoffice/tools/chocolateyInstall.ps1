$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.14.96/GenOfficeSetup-v0.14.96-x64.exe'
  checksum64     = 'f5ef7170f98c67ce8d1f994c65a1dfdde5cc0ac5d77fb8396e1e152b9c33933f'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
