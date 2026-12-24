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

## Docker

From this directory, build the hex file into `build/` and stop:

```bash
docker compose up --build
```

The first image build downloads the XC16 2.10 Linux installer from
Microchip. The container starts as root, makes the mounted `build/`
directory writable by uid 1000, then runs `make -f Makefile.linux all`
as that user and exits. The generated files are `main.elf`, `main.hex`,
and `main.map`, owned by uid 1000. This works whether `build/` already
exists or Docker creates it.

The same result with the Docker CLI:

```bash
docker build -t relaysbc-pic-main-builder .
docker run --rm -v "$(pwd)/build:/src/build:z" relaysbc-pic-main-builder
```

Do not pass `-u` to `docker run`. The image needs to start as root so it
can fix ownership of `build/`, including when Docker creates that
directory. The entrypoint then drops to uid 1000 before compiling.

The image is Ubuntu 24.04 with MPLAB XC16 2.10.
