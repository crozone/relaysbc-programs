#!/bin/sh
set -eu

# Compose creates a missing host bind-mount as root. Make the mounted
# build directory writable by uid 1000, then drop privileges for make.
if [ "$(id -u)" -eq 0 ]; then
	mkdir -p /src/build
	chown -R 1000:1000 /src/build
	exec setpriv --reuid=1000 --regid=1000 --clear-groups -- "$@"
fi

exec "$@"
