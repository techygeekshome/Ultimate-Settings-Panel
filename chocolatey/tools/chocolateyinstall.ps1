$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# USP 8.0 ships as a portable zip - no installer. Chocolatey unpacks it into the package's
# tools folder and auto-shims the executable, so it can be launched from any terminal.
$packageArgs = @{
  packageName    = 'ultimate-settings-panel'
  unzipLocation  = $toolsDir
  url            = 'https://github.com/techygeekshome/Ultimate-Settings-Panel/releases/download/v8.1.0/Ultimate-Settings-Panel.zip'
  checksum       = 'd45f242b683c0ea358e9c9468b045369b96c9246bb1e552efe3e0fb2387284b6'
  checksumType   = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs

# The shipped filename contains spaces, which makes for an awkward shim to type. Give it a
# short alias as well, so `usp` works from any terminal.
$exe = Join-Path $toolsDir 'Ultimate Settings Panel.exe'
if (Test-Path $exe) {
  Install-BinFile -Name 'usp' -Path $exe
} else {
  throw "Expected 'Ultimate Settings Panel.exe' inside the archive but it was not found."
}
