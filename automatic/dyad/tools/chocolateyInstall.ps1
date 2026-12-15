$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/dyad-sh/dyad/releases/download/v1.26.0/dyad-1.26.0.Setup.exe'
  checksum64     = '5ea5e07d5bd07a76fc52175ec87f366cabcf71eee0e8dbfbcfc67c14365f078f'
  checksumType64 = 'sha256'
  softwareName   = 'Dyad*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
