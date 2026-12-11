$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/kortix-ai/CompanyOS/releases/download/v0.18.7/Kortix-Setup-0.18.7.exe'
  checksum64     = 'bc4d83dc6e2842d796a7b4d8e056d43103d0deff798ba1967eccdce3ad5afc42'
  checksumType64 = 'sha256'
  softwareName   = 'Kortix*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
