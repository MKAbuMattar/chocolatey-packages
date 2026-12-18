$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/inkeep/open-knowledge/releases/download/v1.0.0/OpenKnowledge-Setup-x64.exe'
  checksum64     = '79fb6fcd80c7737ba4b53cfbbe96d4eb44c57d40841331a5c68a37e0527f9087'
  checksumType64 = 'sha256'
  softwareName   = 'OpenKnowledge*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
