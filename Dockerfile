
# Multi-stage Dockerfile for a production Next.js app
# Builds the app in a full Node environment, then produces
# a smaller production image with only production deps.

FROM node:20-alpine AS builder
WORKDIR /app

# Install build tools needed by native modules (alpine packages)
RUN apk add --no-cache python3 build-base git

# Copy package files and install deps (fallback to npm install if ci fails)
COPY package.json package-lock.json* ./
RUN npm ci --prefer-offline --no-audit --progress=false || npm install --prefer-offline --no-audit --progress=false

# Copy source and build
COPY . .
RUN npm run build

# Remove devDependencies from node_modules to keep production image small
RUN npm prune --production

FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=3000
ENV NEXT_TELEMETRY_DISABLED=1

# Copy only the production node_modules and build output from the builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/.next ./.next
# No top-level `public` directory exists in this repo; skip copying it to avoid build errors
COPY --from=builder /app/next.config.mjs ./next.config.mjs
COPY --from=builder /app/package.json ./package.json

EXPOSE ${PORT}

CMD ["npm", "start"]

