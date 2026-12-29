$ErrorActionPreference = 'Stop'

# The NSIS entry sets no QuietUninstallString, so choco's automatic uninstaller
# would skip it. Run its uninstaller directly. The exact name keeps other
# products called Argus-something out of it.
[array]$keys = Get-UninstallRegistryKey -SoftwareName 'Argus'
if ($keys.Count -eq 0) {
  Write-Warning 'Argus is not installed; nothing to uninstall.'
  return
}
if ($keys.Count -gt 1) {
  Write-Warning "$($keys.Count) entries match Argus; uninstalling none rather than guess."
  return
}

$uninstaller = $keys[0].UninstallString -replace '"', ''
Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName -FileType 'EXE' `
  -SilentArgs '/S' -File $uninstaller -ValidExitCodes @(0)

# An NSIS uninstaller copies itself to TEMP and returns at once, so the removal is
# still running here. Wait for its entry to go, so the uninstall is done when choco
# says so.
for ($i = 0; $i -lt 120 -and (Get-UninstallRegistryKey -SoftwareName 'Argus'); $i++) { Start-Sleep 1 }
if (Get-UninstallRegistryKey -SoftwareName 'Argus') {
  throw 'Argus is still installed after its uninstaller ran.'
}
