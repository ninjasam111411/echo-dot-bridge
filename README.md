# echo-dot-bridge

Turn an **Amazon Echo Dot** into your PC's voice and speaker — over **Bluetooth
only**, with **no Alexa account, no login, no cloud**. Pair the Dot as a plain
Bluetooth speaker and your PC can speak through it, play audio through it, and
set its volume.

## Why

Over Bluetooth, an Echo Dot is just an audio sink (plus AVRCP for volume). You
don't need to jailbreak it or sign into anything to use it as a PC speaker you
can script. Everything here is local.

## Setup (one time)

1. Put the Dot in pairing mode: say **"Alexa, pair"**, or hold the **Action
   button** (single dot on top) ~8 seconds until the ring turns **orange**.
2. PC: **Settings → Bluetooth & devices → Add device → Bluetooth**, pick
   **Echo Dot-XXXX**.
3. Windows usually makes it the default output. If not: **Settings → System →
   Sound → Output** → select the Dot.
4. (Optional) Double-click **`install-path.bat`** once to use the commands from
   any terminal, anywhere.

## Commands

From any terminal (after `install-path.bat`):

```
dot-say Hello, this is the PC talking
dot-play "C:\Music\song.mp3"
dot-vol 40
```

| Command | Does |
|---------|------|
| `dot-say <text>`   | Speak text through the Dot (Windows TTS). |
| `dot-play <file>`  | Play a wav/mp3/wma file through the Dot. |
| `dot-vol <0-100>`  | Set the Dot's volume (sent over Bluetooth/AVRCP). |

Prefer clicking? `test-hello.bat` (speak test), `say-to-dot.bat` (type a line),
`test-sound.bat` (play a Windows sound). `announce.ps1` shows how to call the
bridge from your own scripts, builds, or scheduled tasks.

## How it works

Everything plays to the **current default output device**. Once the Dot is your
default, speech and audio land on the Dot over Bluetooth. Nothing is sent *to*
the Dot as a command except AVRCP volume — to the Dot it's just audio, exactly
like music from a phone. Your PC does all the thinking; the Dot is the mouth.

## What Bluetooth can't do (honest limits)

- **No custom text on the LED clock display.** That display is driven only by
  Amazon's firmware/cloud; there's no Bluetooth channel to it. Custom text is
  only possible via a cloud Alexa *skill* (voice-triggered), which needs an
  Amazon account.
- **No "control Alexa"** (announcements, routines, timers *from the PC*).
  Those also require Amazon's cloud and a login. This project is deliberately
  login-free, so they're out of scope.

If you ever want those, they're a different, cloud-based project.

## Rooting / custom firmware (research)

Want to actually replace the firmware and run your own software? That's a
hardware project (open the case, solder, real brick risk) and there's no
published exploit for the 3rd-gen-with-clock yet. The full writeup — how your
MT8516 chip compares to the already-cracked models, the MediaTek BootROM
exploit, the step-by-step, and the one diagnostic that tells you if yours is
crackable — is in [`rooting/ROOTING.md`](rooting/ROOTING.md).

## Notes on rooting

This project does **not** root or modify the Dot — it uses it as a normal
Bluetooth speaker, which is supported and reversible. Older Echo hardware
(e.g. the 2nd-gen Dot, 2016) can be rooted over USB; the 3rd-gen Dot with Clock
has no known public jailbreak. Either way, Bluetooth audio works the same.

## License

MIT — see `LICENSE`.
