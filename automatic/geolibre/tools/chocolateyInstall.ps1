$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/opengeos/GeoLibre/releases/download/v3.17.0/GeoLibre.Desktop_3.17.0_x64_en-US.msi'
  checksum64     = '51b31f326f4adae6dfb98d3e40c20924d701547d0fd285cf4a08fba85ea31e1c'
  checksumType64 = 'sha256'
  softwareName   = 'GeoLibre*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
