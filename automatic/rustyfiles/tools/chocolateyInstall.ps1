$ErrorActionPreference = 'Stop'

# Velopack setup: installs per user under %LocalAppData%\rustyfiles and
# registers a QuietUninstallString, so choco's auto uninstaller removes it.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/gelenmedya/rustyfiles/releases/download/v1.3.4/rustyfiles-win-Setup.exe'
  checksum64     = '7b60e9d93cbb65c26e411093ea98f3334214f4dd8e1dba09cc8efd677b7600e9'
  checksumType64 = 'sha256'
  softwareName   = 'rustyfiles*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
