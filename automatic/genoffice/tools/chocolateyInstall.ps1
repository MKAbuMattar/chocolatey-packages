$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/genspark-ai/genoffice/releases/download/v0.15.1296/GenOfficeSetup-v0.15.1296-x64.exe'
  checksum64     = 'a0b8e1491a270e8b057992264806f6d12ad174ec35ee6dc350c8fce442a055c3'
  checksumType64 = 'sha256'
  softwareName   = 'GenOffice*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
