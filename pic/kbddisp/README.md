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

## Docker

From this directory, build the hex file into `build/` and stop:

```bash
docker compose up --build
```

The container starts as root, makes the mounted `build/` directory
writable by uid 1000, then runs `make -f Makefile.linux all` as that
user and exits. The generated file is `kbddisp.hex`, owned by uid 1000.
This works whether `build/` already exists or Docker creates it.

The same result with the Docker CLI:

```bash
docker build -t relaysbc-pic-kbddisp-builder .
docker run --rm -v "$(pwd)/build:/src/build:z" relaysbc-pic-kbddisp-builder
```

Do not pass `-u` to `docker run`. The image needs to start as root so it
can fix ownership of `build/`, including when Docker creates that
directory. The entrypoint then drops to uid 1000 before assembling.

The image is Ubuntu 24.04 with gputils.
