$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.52.6/Open.PDF.Studio_2026.52.6_x64-setup.exe'
  checksum64     = '9f57b95e5378d65d4a40bfb195f1ed31a73d3414331af9773a51eb5cd0bab52b'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
