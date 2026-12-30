$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/eneskirca/nodeterm/releases/download/v0.5.5/nodeterm-Setup-0.5.5.exe'
  checksum64     = 'b0fefc418c4e6c722f2f2db1c9e7ff2a30a33299e4b9c5127bbd10115b1e6aad'
  checksumType64 = 'sha256'
  softwareName   = 'NodeTerm*'
  silentArgs     = '/S'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
