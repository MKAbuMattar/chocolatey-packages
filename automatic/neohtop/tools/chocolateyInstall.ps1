$ErrorActionPreference = 'Stop'

# A Tauri NSIS installer, so /S. It installs per user, into the account running choco.
# Up to 1.2.0 upstream shipped a portable exe, which this package shimmed instead.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/Abdenasser/neohtop/releases/download/v1.3.0/NeoHtop_1.3.0_x64-setup.exe'
  checksum64     = '1fea282f1bdf0c0397781608ade0c46f823b4d2c5f7176c89f87f44b6bd38638'
  checksumType64 = 'sha256'
  softwareName   = 'NeoHtop*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
