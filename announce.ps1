<#
  announce.ps1  --  example of wiring the bridge to an event.
  Call dot-say.ps1 from any script, scheduled task, or build step
  to make the Dot speak. Edit the lines below to taste.
#>
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$say  = Join-Path $here 'dot-say.ps1'

function Say([string]$text) {
  powershell -NoProfile -ExecutionPolicy Bypass -File $say -Message $text
}

# Examples -------------------------------------------------
Say "Good morning. The lab is online."
# Say "Backup finished at $(Get-Date -Format 'h:mm tt')."
# if ($LASTEXITCODE -ne 0) { Say "Warning. The last job failed." }
