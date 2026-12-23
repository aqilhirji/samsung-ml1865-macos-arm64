#!/bin/bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
    echo "Please run with sudo: sudo $0"
    exit 1
fi

rm -f /Library/Printers/Samsung/Filters/rastertoqpdl
rm -f /Library/Printers/PPDs/Contents/Resources/Samsung-ML-1865.ppd

echo "Samsung ML-1865 driver uninstalled."
