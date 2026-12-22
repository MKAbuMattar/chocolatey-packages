$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.52.1/Open.PDF.Studio_2026.52.1_x64-setup.exe'
  checksum64     = 'f96fdf7162e61342c13040a0d1ea8c284c0d571cc55ab74994ab9b574d62b6fc'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
