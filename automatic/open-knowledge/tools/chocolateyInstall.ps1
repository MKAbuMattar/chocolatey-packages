$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/inkeep/open-knowledge/releases/download/v1.1.0/OpenKnowledge-Setup-x64.exe'
  checksum64     = '2db28b0cd9961e8e2705ab44ec5f212119ac4ab74289ae3fc9fb46c59a000e3e'
  checksumType64 = 'sha256'
  softwareName   = 'OpenKnowledge*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
