#!/bin/sh
PORT="${PORT:-8080}"
sed -e "s/__PORT__/${PORT}/g" -e "s/__UUID__/${UUID}/g" -e "s|__WS_PATH__|${WS_PATH}|g" /app/config.tpl.json > /app/config.json
exec /usr/local/bin/xray run -config /app/config.json
