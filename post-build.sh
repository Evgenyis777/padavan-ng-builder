#!/bin/bash

MKTPLINK=$(find padavan-ng -name "mktplinkfw" -type f -executable 2>/dev/null | head -n 1)

if [ -n "$MKTPLINK" ]; then
    for dir in release/*; do
        BIN_FILE=$(find "$dir" -maxdepth 1 -name "*.bin" | head -n 1)
        if [ -n "$BIN_FILE" ]; then
            TFTP_OUT="${BIN_FILE%.bin}_tftp.bin"
            "$MKTPLINK" -H 0x08420005 -W 0x5 -F 8Mmtk -N TL-WR842N -V 5.0 -k "$BIN_FILE" -o "$TFTP_OUT" || true
            echo "Created TFTP recovery image: $TFTP_OUT"
        fi
    done
fi
