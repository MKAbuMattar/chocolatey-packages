$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/dont-be-evil-company/p2p.kiwi/releases/download/v4.3.0/p2p-kiwi-setup_x64.exe'
  checksum64     = 'ab526f84d5d2aab0e90e6efb84a65ad9fa118bb5cbedaaaabb4999129d3994b7'
  checksumType64 = 'sha256'
  softwareName   = 'p2p.kiwi*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
