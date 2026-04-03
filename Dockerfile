FROM ghcr.io/srl-labs/vrnetlab-base:0.2.1

LABEL org.opencontainers.image.authors=vista@birb.network

ARG DEBIAN_FRONTEND=noninteractive

RUN apt update -qy && \
    apt install -y --no-install-recommends guestfs-tools linux-image-generic

COPY vjunos-amd-enable.sh /

ENTRYPOINT ["/vjunos-amd-enable.sh"]
