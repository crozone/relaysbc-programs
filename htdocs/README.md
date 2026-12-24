# htdocs

HTML documentation for the Relay Trainer. Pages are assembled from
`header-src.html`, a `*-src.html` body, and `footer-src.html`. Images stay
next to the generated HTML so the site can be opened as a static tree.

Generated files are written to `build/` and are not committed.

## Local build

```bash
make all
```

This writes the assembled HTML and the GIF/JPEG files those pages reference
into `build/`. Open `build/index.html` in a browser.

`make clean` removes `build/`.

## Docker

From this directory, build the site into `build/` and stop:

```bash
mkdir -p build
docker compose up --build
```

The container runs `make all` and exits. There is no web server. Open
`build/index.html` in a browser.

The same result with the Docker CLI:

```bash
mkdir -p build
docker build -t relaysbc-htdocs-builder .
docker run --rm -u "$(id -u):$(id -g)" -v "$(pwd)/build:/src/build" relaysbc-htdocs-builder
```

The image is Alpine 3.25.1 and runs `make all` as a non-root user. Compose
writes `build/` as uid 1000. If that is not your user, pass `-u` as in the
Docker CLI example so the files in `build/` are owned by you.
