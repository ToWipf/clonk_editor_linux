FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV WINEARCH=win32
ENV WINEPREFIX=/root/.wine32

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y \
    wine64 wine32 \
    winetricks \
    x11-utils \
    && rm -rf /var/lib/apt/lists/*

COPY ClonkRage4Ever /opt/

COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
