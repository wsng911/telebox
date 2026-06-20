FROM node:24-slim

RUN apt-get update && apt-get install -y ca-certificates build-essential python3 \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY app/package*.json ./
RUN npm install --no-audit

COPY app .
RUN npm i -g pm2

COPY ecosystem.config.js .
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
