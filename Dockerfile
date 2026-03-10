# Use official Node.js LTS image (Alpine for small size)
FROM node:22-alpine

ARG TAG="v1.3.3"

# Set working directory
WORKDIR /app

RUN apk add --no-cache git \
    && git clone https://github.com/stefanak-michal/cyphergui.git --branch $TAG

WORKDIR /app/cyphergui

# Install dependencies
RUN npm install --global http-server \
    && npm install \
    && npm run build

# Expose app port
EXPOSE "3000"

# Run as non-root user (security best practice)
USER node

# Start the app
CMD ["http-server", "/app/cyphergui/build", "-p", "3000"]
