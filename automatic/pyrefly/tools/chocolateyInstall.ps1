$ErrorActionPreference = 'Stop'

# The zip holds only pyrefly.exe, which choco shims onto PATH.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/pyrefly-org/pyrefly/releases/download/1.5.2/pyrefly-windows-x86_64.zip'
  checksum64     = '89a8816de74b3743d179b6ee903647a889de282484d418aa9775d5814fd1f47c'
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path -Parent $MyInvocation.MyCommand.Definition
}

Install-ChocolateyZipPackage @packageArgs
