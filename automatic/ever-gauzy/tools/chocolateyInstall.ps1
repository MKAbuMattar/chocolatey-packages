$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ever-co/gauzy-agent/releases/download/v111.332.2/gauzy-agent-x64-111.332.2.exe'
  checksum64     = '57c4ba2b7eb11414e5ba2e6db7b96df2b53db25d78c45e9225043801ecc6bcee'
  checksumType64 = 'sha256'
  softwareName   = 'Gauzy*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
