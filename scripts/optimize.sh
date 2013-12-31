#!/bin/sh

INPUT="/home/peet/Documents/Thesis/Thesis.pdf"
OUTPUT="/home/peet/Documents/Thesis/optimized.pdf"
TMP=$(mktemp)
METADATA=$(mktemp)

# Ghostscript overrides original metadata so save original
pdftk "$INPUT" dump_data_utf8 > "$METADATA"

# Optimize
ps2pdf -dPDFSETTINGS=/prepress "$INPUT" "$TMP"

# Restore metadata
pdftk "$TMP" update_info_utf8 "$METADATA" output "$OUTPUT"

# Clean
rm -f "$TMP" "$METADATA"
