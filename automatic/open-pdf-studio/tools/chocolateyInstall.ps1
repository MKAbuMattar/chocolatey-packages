$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OpenAEC-Foundation/open-pdf-studio/releases/download/v2026.49.1/Open.PDF.Studio_2026.49.1_x64-setup.exe'
  checksum64     = '28f6a47316ba95d59e0eabc716ef97ed8eb0e2ad87720712224586c35cd68eac'
  checksumType64 = 'sha256'
  softwareName   = 'Open PDF Studio*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
