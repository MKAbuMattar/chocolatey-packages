$ErrorActionPreference = 'Stop'

# The zip holds only kiorg.exe, a GUI app, which choco shims onto PATH.
$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/houqp/kiorg/releases/download/v1.7.3/kiorg-v1.7.3-x86_64-windows.zip'
  checksum64     = '85704e57378d434fc473e5e065d982ff2ce55ebf710b18fdcd4a3270c4521870'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs

# A GUI app, so the shim must not wait for it to exit.
New-Item (Join-Path $toolsPath 'kiorg.exe.gui') -ItemType File -Force | Out-Null
