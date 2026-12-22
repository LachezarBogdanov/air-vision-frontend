#!/bin/sh

CONFIG_FILE="/usr/share/nginx/html/runtime-config.js"

cat <<EOF >  "$CONFIG_FILE"
window.RUNTIME_CONFIG = {
  APP_NAME: "${APP_NAME}",
  APP_ENV: "${APP_ENV}",
  APP_PORT: "${APP_PORT}",
  FLIGHTS_DATA: 
};
EOF

printf '%s\n' "$FLIGHTS_DATA" >> "$CONFIG_FILE"

printf '};\n' >> "$CONFIG_FILE"

echo "Runtime config generated!"