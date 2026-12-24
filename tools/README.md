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
docker compose up --build
```

The container starts as root, makes the mounted `build/` directory
writable by uid 1000, then runs `make all windows` as that user and
exits. The generated binaries are `asm`, `sim`, `asm.exe`, and `sim.exe`,
owned by uid 1000. This works whether `build/` already exists or Docker
creates it.

The same result with the Docker CLI:

```bash
docker build -t relaysbc-tools-builder .
docker run --rm -v "$(pwd)/build:/src/build:z" relaysbc-tools-builder
```

Do not pass `-u` to `docker run`. The image needs to start as root so it
can fix ownership of `build/`, including when Docker creates that
directory. The entrypoint then drops to uid 1000 before compiling.

The image is Ubuntu 24.04 with GCC and MinGW.
