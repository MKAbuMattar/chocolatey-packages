$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/apache/arrow/releases/download/apache-arrow-27.0.0/Apache-Arrow-Flight-SQL-ODBC-27.0.0-win64.msi'
  checksum64     = 'aa2b423cd5b0af5c08f82d53424059d6b89876556af902a8bafd8f505b06e078'
  checksumType64 = 'sha256'
  softwareName   = 'Apache Arrow Flight SQL ODBC*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
