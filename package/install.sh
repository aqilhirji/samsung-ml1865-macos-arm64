#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
FILTER_DIR="/Library/Printers/Samsung/Filters"
PPD_DIR="/Library/Printers/PPDs/Contents/Resources"

if [[ $EUID -ne 0 ]]; then
    echo "Please run with sudo: sudo $0"
    exit 1
fi

echo "Installing native Apple Silicon (arm64) Samsung ML-1865 CUPS driver..."

mkdir -p "$FILTER_DIR" "$PPD_DIR"

install -o root -g wheel -m 0755 "$SCRIPT_DIR/rastertoqpdl" "$FILTER_DIR/rastertoqpdl"
install -o root -g wheel -m 0644 "$SCRIPT_DIR/Samsung-ML-1865.ppd" "$PPD_DIR/Samsung-ML-1865.ppd"

echo "Validating installed PPD file with cupstestppd..."
cupstestppd "$PPD_DIR/Samsung-ML-1865.ppd"

echo ""
echo "Installation complete!"
echo "Next steps:"
echo "  1. Connect your Samsung ML-1865 via USB."
echo "  2. Open System Settings > Printers & Scanners > Add Printer, Scanner, or Fax..."
echo "  3. Select your USB ML-1865, click 'Use:' > 'Select Software...' and choose 'Samsung ML-1865, 2.0.0'."
