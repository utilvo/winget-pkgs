$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'Utilvo Edge Shield*'
  fileType       = 'EXE'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $uninstallString = "$($_.UninstallString)"
    if ($uninstallString -match '^"([^"]+)"\s*(.*)$') {
      $packageArgs['file'] = $Matches[1]
      $extraArgs = $Matches[2].Trim()
      if ($extraArgs) {
        $packageArgs['silentArgs'] = "$extraArgs /S"
      }
    } else {
      $packageArgs['file'] = $uninstallString.Trim('"')
    }
    Uninstall-ChocolateyPackage @packageArgs
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$($packageArgs.packageName) has already been uninstalled by other means."
} elseif ($key.Count -gt 1) {
  Write-Warning "$($key.Count) matches found! Preventing accidental data loss."
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
