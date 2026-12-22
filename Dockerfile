FROM alpine:latest@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

LABEL org.opencontainers.image.title="alpine" \
      org.opencontainers.image.description="Alpine Linux base image, kept patched" \
      org.opencontainers.image.authors="Thomas Sjögren <konstruktoid@users.noreply.github.com>" \
      org.opencontainers.image.source="https://github.com/konstruktoid/container-alpine-build" \
      org.opencontainers.image.url="https://hub.docker.com/r/konstruktoid/alpine" \
      org.opencontainers.image.base.name="docker.io/library/alpine:latest"

# --no-cache keeps the index out of the layer, so no /var/cache/apk cleanup is needed.
RUN apk --no-cache upgrade

ONBUILD RUN apk --no-cache upgrade
