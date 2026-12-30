#!/usr/bin/env bash
# Runs the match server and the web server; if either stops, the host restarts both.
cd /app
./godot --headless --main-pack server.pck -- --server --port=9080 &
./caddy run --config Caddyfile --adapter caddyfile &
trap 'kill $(jobs -p)' TERM INT
wait -n
exit 1
