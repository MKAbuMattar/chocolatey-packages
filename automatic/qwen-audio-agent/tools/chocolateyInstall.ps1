$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/QwenAudio/qwen-audio-agent/releases/download/v2.2.0/qwen-audio-agent-2.2.0-win-x64.exe'
  checksum64     = 'e5d254891d0d12a0a9e1959f59f72c97c6ce5cd9d9bd84fd67e7038039cdab1c'
  checksumType64 = 'sha256'
  softwareName   = 'Qwen Audio Agent*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
