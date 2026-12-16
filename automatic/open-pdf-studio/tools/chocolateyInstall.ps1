$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.51.4/Open.PDF.Studio_2026.51.4_x64-setup.exe'
  checksum64     = '08dcabc87cb5f868836c546fd2e3d1c7d53f9ae8139727070b2c5ea8f4e3855a'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
