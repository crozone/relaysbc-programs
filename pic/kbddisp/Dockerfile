# syntax=docker/dockerfile:1

FROM ubuntu:24.04

# Ubuntu 24.04 already provides uid 1000. The entrypoint starts as root
# so it can fix bind-mount ownership, then drops to that user.
RUN apt-get update && apt-get install -y --no-install-recommends \
    make \
    gputils \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /src/build \
    && chown 1000:1000 /src /src/build

WORKDIR /src

COPY --chown=1000:1000 Makefile.linux ./
COPY --chown=1000:1000 main.asm macros.inc uart.inc ./
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Bind-mount host pic/kbddisp/build onto /src/build to collect the hex file.
ENTRYPOINT ["/entrypoint.sh"]
CMD ["make", "-f", "Makefile.linux", "all"]
