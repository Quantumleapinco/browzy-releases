# Installs the latest Browzy for this user. No administrator rights needed.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$base = 'https://github.com/Quantumleapinco/browzy-releases/releases/latest/download'
$setup = Join-Path $env:TEMP 'BrowzySetup.exe'
$web = New-Object Net.WebClient
$latest = $web.DownloadString("$base/latest.json") | ConvertFrom-Json
$web.DownloadFile("$base/BrowzySetup.exe", $setup)
if ((Get-FileHash $setup -Algorithm SHA256).Hash -ne $latest.sha256) { throw 'The download is damaged.' }
$run = Start-Process $setup '--install', '--quiet' -PassThru
$run.WaitForExit()
if ($run.ExitCode -ne 0) { throw 'Installation failed.' }
Remove-Item $setup
Write-Host "Browzy $($latest.version) installed."
