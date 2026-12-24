Relay Trainer software

I use Cygwin as my development environment in Windows.

I use MPLAB IDE v8.87 for compiling pic/main and pic/kbddisp: you can open
the project files in these directories with MPLAB or just type 'make' to
build.

Type 'make' in the tools directory to build the simulator and assembler.

Generated files are written to `build/` and are not committed.

## Local build

```bash
make
```

This writes the Linux `asm` and `sim` binaries into `build/`.

If MinGW is installed, `make windows` writes `asm.exe` and `sim.exe` into
the same directory.

`make clean` removes `build/`.

## Docker

From this directory, build the Linux and Windows binaries into `build/`
and stop:

```bash
mkdir -p build
docker compose up --build
```

The container runs `make all windows` and exits. The generated binaries
are `asm`, `sim`, `asm.exe`, and `sim.exe`.

The same result with the Docker CLI:

```bash
mkdir -p build
docker build -t relaysbc-tools-builder .
docker run --rm -u "$(id -u):$(id -g)" -v "$(pwd)/build:/src/build" relaysbc-tools-builder
```

The image is Ubuntu 24.04 with GCC and MinGW, and it runs as a non-root
user. Compose writes `build/` as uid 1000. If that is not your user, pass
`-u` as in the Docker CLI example so the files in `build/` are owned by you.
