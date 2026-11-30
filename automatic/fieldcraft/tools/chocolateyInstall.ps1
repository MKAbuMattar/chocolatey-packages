$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

# FieldCraft ships only a portable zip for Windows.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/tangency-labs/fieldcraft/releases/download/v0.9.0/fieldcraft-0.9.0-windows-x64.zip'
  checksum64     = 'ed3737a5dcc7da93fd9f20b8ce13ede27770d6d328d2091c1ea3731aa6b4942d'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs

Get-ChildItem -Path $toolsPath -Recurse -Include *.exe | ForEach-Object {
  New-Item -Path "$($_.FullName).ignore" -ItemType File -Force | Out-Null
}
$app = (Get-ChildItem -Path $toolsPath -Recurse -Filter 'fieldcraft.exe' | Select-Object -First 1).FullName
$cli = (Get-ChildItem -Path $toolsPath -Recurse -Filter 'fieldcraft-cli.exe' | Select-Object -First 1).FullName
Install-BinFile -Name 'fieldcraft' -Path $app -UseStart
Install-BinFile -Name 'fieldcraft-cli' -Path $cli

$shortcut = Join-Path ([Environment]::GetFolderPath('CommonPrograms')) 'FieldCraft.lnk'
Install-ChocolateyShortcut -ShortcutFilePath $shortcut -TargetPath $app -WorkingDirectory (Split-Path $app)
