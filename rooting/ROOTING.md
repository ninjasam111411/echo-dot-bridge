# Rooting / custom firmware on the Echo Dot — research + attempt guide

> ⚠️ This is hardware hacking on a device **you own** (legal). It involves
> **opening the case and soldering**, and carries a real risk of **bricking**
> the Dot. Nothing here is guaranteed on the 3rd-gen-with-clock model.

## Your device vs. the ones that are cracked

| | Your Dot | Cracked cousins |
|---|---|---|
| Model | Echo Dot **3rd gen with Clock** | Echo Dot **2nd gen** (2016), Echo Spot / Show 5 1st gen |
| Chip (SoC) | MediaTek **MT8516** | 2nd-gen Dot: MediaTek **MT8163** |
| OS | Fire OS (Android 7.1.2) | Fire OS (Android) |
| Public exploit? | **None published** | **Yes** — `amonet` (2nd-gen Dot), `amonet fastbrick` (Spot/Show 5) |
| Connection | internal USB test points (solder) | 2nd-gen Dot: micro-USB, no solder |

**The core difference:** the 2nd-gen Dot uses the **MT8163**, the same chip as
the Fire HD 8 (2018), which was broken with the `amonet` MediaTek BootROM
exploit — so people ported it straight over. Your 3rd-gen uses the **MT8516**.
Nobody has published a working port for it.

## Why it still *might* be possible

The attack is a **MediaTek BootROM exploit**. The BootROM is burned into the
chip (mask ROM) and is the root of trust. The known glitch/exploit lets you run
unsigned code, which defeats secure boot entirely — and because it's in mask
ROM, **MediaTek can't patch it in the field**. Many MediaTek chips share the
same BootROM-to-preloader flow, so the MT8516 is *likely* reachable in
principle.

## Why it still *might not*

Amazon can switch on protections per-device via **eFuses**:
- **Secure boot** (signature check on the preloader)
- **SLA** (Serial Link Authorization)
- **DAA** (Download Agent Authorization)

If SLA/DAA are enabled, the easy software exploit (`mtkclient` / `amonet`) is
blocked, and you'd need **hardware voltage-glitching** — a whole other level
(custom board, precise timing). The 2nd-gen Dot had these *off*. Whether the
3rd-gen has them *on* is the unknown — **and we can read it directly** (step 6).

## The procedure

### What you need
- Fine-tip **soldering iron**, thin wires, flux
- A **USB cable** you can cut (USB-A to spare end)
- A **Windows or Linux PC** (you've got Windows)
- **mtkclient** (installed by `setup-mtkclient.bat`)
- **UsbDk** USB driver for Windows (mtkclient tells you; one installer)

### Steps
1. **Open it.** Warm the rubber base with a hairdryer/heat gun, pry off the
   bottom, remove screws, separate the boards. (iFixit has a 3rd-gen teardown.)
2. **Find the USB test points.** The internal USB data lines (D+, D-, GND, and
   5V) are on labeled test points — brianDorey's teardown mapped them. You only
   need **D+, D-, GND** for data (power the Dot normally).
3. **Solder** D+, D-, GND to your cut USB cable (green=D+, white=D-, black=GND
   on a standard cable); leave red (5V) off — the Dot powers itself.
4. **Install the tool:** double-click `setup-mtkclient.bat`, then install
   **UsbDk** when prompted (link printed by the script).
5. **Enter BootROM/preloader mode:** power the Dot off, plug the USB into the
   PC, power on (some chips need a test point shorted to GND on boot — noted in
   mtkclient docs if plain connect doesn't enumerate).
6. **READ THE CHIP (go / no-go):** double-click `check-device.bat`. It prints:
   - `Secure boot: True/False`
   - `Serial link authorization (SLA): True/False`
   - `Download agent authorization (DAA): True/False`
   **This is the moment of truth.** SLA/DAA **False** → the software exploit
   works, continue. **True** → software path blocked (hardware glitching only).
7. **Dump first (always):** `mtk rf flash_backup.bin` — a full backup so you
   can restore if things go wrong.
8. **Flash:** write a patched preloader / custom image with
   `mtk w <partition> <file>`. For a first win, people dump + patch the
   little-kernel to boot unsigned, or push a patched preloader (tethered).

## If your chip is locked (SLA/DAA on)
Don't keep hammering the software exploit — it won't budge. Options:
- The honest one: get a **2nd-gen Dot** or **Echo Spot** where it's solved.
- The hard one: MediaTek BootROM **voltage glitching** (NCC Group's method) —
  serious hardware project.

## Credits / sources to read before you start
- `mtkclient` (bkerler) — the flashing/exploit tool
- `amonet` (xyzz; R0rt1z2; Dragon863's amonet-echo for the 2nd-gen "biscuit")
- `EchoCLI` (Dragon863) — one-stop 2nd-gen Dot rooter
- brianDorey.com — 3rd-gen Dot teardown + test-point mapping
- NCC Group "There's a hole in your SoC" — the BootROM glitch paper
