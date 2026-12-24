# Keyboard/display firmware

MPASM source for the PIC16F720 keyboard and display microcontroller.
The original Windows build uses MPLAB IDE v8.87 and the project file
`kbddisp.mcp`.

The original `Makefile` is unchanged. It calls `MPASMWIN.exe` and is
meant for MPLAB/Cygwin. Typing `make` in this directory uses that file.

Linux builds write generated files to `build/`. Those files are not
committed.

## Original build

Open `kbddisp.mcp` in MPLAB IDE v8.87, or type `make` with the
MPLAB/Cygwin toolchain (`MPASMWIN.exe` on `PATH`).

## Linux build

Install gputils, then:

```bash
make -f Makefile.linux
```

This writes `kbddisp.hex` into `build/`. gpasm is MPASM-compatible, but it
rejects spaces around `:` in `cblock` members, so the Linux makefile
assembles a normalized copy of `main.asm` and leaves the committed source
unchanged.

`make -f Makefile.linux clean` removes `build/`.
