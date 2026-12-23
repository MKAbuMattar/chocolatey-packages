$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.52.3/Open.PDF.Studio_2026.52.3_x64-setup.exe'
  checksum64     = '614e37843253ae64781e3db4b6d8be0a896f03cdf83dc19cc12ecfd4e85eb1cd'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
