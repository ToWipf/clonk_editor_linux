FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV WINEARCH=win32
ENV WINEPREFIX=/home/wineuser/.wine

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y \
    wine64 wine32 winetricks \
    xvfb x11-utils \
    sudo \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m wineuser && echo "wineuser ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

COPY ClonkRage4Ever /opt/

COPY start.sh /home/wineuser/start.sh
RUN chmod +x /home/wineuser/start.sh && chown wineuser:wineuser /home/wineuser/start.sh

USER wineuser
WORKDIR /home/wineuser

CMD ["./start.sh"]
