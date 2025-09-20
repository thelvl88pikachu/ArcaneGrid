FROM node:20-alpine

WORKDIR /app

# Install tools
RUN apk add --no-cache bash

# Copy manifests first for better layer caching
COPY package.json pnpm-lock.yaml* package-lock.json* yarn.lock* ./

# Install pnpm and deps
RUN npm i -g pnpm && pnpm i || true

# Copy rest
COPY . .

# Build
RUN pnpm i && pnpm prisma generate && pnpm build || true

EXPOSE 3000
CMD ["/bin/sh", "/app/scripts/entrypoint.sh"]
