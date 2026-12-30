$ErrorActionPreference = 'Stop'

# A cargo-packager NSIS installer, so /S. It asks for administrator rights and
# installs for all users.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/Ray-lea/Argus/releases/download/v0.10.1/Argus_0.10.1_x64-setup.exe'
  checksum64     = '75dc50e62fdb42a61d3b2735caf287b6d0471d2808c7ab59b6f6a62bfabef384'
  checksumType64 = 'sha256'
  softwareName   = 'Argus'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
