$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/inkeep/open-knowledge/releases/download/v1.3.1/OpenKnowledge-Setup-x64.exe'
  checksum64     = '77e6225eb119a8886751c0c1bff7d003f6e7157c2a71c9de69acaf60c4f97a34'
  checksumType64 = 'sha256'
  softwareName   = 'OpenKnowledge*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
