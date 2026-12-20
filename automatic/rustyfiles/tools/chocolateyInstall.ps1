$ErrorActionPreference = 'Stop'

# Velopack setup: installs per user under %LocalAppData%\rustyfiles and
# registers a QuietUninstallString, so choco's auto uninstaller removes it.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/gelenmedya/rustyfiles/releases/download/v1.3.2/rustyfiles-win-Setup.exe'
  checksum64     = 'f4afef507d106a1b4380ed6b8252e36b002b2aac7be34a85c938ab4148eb7278'
  checksumType64 = 'sha256'
  softwareName   = 'rustyfiles*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
