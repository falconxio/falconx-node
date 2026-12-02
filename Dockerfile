# syntax=docker/dockerfile:1
FROM node:20-alpine
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY index.js sample_websocket_client.js ./
USER node

# Smoke test: the client module loads. Override CMD to run your own script.
CMD ["node", "-e", "require('./index.js'); console.log('falconx-node load ok')"]
