# Main microcontroller firmware

C source for the PIC24FV32KA301 that controls the relay computer.
The original Windows build uses MPLAB IDE v8.87, XC16 or MPLAB C30, and
the project file `main.mcp`.

The original `Makefile` is unchanged. It calls `pic30-gcc.exe` and is
meant for MPLAB/Cygwin. Typing `make` in this directory uses that file.

Linux builds write generated files to `build/`. Those files are not
committed.

## Original build

Open `main.mcp` in MPLAB IDE v8.87, or type `make` with the MPLAB/Cygwin
toolchain (`pic30-gcc.exe` on `PATH`).

## Linux build

Install MPLAB XC16 so `xc16-gcc` and `xc16-bin2hex` are on `PATH`, then:

```bash
make -f Makefile.linux
```

This writes `main.elf`, `main.hex`, and `main.map` into `build/`.

`make -f Makefile.linux clean` removes `build/`.
