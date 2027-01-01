$ErrorActionPreference = 'Stop'

# The zip holds bin\blood.exe and bin\bdev.exe beside share\blood, the standard library
# they find relative to themselves, so unpack it whole and let choco shim the two exes.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-windows-x86_64.zip'
  checksum64     = 'cd2afe5aeeb4a63d72cf7800b27bb349a99b069ddbae7592852778dbf9fddbec'
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path -Parent $MyInvocation.MyCommand.Definition
}

Install-ChocolateyZipPackage @packageArgs
