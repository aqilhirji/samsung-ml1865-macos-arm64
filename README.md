# Samsung ML-1865 Native Apple Silicon (arm64) Driver for macOS

A native Apple Silicon (`arm64`) CUPS printer driver for the **Samsung ML-1865** monochrome laser printer over **USB**, compiled from [OpenPrinting/splix](https://github.com/OpenPrinting/splix) with `libjbig85` statically linked (zero external runtime dependencies).

Installs into `/Library/Printers/` so it works cleanly with macOS System Integrity Protection (SIP) enabled.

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
