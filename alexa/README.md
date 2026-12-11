# alexa-control — control your Echo from the PC

This is a **separate, more advanced** track from the audio bridge. Instead of
feeding the Dot audio over Bluetooth, this *commands Alexa itself* from your PC:
make the Dot **speak**, set **volume**, start a **timer** (shows on the LED
clock), play audio, or run any spoken command.

## ⚠️ Read first

- It uses **Amazon's private/unofficial Alexa API** (the same method Home
  Assistant's Alexa Media Player uses). Not an official API — it can break when
  Amazon changes things, and it's technically against Amazon's terms of service.
- It needs a **one-time Amazon login**, done by you in your browser through a
  local page. Your password stays on your PC.
- Requires **Node.js** (you already have npm) and runs on your own machine.

## Setup

1. **`setup.bat`** — double-click once. Installs the dependency (`alexa-remote2`).
2. **`alexa-login.bat`** — double-click. It opens a local page at
   `http://127.0.0.1:3456/`. Open that in your browser, sign in to the Amazon
   account your Dot is on. When it says *SUCCESS*, close the window.
3. **`alexa-devices.bat`** — double-click to see your device names. If the Dot
   isn't auto-detected, set its name:  `setx ALEXA_DEVICE "Echo Dot"` (then open
   a new terminal).

## Use (from any terminal)

```
alexa-say Hello, this is Alexa speaking from the PC
alexa-cmd set a timer for 2 minutes      REM  <- countdown shows on the LED
alexa-cmd set volume to 4
alexa-cmd what's the weather
```

- `alexa-say <text>` — Alexa speaks your text on the Dot.
- `alexa-cmd <spoken command>` — sends anything you'd normally say out loud.

> To make these work from any folder, run `..\install-path.bat` style PATH add,
> or call them with their full path. (The audio bridge's `dot-say` is separate.)

## The LED angle

The clock display can't take arbitrary text from here, but **timers and alarms
render on it**. `alexa-cmd set a timer for 5 minutes` starts a countdown you'll
see on the LED — driven from your PC. For true custom text you'd need a custom
Alexa **skill** (APL-T), which is voice-triggered and cloud-hosted.

## If login fails

Amazon sometimes shows a captcha or 2FA step — complete it in the same browser
page. If the token later expires, just run `alexa-login.bat` again.
