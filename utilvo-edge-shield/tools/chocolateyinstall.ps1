$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'EXE'
  url64bit       = 'https://utilvo.com/downloads/Utilvo-Edge-Shield-Setup-2.4.0.exe'
  softwareName   = 'Utilvo Edge Shield*'
  checksum64     = 'B89DEFEC31E4AFFB8E708ABDD1CBE485734C448425D7B9D80F6B96C702FBD9EC'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
