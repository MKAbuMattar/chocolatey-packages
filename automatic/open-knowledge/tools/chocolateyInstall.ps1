$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/inkeep/open-knowledge/releases/download/v1.3.3/OpenKnowledge-Setup-x64.exe'
  checksum64     = 'c5bd57dbaaf8fc07eb13ea68323de58b2a8b9f9610c4fed8f0a7a5cd75c4077f'
  checksumType64 = 'sha256'
  softwareName   = 'OpenKnowledge*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
