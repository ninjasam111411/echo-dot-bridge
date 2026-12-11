# echo-dot-bridge

Make your Windows PC talk through an **Amazon Echo Dot** — no cloud, no
Alexa skill, no account linking. Pair the Dot as a plain Bluetooth
speaker and let any script, build step, or scheduled task speak through
it ("Build finished", "Server is down", "Good morning").

It's a tiny, honest bridge: Windows' built-in text-to-speech out → the
Dot's speaker in, over Bluetooth.

## Why

An Echo Dot is cheap and has a decent speaker. Over Bluetooth it's just
an audio sink, so you don't need to jailbreak it or touch Amazon's
software to use it as your PC's voice. (Newer Dots, including the 3rd-gen
**Clock** model, have no public jailbreak anyway — see
[Notes](#notes-on-rooting).)

## Setup (one time)

1. Put the Dot in pairing mode: say **"Alexa, pair"**, or hold the
   **Action button** (single dot, on top) ~8 seconds until the ring
   turns **orange**.
2. On the PC: **Settings → Bluetooth & devices → Add device → Bluetooth**,
   pick **Echo Dot-XXXX**.
3. Windows usually makes it the default output automatically. If not:
   **Settings → System → Sound → Output** and select the Dot.

## Use

- **Test it:** double-click `test-hello.bat`. The Dot should speak.
- **Say something:** double-click `say-to-dot.bat`, type a line, press Enter.
- **From your own script:**
  ```
  powershell -ExecutionPolicy Bypass -File dot-say.ps1 -Message "Deploy done"
  ```
- **Wire it to an event:** see `announce.ps1` for a copy-paste pattern.

## Terminal command

Want `dot-say` available from any terminal (CMD or PowerShell), anywhere?

1. Double-click **`install-path.bat`** once (adds this folder to your PATH).
2. Open a **new** terminal and run:
   ```
   dot-say Hello from the terminal
   dot-say "Backup finished"
   ```
   The Dot speaks whatever you type.

## Files

| File | What it does |
|------|--------------|
| `dot-say.ps1`    | The bridge. Speaks text out the default playback device. |
| `test-hello.bat` | Double-click to hear a test line (no typing). |
| `say-to-dot.bat` | Double-click, type a line, hear it on the Dot. |
| `announce.ps1`   | Example of calling the bridge from your own scripts. |

## How it works

`dot-say.ps1` uses .NET's `System.Speech.Synthesis` (built into
Windows) to render speech and play it to the **current default output
device**. Once the Dot is your default device, speech lands on the Dot.
Nothing is sent *to* the Dot as a command — to the Dot it's just audio
over Bluetooth, exactly like music from a phone.

## Advanced: control Alexa itself (PC → Alexa)

The audio bridge above just feeds the Dot sound. If you want to *command the
Dot* from your PC — make it **speak**, set **volume**, start a **timer** (which
shows on the LED clock), or run any spoken command — see the
[`alexa/`](alexa/) folder. That path uses Amazon's unofficial Alexa API and a
one-time Amazon login (done in your browser; your password stays local). Read
`alexa/README.md` first — it has caveats.

## Roadmap

- Target the Dot directly without changing your default device
  (via the `AudioDeviceCmdlets` PowerShell module).
- Play arbitrary `.wav`/`.mp3` files, not just speech.
- Auto-reconnect the Dot when it drops.

## Notes on rooting

This project does **not** root or modify the Dot — it uses it as a
normal Bluetooth speaker, which is fully supported and reversible.

For reference: older Echo hardware (e.g. the **2nd-gen Dot**, 2016) can
be rooted over USB, and some older models have custom LineageOS ROMs.
The **3rd-gen Dot with Clock** has no known public jailbreak. Whichever
you have, Bluetooth audio works the same.

## License

MIT — see `LICENSE`.
