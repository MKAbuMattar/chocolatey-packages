$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

# FieldCraft ships only a portable zip for Windows.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/tangency-labs/fieldcraft/releases/download/v0.9.1/fieldcraft-0.9.1-windows-x64.zip'
  checksum64     = '00b3586848be024a318bfd1b560a3f697274a3eb29eb0fdd9dd46b517353da12'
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
