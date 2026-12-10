# glibc 2.31, as in renpy-handheld's build image. Its CMake is older than the overlay needs.
FROM debian:bullseye-slim

# Bullseye left the main mirrors.
RUN printf 'deb http://archive.debian.org/debian bullseye main\ndeb http://archive.debian.org/debian-security bullseye-security main\n' > /etc/apt/sources.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends gcc g++ make libc6-dev libsdl2-dev pkg-config python3-pip \
    && pip3 install --no-cache-dir cmake==3.31.6 \
    && rm -rf /var/lib/apt/lists/*
