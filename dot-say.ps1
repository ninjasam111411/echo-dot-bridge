<#
  dot-say.ps1  --  PC-to-Echo-Dot bridge
  Speaks text out of the current default Windows playback device.
  Pair your Echo Dot as a Bluetooth speaker and set it as the default
  output device, and this talks through it.

  Usage:
    powershell -ExecutionPolicy Bypass -File dot-say.ps1 -Message "Build finished"
    powershell -ExecutionPolicy Bypass -File dot-say.ps1 "Server is down"

  Options:
    -Message <text>   What to say. Defaults to a hello.
    -Rate <-10..10>   Speaking speed. Default 0.
    -Volume <0..100>  Speaking volume. Default 100.
#>
param(
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]] $Message,
  [int] $Rate = 0,
  [int] $Volume = 100
)

$text = if ($Message) { $Message -join ' ' } else {
  'Hello from the lab. This is your P C talking through the Echo Dot.'
}

Add-Type -AssemblyName System.Speech
$speak = New-Object System.Speech.Synthesis.SpeechSynthesizer
$speak.Rate   = $Rate
$speak.Volume = $Volume
$speak.Speak($text)
$speak.Dispose()
