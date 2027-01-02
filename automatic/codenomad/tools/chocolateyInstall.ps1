$ErrorActionPreference = 'Stop'

# CodeNomad's own Rust setup: it installs per user under %LocalAppData%\Programs\CodeNomad
# and registers a QuietUninstallString, so choco's auto uninstaller removes it. Up to
# 1.3.0 upstream shipped an Electron zip, which this package unpacked and shimmed.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/NeuralNomadsAI/CodeNomad/releases/download/v2.2.0/CodeNomad-windows-x64-2.2.0-setup.exe'
  checksum64     = 'a836de3f25576eaef41e338b7aef125d1838aec6826f4eeeb33c38211e7a01fb'
  checksumType64 = 'sha256'
  softwareName   = 'CodeNomad*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
