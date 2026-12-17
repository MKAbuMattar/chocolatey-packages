$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.14.1121/GenOfficeSetup-v0.14.1121-x64.exe'
  checksum64     = 'cee9715e5897ce6dc234f796cb2cb677722f36b8622e80b6472db415c5f2c2de'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
