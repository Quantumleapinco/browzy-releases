# Installs the latest Browzy for this user. No administrator rights needed.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$base = 'https://github.com/Quantumleapinco/browzy-releases/releases/latest/download'
$setup = Join-Path $env:TEMP 'BrowzySetup.exe'
$web = New-Object Net.WebClient
$latest = $web.DownloadString("$base/latest.json") | ConvertFrom-Json
try {
    $web.DownloadFile("$base/BrowzySetup.exe", $setup)
    if ((Get-FileHash $setup -Algorithm SHA256).Hash -ne $latest.sha256) { throw 'The download is damaged. Run the command again.' }
    $run = Start-Process $setup '--install', '--quiet' -Wait -PassThru
    if ($run.ExitCode -ne 0) { throw 'Installation failed. Close Browzy if it is open and run the command again.' }
} finally {
    Remove-Item $setup -ErrorAction SilentlyContinue
}
Write-Host "Browzy $($latest.version) installed."
