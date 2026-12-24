# Use a lightweight base image with gcc and mingw-w64
FROM ubuntu:24.04

# Install necessary tools: make, gcc, mingw-w64
RUN apt-get update && apt-get install -y \
    make \
    gcc \
    g++ \
    mingw-w64 \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy project files (Makefile and source files)
COPY *.c ./
COPY *.h ./
COPY Makefile .

# Create build directory and run make
RUN mkdir -p /app/build

ENTRYPOINT ["make", "all"]