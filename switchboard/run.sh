#!/usr/bin/with-contenv bashio

export PORT=$(bashio::config 'port')

python3 /app/switchboard.py
