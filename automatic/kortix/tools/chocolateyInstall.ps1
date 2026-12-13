$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/kortix-ai/CompanyOS/releases/download/v0.18.8/Kortix-Setup-0.18.8.exe'
  checksum64     = '5b8860ed1c26e8be4d9a5d995b60fe15e20466f8c0aafbe33ee39072476ebf29'
  checksumType64 = 'sha256'
  softwareName   = 'Kortix*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
