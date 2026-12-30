FROM caddy:2 AS caddy

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl unzip libfontconfig1 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN curl -fsSL -o g.zip https://github.com/godotengine/godot/releases/download/4.8-stable/Godot_v4.8-stable_linux.x86_64.zip \
	&& echo "3b56f9fe8f0ea24c9af9ed820d6f7897664aef4aa0fba5fa8cfc2ed6022782bba1a7a1ca69b940e680b0e942b3e154c651db1609c9eb9c96f31f2fad8352193b  g.zip" | sha512sum -c - \
	&& unzip -q g.zip && mv Godot_v4.8-stable_linux.x86_64 godot && chmod +x godot && rm g.zip
COPY --from=caddy /usr/bin/caddy /usr/bin/caddy
# A plain copy drops the binary's special file capability, which some hosts refuse to run.
RUN cp /usr/bin/caddy /app/caddy && rm /usr/bin/caddy
COPY Caddyfile start.sh server.pck ./
COPY site ./site
# Only compressed copies are stored in the repository; unpack them next to the originals.
RUN gunzip -k site/*.gz && useradd -m game && chown -R game /app
USER game
CMD ["bash", "/app/start.sh"]
