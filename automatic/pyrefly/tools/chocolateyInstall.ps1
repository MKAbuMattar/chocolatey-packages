$ErrorActionPreference = 'Stop'

# The zip holds only pyrefly.exe, which choco shims onto PATH.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/pyrefly-org/pyrefly/releases/download/1.5.1/pyrefly-windows-x86_64.zip'
  checksum64     = 'fd65c5e0d08144ce6860ae5396b69445e6d9775064103db33222ecec5b5cea38'
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path -Parent $MyInvocation.MyCommand.Definition
}

Install-ChocolateyZipPackage @packageArgs
