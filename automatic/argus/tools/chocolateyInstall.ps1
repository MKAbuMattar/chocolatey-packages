$ErrorActionPreference = 'Stop'

# A cargo-packager NSIS installer, so /S. It asks for administrator rights and
# installs for all users.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/Ray-lea/Argus/releases/download/v0.10.0/Argus_0.10.0_x64-setup.exe'
  checksum64     = '872e909567c4fe0d533a418aaf01860f4d293fd4fda1b6b18d30473e6765a82d'
  checksumType64 = 'sha256'
  softwareName   = 'Argus'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
