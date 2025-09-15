FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y \
    wine64 wine32 \
    x11-utils \
    && rm -rf /var/lib/apt/lists/*

# Kopiere deine Clonk-Editor-EXE ins Image
COPY ClonkRage4Ever /opt/

CMD ["wine", "/opt/Editor.exe"]
