$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/different-ai/openwork/releases/download/v0.18.83/openwork-win-x64-0.18.83.exe'
  checksum64     = '40c6fe9027c5093289dbda06dbc5ce8b515bf0f1c3fbf554779c0a6e5be8abc5'
  checksumType64 = 'sha256'
  softwareName   = 'Openwork*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
