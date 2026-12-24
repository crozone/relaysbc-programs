Relay Trainer software

I use Cygwin as my development environment in Windows.

I use MPLAB IDE v8.87 for compiling pic/main and pic/kbddisp: you can open
the project files in these directories with MPLAB or just type 'make' to
build.

Type 'make' in the tools directory to build the simulator and assembler.

## Building with Docker Compose

To build the `sim` and `asm` binaries using Docker Compose, ensure Docker and Docker Compose are installed on your system.

1. Navigate to the `tools` directory:
   ```
   cd tools
   ```

2. Run the Docker Compose command to build and generate the binaries:
   ```
   docker-compose up
   ```

   This will:
   - Build a Docker image with the necessary build tools (GCC, Make, MinGW for cross-compilation).
   - Compile the source code for both Linux and Windows binaries.
   - Output the binaries to the `../build/tools/` directory.

   The generated binaries include:
   - `asm` and `sim` (Linux executables)
   - `asm.exe` and `sim.exe` (Windows executables)

3. After the build completes, the binaries will be available in `../build/tools/`.

Note: The Docker container mounts the `../build` directory to persist the output.
