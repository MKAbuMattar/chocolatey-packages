$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.51.1/Open.PDF.Studio_2026.51.1_x64-setup.exe'
  checksum64     = '8e858baf3c9e3605c1ec2200e8bc38a4ef0eee8bb280ab9b4c46b900849ad98c'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
