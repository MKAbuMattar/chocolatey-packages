$ErrorActionPreference = 'Stop'

# The installer aborts with exit code 1 below Windows 11, so say why up front.
$build = [int](Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').CurrentBuildNumber
if ($build -lt 22000) {
  throw "Nod needs Windows 11 (build 22000 or later); this is build $build."
}

# A custom NSIS installer, so /S. It installs per user, into the account running choco,
# and needs Windows 11. The agent runtime (about 1.3 GB) is not bundled: Nod downloads
# it on first local setup.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/n8n-io/nod/releases/download/nod-v0.11.4/nod-Setup-x64.exe'
  checksum64     = '053ccd3f9958c657e5382a56dffa2fa9ae2bc22d55bbef2989b246255996ccf7'
  checksumType64 = 'sha256'
  softwareName   = 'Nod'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
