$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ever-co/gauzy-agent/releases/download/v111.331.18/gauzy-agent-x64-111.331.18.exe'
  checksum64     = 'e4bbc60bebc4fc4ba1b0cf063475d5997e3ea9acf37d5ab55b2567dd12b73ad6'
  checksumType64 = 'sha256'
  softwareName   = 'Gauzy*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
