$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/OrchestratorInc/agent-orchestrator/releases/download/v0.16.0/Agent.Orchestrator.Setup.0.16.0.exe'
  checksum64     = 'c4c64a4b4de8b85052d4a55455199f7ec92b683f5d8618c173a69a6114868eb6'
  checksumType64 = 'sha256'
  softwareName   = 'Agent Orchestrator*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
