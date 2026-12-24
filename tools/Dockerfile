# syntax=docker/dockerfile:1

FROM ubuntu:24.04

# Ubuntu 24.04 already provides uid 1000. Run the build as that user.
RUN apt-get update && apt-get install -y --no-install-recommends \
    make \
    gcc \
    libc6-dev \
    mingw-w64 \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /src/build \
    && chown 1000:1000 /src /src/build

WORKDIR /src

COPY --chown=1000:1000 Makefile ./
COPY --chown=1000:1000 *.c *.h ./

USER 1000:1000

# Bind-mount host tools/build onto /src/build to collect the binaries.
CMD ["make", "all", "windows"]
