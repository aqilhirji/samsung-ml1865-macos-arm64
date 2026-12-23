# Samsung ML-1865 Native Apple Silicon (arm64) Driver for macOS

A native Apple Silicon (`arm64`) CUPS printer driver for the **Samsung ML-1865** monochrome laser printer over **USB**, compiled from [OpenPrinting/splix](https://github.com/OpenPrinting/splix) with `libjbig85` statically linked.

## Why Use This Driver?

- **100% Native Apple Silicon (`arm64`)** — Runs natively on M1/M2/M3/M4/M5 Macs without Rosetta 2 or broken legacy Intel (`x86_64`) Samsung CUPS filters.
- **Zero External Dependencies** — `libjbig85` is statically linked into `rastertoqpdl`, so it only links against standard macOS system libraries. No Homebrew, Xcode, or manual compilation required.
- **macOS SIP-Compatible** — Installs cleanly into `/Library/Printers/` rather than SIP-protected `/usr/libexec/cups/filter/`, so you never need to disable System Integrity Protection.
- **Ready-to-Install** — Includes both a double-clickable `.pkg` installer and a simple CLI `install.sh` (with automatic `cupstestppd` validation) plus a clean `uninstall.sh`.
- **Lean & Focused** — Stripped binary, ad-hoc signed, and scoped specifically for USB **Samsung ML-1865** setups.

## Contents

- `package/rastertoqpdl` — Native `arm64` CUPS filter (`Mach-O 64-bit executable arm64`, statically linked with `libjbig85`)
- `package/Samsung-ML-1865.ppd` — CUPS PPD for Samsung ML-1865 (USB)
- `package/install.sh` — CLI installer script
- `package/uninstall.sh` — CLI uninstaller script
- `Samsung-ML1865-AppleSilicon.pkg` — macOS installer package

## Installation

### Option 1: Terminal script (recommended)
```bash
sudo ./package/install.sh
```

### Option 2: `.pkg` installer
```bash
sudo installer -pkg Samsung-ML1865-AppleSilicon.pkg -target /
```

## Setup (USB)

1. Connect your Samsung ML-1865 to your Mac via USB and power it on.
2. Open **System Settings → Printers & Scanners → Add Printer, Scanner, or Fax...**.
3. Select **Samsung ML-1865** (Kind: **USB**).
4. Under **Use:**, click **Select Software...** and choose **Samsung ML-1865, 2.0.0**.
5. Click **Add**.

## Uninstall

```bash
sudo ./package/uninstall.sh
```

## License

Built from [OpenPrinting/splix](https://github.com/OpenPrinting/splix) (GPLv2) and [JBIG-KIT](https://www.cl.cam.ac.uk/~mgk25/jbigkit/) (GPLv2).
