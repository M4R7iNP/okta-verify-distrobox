FROM docker.io/library/ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive

# Installer systemd, DBus/keyring-støtte og Distrobox-avhengigheter på forhånd
RUN apt-get update && apt-get install -y --no-install-recommends \
    systemd \
    systemd-sysv \
    libpam-systemd \
    dbus \
    libsecret-1-0 \
    ca-certificates \
    xdg-utils \
    sudo \
    && rm -rf /var/lib/apt/lists/*

RUN printf '%s\n' \
    '#!/bin/sh' \
    'exec distrobox-host-exec xdg-open "$@"' \
    > /usr/local/bin/xdg-open \
    && chmod +x /usr/local/bin/xdg-open

# Kopier inn og installer Okta Verify
COPY okta-verify*.deb /tmp/
RUN apt-get update && apt-get install -y /tmp/okta-verify*.deb \
    && rm -f /tmp/okta-verify*.deb \
    && rm -rf /var/lib/apt/lists/*
