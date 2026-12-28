$ErrorActionPreference = 'Stop'

# Velopack setup: installs per user under %LocalAppData%\rustyfiles and
# registers a QuietUninstallString, so choco's auto uninstaller removes it.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/gelenmedya/rustyfiles/releases/download/v1.3.5/rustyfiles-win-Setup.exe'
  checksum64     = 'a5d15f64d6b2fc692d145aa2e6d9f44713c93ccb385b381b142581f406d195a9'
  checksumType64 = 'sha256'
  softwareName   = 'rustyfiles*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
