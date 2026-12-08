$ErrorActionPreference = 'Stop'

# The zip holds only pyrefly.exe, which choco shims onto PATH.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/pyrefly-org/pyrefly/releases/download/1.5.3/pyrefly-windows-x86_64.zip'
  checksum64     = '79500236ecce3e7100c6a5aa17a657f97e584b02393edce4b7d4a502f9692d85'
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path -Parent $MyInvocation.MyCommand.Definition
}

Install-ChocolateyZipPackage @packageArgs
