$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.14.625/GenOfficeSetup-v0.14.625-x64.exe'
  checksum64     = '71c6ee90c2f65bb497aa22cb69accf82a9a85230f32f832a53d6c68e25c8f00c'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
