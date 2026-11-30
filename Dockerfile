FROM node:22-alpine AS build

WORKDIR /app

RUN apk add --no-cache \
    cairo-dev \
    giflib-dev \
    g++ \
    jpeg-dev \
    librsvg-dev \
    make \
    opus-dev \
    pango-dev \
    pkgconf \
    python3

COPY package.json package-lock.json ./
COPY local_modules ./local_modules
RUN npm install --omit=dev \
    && rm -rf node_modules/ffmpeg-static

FROM node:22-alpine

ENV NODE_ENV=production
WORKDIR /app

RUN apk add --no-cache \
    ca-certificates \
    cairo \
    ffmpeg \
    giflib \
    libjpeg-turbo \
    librsvg \
    opus \
    pango \
    yt-dlp \
    && chown node:node /app

COPY --from=build --chown=node:node /app/node_modules ./node_modules
COPY --chown=node:node package.json index.js loader.js logger.js server.js ./
COPY --chown=node:node commands ./commands
COPY --chown=node:node commands-slash ./commands-slash
COPY --chown=node:node events ./events
COPY --chown=node:node local_modules ./local_modules
COPY --chown=node:node media ./media
COPY --chown=node:node utils ./utils

USER node

EXPOSE 3000

CMD ["node", "index.js"]
