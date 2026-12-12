#!/usr/bin/with-contenv bashio

export webhook_name=$(bashio::config 'webhook_name')
export port=$(bashio::config 'port')

bashio::log.info "Starting Switchboard on UDP port ${port}..."
python3 -u /app/switchboard.py
