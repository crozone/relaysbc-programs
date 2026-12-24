# syntax=docker/dockerfile:1

FROM ubuntu:24.04 AS toolchain

ARG XC16_VERSION=2.10
ARG XC16_INSTALLER=xc16-v2.10-full-install-linux64-installer.run
ARG XC16_URL=https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc16-v2.10-full-install-linux64-installer.run

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Install XC16, then keep the compiler, libraries, and PIC24F support files.
RUN wget -q -O "/tmp/${XC16_INSTALLER}" "${XC16_URL}" \
    && chmod +x "/tmp/${XC16_INSTALLER}" \
    && "/tmp/${XC16_INSTALLER}" --mode unattended --unattendedmodeui none \
        --prefix /opt/microchip/xc16 --LicenseType FreeMode \
        --netservername localhost \
    && rm -f "/tmp/${XC16_INSTALLER}" \
    && rm -rf /opt/microchip/xc16/docs /opt/microchip/xc16/src \
        /opt/microchip/xc16/support/dsPIC30F \
        /opt/microchip/xc16/support/dsPIC33C \
        /opt/microchip/xc16/support/dsPIC33E \
        /opt/microchip/xc16/support/dsPIC33F \
        /opt/microchip/xc16/support/PIC24E \
        /opt/microchip/xc16/support/PIC24H \
        "/opt/microchip/xc16/Uninstall MPLAB XC16 C Compiler.desktop" \
        /opt/microchip/xc16/Uninstall-xc16-v2.10 \
        /opt/microchip/xc16/Uninstall-xc16-v2.dat

FROM ubuntu:24.04

# Ubuntu 24.04 already provides uid 1000. The entrypoint starts as root
# so it can fix bind-mount ownership, then drops to that user.
RUN apt-get update && apt-get install -y --no-install-recommends \
    make \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /src/build \
    && chown 1000:1000 /src /src/build

COPY --from=toolchain /opt/microchip/xc16 /opt/microchip/xc16
ENV PATH="/opt/microchip/xc16/bin:${PATH}"

WORKDIR /src

COPY --chown=1000:1000 Makefile.linux ./
COPY --chown=1000:1000 *.c *.h ./
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Bind-mount host pic/main/build onto /src/build to collect the hex file.
ENTRYPOINT ["/entrypoint.sh"]
CMD ["make", "-f", "Makefile.linux", "all"]
