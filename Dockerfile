FROM node:22-slim
WORKDIR /app
RUN apt-get update && apt-get install -y curl git && rm -rf /var/lib/apt/lists/*
RUN npm install -g openclaw@latest
ENV NODE_OPTIONS="--dns-result-order=ipv4first"
CMD ["sh", "-c", "mkdir -p ~/.openclaw && openclaw config set gateway.mode local && openclaw doctor --fix && openclaw gateway --allow-unconfigured"]
