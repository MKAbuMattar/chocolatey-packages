$ErrorActionPreference = 'Stop'

# The zip holds bin\blood.exe and bin\bdev.exe beside share\blood, the standard library
# they find relative to themselves, so unpack it whole and let choco shim the two exes.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/anomalyco/blood/releases/download/v0.0.29/blood-0.0.29-windows-x86_64.zip'
  checksum64     = 'd171ec135ccffc0ef69a218c25bcb349578775ad614adc26799cbc832d1388bb'
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path -Parent $MyInvocation.MyCommand.Definition
}

Install-ChocolateyZipPackage @packageArgs
