$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/Mintplex-Labs/anything-llm/releases/download/v1.20.0/AnythingLLMDesktop.exe'
  checksum64     = '63dad00f576986d5403a3ff5f354192347ecafdbb885e10168e3d8b77c725f55'
  checksumType64 = 'sha256'
  softwareName   = 'AnythingLLM*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
