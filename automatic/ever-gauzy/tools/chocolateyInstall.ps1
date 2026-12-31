$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ever-co/gauzy-agent/releases/download/v111.355.8/gauzy-agent-x64-111.355.8.exe'
  checksum64     = '10eac38ccf1644d0a4e4e20b978c17913c8fdfa2c40b107c12cf5049d1873768'
  checksumType64 = 'sha256'
  softwareName   = 'Gauzy*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
