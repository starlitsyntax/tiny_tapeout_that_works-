# Optimized Tiny Tapeout VGA example

This variant reduces the 128x128 monochrome bitmap to 32x32 using 4x4 majority sampling, then scales it back to 128x128 using nearest-neighbor pixels. The original VGA timing, animation, palette, and top-level ports are unchanged.

## What changed
- `src/bitmap_rom.v` now uses 32 row constants and a 5-bit row/column selection instead of a 2048-byte initialized memory.
- Original bitmap: 16,384 pixels (2,048 bytes).
- New bitmap: 1,024 pixels (128 bytes of raw bitmap data).
- The image is **approximated**, not pixel-identical; 4x4 blocks are replaced by their majority value.

## Important
- This targets lower synthesis complexity, not merely smaller ZIP size.
- It has not been tested through a complete Tiny Tapeout GDS flow. Gate count, tile fit, and timing still require verification.
- The 1x1 tile setting and 25.175 MHz clock target remain unchanged.
- If the run still fails, inspect the synthesis / OpenROAD logs for memory, timing, and tile-area failures.
