$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.52.2/Open.PDF.Studio_2026.52.2_x64-setup.exe'
  checksum64     = 'a55b2847abdafd0cfd676db3989b78e4541feb8bbc6a57e053133759ec97a431'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
