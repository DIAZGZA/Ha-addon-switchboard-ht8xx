ARG BUILD_FROM=ghcr.io/home-assistant/aarch64-base:latest
FROM $BUILD_FROM

WORKDIR /app

RUN apk add --no-cache python3 py3-pip && \
    pip3 install --no-cache-dir --break-system-packages requests

COPY switchboard.py /app/switchboard.py
COPY run.sh /run.sh

RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
