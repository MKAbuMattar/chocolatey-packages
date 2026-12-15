$ErrorActionPreference = 'Stop'

# Velopack setup: installs per user under %LocalAppData%\rustyfiles and
# registers a QuietUninstallString, so choco's auto uninstaller removes it.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/gelenmedya/rustyfiles/releases/download/v1.2.2/rustyfiles-win-Setup.exe'
  checksum64     = '5d12f9819dbb656915d5dcd049e8496f92ff52c086ec0248dea7a66b075c5d22'
  checksumType64 = 'sha256'
  softwareName   = 'rustyfiles*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
