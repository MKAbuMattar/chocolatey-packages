$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.49.2/Open.PDF.Studio_2026.49.2_x64-setup.exe'
  checksum64     = '568e58ff16939fd65a2ce54cb34754dbdf160162d35f9b5ece6e2f6a55ed49f7'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
