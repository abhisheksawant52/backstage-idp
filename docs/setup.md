# Local Development & Build

This guide covers running the Backstage IDP locally and building a production
image.

## Prerequisites

- **Node.js 20** (LTS) and **Yarn** (classic or Berry)
- **PostgreSQL 16** (local instance or the bundled Docker container)
- A **GitHub token** and a **GitHub OAuth app** for authentication
- **Docker** (for building the container image)
- **kubectl** + **kustomize** (for deployment)

## 1. Configure the environment

Copy the example environment file and fill in the placeholders:

```bash
cp .env.example .env
```

The backend reads these variables (see the [Configuration](../README.md#configuration)
table). Never commit real secrets.

## 2. Install dependencies

```bash
yarn install --frozen-lockfile
```

## 3. Run in development

This starts the frontend (port 3000) and backend (port 7007) with hot reload:

```bash
yarn dev
```

Open http://localhost:3000. The backend health endpoint is available at
http://localhost:7007/healthcheck.

## 4. Build for production

```bash
# Type-check and bundle the backend
yarn tsc
yarn build:backend

# Build the container image
docker build -t ghcr.io/abhisheksawant52/backstage-idp:latest .
```

## 5. Run the container

```bash
docker run --rm -p 7007:7007 --env-file .env \
  ghcr.io/abhisheksawant52/backstage-idp:latest
```

## Troubleshooting

- **Database connection refused** — verify `POSTGRES_HOST`/`POSTGRES_PORT` and
  that PostgreSQL is reachable.
- **GitHub sign-in fails** — confirm the OAuth callback URL matches
  `${BACKEND_BASE_URL}/api/auth/github/handler/frame`.
