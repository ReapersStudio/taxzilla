FROM node:22-alpine

RUN echo "Building Docker image for NestJS application with Puppeteer and Chromium on ARM64 architecture"

# Configure default locale for chrome-headless-shell
ENV LANG en_GB.UTF-8

# Install Chromium and dependencies for Alpine
RUN apk update && apk add --no-cache \
    chromium \
    nss \
    freetype \
    freetype-dev \
    harfbuzz \
    ca-certificates \
    ttf-freefont \
    ttf-liberation \
    font-noto-cjk \
    dbus \
    curl \
    bash

RUN echo "Chromium and dependencies installed successfully"

# Tell Puppeteer to skip installing Chrome and use installed Chromium instead
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true \
    PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium-browser

# Add puppeteer user and group with correct permissions
RUN addgroup -S pptruser && adduser -S -g pptruser pptruser \
    && addgroup pptruser audio \
    && addgroup pptruser video

# Set working directory
WORKDIR /usr/src/app

RUN echo "Working directory set to /usr/src/app"

# Copy package files first for better caching
COPY package*.json ./

# Install dependencies as root
RUN npm install

# Copy remaining application files
COPY --chown=pptruser:pptruser . .

# Set ENV from ARG
ENV SENTRY_AUTH_TOKEN=""

# Build the NestJS application
RUN npm run build

# Configure DBUS for Alpine
ENV DBUS_SESSION_BUS_ADDRESS=unix:path=/run/dbus/system_bus_socket

# Create and set permissions for Chrome directories
RUN mkdir -p /home/pptruser/.cache/puppeteer \
    && chown -R pptruser:pptruser /home/pptruser \
    && chown -R pptruser:pptruser /usr/src/app

# Switch to pptruser for security
USER pptruser

RUN echo "Switched to user pptruser"

EXPOSE 8080

CMD ["npm", "run", "start:prod"]

RUN echo "NestJS application with Puppeteer and Chromium is ready to run on ARM64 architecture"

HEALTHCHECK --interval=30s --timeout=10s --retries=3 CMD curl -f http://localhost/v1/health || exit 1

RUN echo "Docker image built successfully."