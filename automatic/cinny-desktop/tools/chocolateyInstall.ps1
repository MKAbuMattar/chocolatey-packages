$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/cinnyapp/cinny-desktop/releases/download/v5.0.3/Cinny_desktop-x86_64-no_updater.msi'
  checksum64     = '12895eef96fadc5b4466a56eb1b6e7fd68c6d84a1f21405e61bd19214004ee1f'
  checksumType64 = 'sha256'
  softwareName   = 'Cinny*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
