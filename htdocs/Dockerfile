# syntax=docker/dockerfile:1

FROM alpine:3.25.1

RUN apk add --no-cache make \
    && adduser -D -H -u 1000 builder \
    && mkdir -p /src/build \
    && chown builder:builder /src /src/build

WORKDIR /src

COPY --chown=builder:builder Makefile ./
COPY --chown=builder:builder header-src.html footer-src.html ./
COPY --chown=builder:builder *-src.html ./
COPY --chown=builder:builder *.gif *.jpg ./

USER builder

# Bind-mount host htdocs/build onto /src/build to collect the site tree.
CMD ["make", "all"]
