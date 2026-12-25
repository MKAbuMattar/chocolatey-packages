$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/inkeep/open-knowledge/releases/download/v1.3.2/OpenKnowledge-Setup-x64.exe'
  checksum64     = 'd60cd8bc9698dbee3bab5ff416eada2ac9f785ac7c1a404cb19fc5b4e5e2e96c'
  checksumType64 = 'sha256'
  softwareName   = 'OpenKnowledge*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
