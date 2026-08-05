# syntax=docker/dockerfile:1

# ---- Build stage -----------------------------------------------------------
# Compile TypeScript and produce the backend bundle.
FROM node:25-bookworm AS builder
WORKDIR /app

# Install dependencies first to leverage Docker layer caching.
COPY package.json yarn.lock ./
COPY packages packages
COPY plugins plugins
RUN --mount=type=cache,target=/root/.cache/yarn \
    yarn install --frozen-lockfile --network-timeout 600000

# Build the TypeScript sources and bundle the backend.
COPY . .
RUN yarn tsc
RUN yarn build:backend

# ---- Runtime stage ---------------------------------------------------------
# Slim image that runs the compiled backend as a non-root user.
FROM node:25-bookworm-slim AS runtime
ENV NODE_ENV=production
WORKDIR /app

# Install only production runtime dependencies from the built bundle.
COPY --from=builder --chown=node:node /app/yarn.lock /app/package.json ./
COPY --from=builder --chown=node:node /app/packages/backend/dist/skeleton.tar.gz ./
RUN tar xzf skeleton.tar.gz && rm skeleton.tar.gz \
    && yarn install --frozen-lockfile --production --network-timeout 600000 \
    && yarn cache clean

# Copy the compiled backend bundle and configuration.
COPY --from=builder --chown=node:node /app/packages/backend/dist/bundle.tar.gz ./
RUN tar xzf bundle.tar.gz && rm bundle.tar.gz
COPY --chown=node:node app-config.yaml app-config.production.yaml ./

USER node
EXPOSE 7007

HEALTHCHECK --interval=30s --timeout=5s --start-period=40s --retries=3 \
    CMD node -e "require('http').get('http://127.0.0.1:7007/healthcheck', r => process.exit(r.statusCode === 200 ? 0 : 1)).on('error', () => process.exit(1))"

CMD ["node", "packages/backend", "--config", "app-config.yaml", "--config", "app-config.production.yaml"]
