FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    nano \
    vim \
    sudo \
    iproute2 \
    iptables \
    wireguard \
    wireguard-tools \
    qrencode \
    && rm -rf /var/lib/apt/lists/*

RUN echo 'net.ipv4.ip_forward=1' >> /etc/sysctl.conf
RUN mkdir -p /etc/wireguard

WORKDIR /workspace
