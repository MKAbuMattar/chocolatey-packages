$ErrorActionPreference = 'Stop'

# The zip holds only kiorg.exe, a GUI app, which choco shims onto PATH.
$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/houqp/kiorg/releases/download/v1.7.2/kiorg-v1.7.2-x86_64-windows.zip'
  checksum64     = 'f9557df6ed05043ff2410a1653257641357d0e0e821ca967c78d7fcec067fb68'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs

# A GUI app, so the shim must not wait for it to exit.
New-Item (Join-Path $toolsPath 'kiorg.exe.gui') -ItemType File -Force | Out-Null
