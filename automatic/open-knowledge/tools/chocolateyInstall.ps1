$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/inkeep/open-knowledge/releases/download/v1.3.5/OpenKnowledge-Setup-x64.exe'
  checksum64     = 'd3474b6cb30f17ec1483ca7f7554d8c792b3549e78ed7227adcdf79c9be614c6'
  checksumType64 = 'sha256'
  softwareName   = 'OpenKnowledge*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
