ARG COREBOOT_REPO=https://github.com/coreboot/coreboot
ARG COREBOOT_BRANCH=main
FROM debian:12-slim AS builder

ARG COREBOOT_REPO
ARG COREBOOT_BRANCH

ENV PKGS="bison build-essential ca-certificates curl git gnat-12 \
          flex m4 ncurses-dev pkg-config python3 zlib1g zlib1g-dev"

Run apt update && apt install --no-install-recommends -y ${PKGS} && \
    mkdir -p /usr/local/src/ && \
    git clone -b ${COREBOOT_BRANCH} --depth 1 ${COREBOOT_REPO} /usr/local/src/coreboot && \
    cd /usr/local/src/coreboot && \
    git submodule init && \
    ln -s /usr/bin/python3 /usr/bin/python && \
    make crossgcc-i386

WORKDIR /usr/local/src/coreboot
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
