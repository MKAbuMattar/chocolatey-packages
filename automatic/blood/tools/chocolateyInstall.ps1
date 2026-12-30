$ErrorActionPreference = 'Stop'

# The zip holds bin\blood.exe and bin\bdev.exe beside share\blood, the standard library
# they find relative to themselves, so unpack it whole and let choco shim the two exes.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-windows-x86_64.zip'
  checksum64     = '096ab95093b94792736121437f43f5eed7a240d14030196c126db79dd1f6aa0b'
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path -Parent $MyInvocation.MyCommand.Definition
}

Install-ChocolateyZipPackage @packageArgs
