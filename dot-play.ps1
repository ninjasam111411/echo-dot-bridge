<#
  dot-play.ps1 -- play an audio file (wav/mp3/wma) through the default
  output device (your Echo Dot once it's the default). Pure Bluetooth audio.
  Usage:  powershell -ExecutionPolicy Bypass -File dot-play.ps1 -File "song.mp3"
#>
param(
  [Parameter(Mandatory=$true)][string] $File
)
$path = (Resolve-Path -LiteralPath $File).Path
$wmp = New-Object -ComObject WMPlayer.OCX.7
$wmp.settings.autoStart = $true
$wmp.URL = $path
# wait for the media to open
$t = 0
while ($wmp.currentMedia -eq $null -and $t -lt 50) { Start-Sleep -Milliseconds 100; $t++ }
Start-Sleep -Milliseconds 400
$dur = 0.0
try { $dur = [double]$wmp.currentMedia.duration } catch {}
if ($dur -le 0) { $dur = 6 }
Write-Host ("Playing {0} ({1:N0}s) on the Dot..." -f (Split-Path $path -Leaf), $dur)
Start-Sleep -Seconds ([math]::Ceiling($dur) + 1)
$wmp.controls.stop()
