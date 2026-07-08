# Backstage IDP

An enterprise-grade **Internal Developer Portal** built on
[Backstage](https://backstage.io) — a single pane of glass for service
discovery, ownership, documentation, and golden-path scaffolding.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![CI](https://github.com/abhisheksawant52/backstage-idp/actions/workflows/ci.yml/badge.svg)](https://github.com/abhisheksawant52/backstage-idp/actions/workflows/ci.yml)
[![Backstage](https://img.shields.io/badge/Backstage-IDP-9BF0E1.svg)](https://backstage.io)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-Ready-326CE5.svg)](https://kubernetes.io)
[![Docker](https://img.shields.io/badge/Docker-multi--stage-2496ED.svg)](https://www.docker.com)

## Overview

An Internal Developer Platform (IDP) reduces developer cognitive load by
centralizing everything an engineer needs to ship software: a catalog of all
services and their owners, embedded technical documentation, and self-service
templates that create new projects along paved golden paths.

This repository is a coherent, production-shaped Backstage deployment. It
provides the portal configuration, a seeded Software Catalog, two Software
Templates (Node.js and Python services), a hardened container image, and the
Kubernetes manifests required to run it — wired together with consistent names,
ports, and environment variables.

It is aimed at platform and DevOps engineers who want a realistic starting
point for standing up Backstage in their organization.

## Architecture

```mermaid
flowchart LR
    Dev[Developers] -->|browser| FE[Backstage Frontend]
    FE --> BE[Backstage Backend]

    subgraph Plugins
        CAT[Software Catalog]
        SCAF[Scaffolder]
        TD[TechDocs]
        K8SP[Kubernetes Plugin]
    end

    BE --> CAT
    BE --> SCAF
    BE --> TD
    BE --> K8SP

    CAT --> PG[(PostgreSQL)]
    SCAF --> GH[GitHub]
    CAT --> GH
    K8SP --> K8S[Kubernetes Clusters]
    TD --> PG
```

Components:

- **Frontend + Backend** — the Backstage app; the backend bundles the frontend
  in production and listens on port `7007`.
- **Software Catalog** — ingests `catalog-info.yaml` entities, backed by
  PostgreSQL.
- **Scaffolder** — executes Software Templates to create and register new repos.
- **TechDocs** — builds and serves docs-as-code from `mkdocs.yml`.
- **Kubernetes plugin** — surfaces workload health for catalog components.

## Features

- Seeded Software Catalog: portal Component, System, API, Group, and User.
- Self-service Software Templates for Node.js and Python services.
- GitHub integration (catalog discovery) and GitHub OAuth sign-in.
- TechDocs docs-as-code with `mkdocs.yml`.
- Kubernetes plugin configuration via `clusterLocatorMethods`.
- Multi-stage, non-root Docker image with a `/healthcheck` HEALTHCHECK.
- Kustomize-based Kubernetes manifests (namespace, deployment, service,
  ingress, config, secret example, PostgreSQL StatefulSet).

## Tech Stack

Backstage · Node.js 20 · TypeScript · PostgreSQL 16 · Docker · Kubernetes ·
GitHub Actions · yamllint · hadolint · kubeconform

## Getting Started

### Prerequisites

- Node.js 20 and Yarn
- PostgreSQL 16
- Docker, `kubectl`, and `kustomize`
- A GitHub token and a GitHub OAuth app

### Configuration

Copy the example environment file and fill in the placeholders (see the
[Configuration](#configuration) table):

```bash
cp .env.example .env
```

### Install & run locally

```bash
yarn install          # install dependencies
yarn dev              # frontend :3000 + backend :7007 with hot reload
```

### Build a container image

```bash
yarn tsc && yarn build:backend
docker build -t ghcr.io/abhisheksawant52/backstage-idp:latest .
```

### Deploy to Kubernetes

```bash
kubectl apply -k k8s/
```

See [`docs/setup.md`](docs/setup.md) for the full walkthrough.

## Project Structure

```
.
├── app-config.yaml              # Backstage configuration (dev)
├── app-config.production.yaml   # production overrides
├── catalog-info.yaml            # the portal Component entity
├── catalog/                     # System, API, Group/User entities
│   ├── api.yaml
│   ├── org.yaml
│   └── system.yaml
├── templates/                   # Software Templates (scaffolder)
│   ├── nodejs-service/
│   └── python-service/
├── k8s/                         # Kubernetes manifests (kustomize)
│   ├── namespace.yaml
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── ingress.yaml
│   ├── configmap.yaml
│   ├── secret.example.yaml
│   ├── postgres.yaml
│   └── kustomization.yaml
├── docs/                        # TechDocs (mkdocs)
├── Dockerfile                   # multi-stage backend image
└── .github/workflows/ci.yml     # lint + validate pipeline
```

## Configuration

All values are supplied via environment variables (see [`.env.example`](.env.example)).

| Variable                    | Description                                            |
| --------------------------- | ------------------------------------------------------ |
| `BASE_URL`                  | Public base URL of the portal.                         |
| `GITHUB_TOKEN`              | GitHub token (repo + read:org) for catalog/scaffolder. |
| `AUTH_GITHUB_CLIENT_ID`     | GitHub OAuth app client ID (sign-in).                  |
| `AUTH_GITHUB_CLIENT_SECRET` | GitHub OAuth app client secret.                        |
| `BACKEND_SECRET`            | Backend signing/encryption secret.                     |
| `POSTGRES_HOST`             | PostgreSQL host.                                       |
| `POSTGRES_PORT`             | PostgreSQL port (default `5432`).                      |
| `POSTGRES_USER`             | PostgreSQL user.                                       |
| `POSTGRES_PASSWORD`         | PostgreSQL password.                                   |

## Deployment

The [`k8s/`](k8s/) directory contains a Kustomize application. The database
password and OAuth secrets are supplied via a `Secret` — copy
[`k8s/secret.example.yaml`](k8s/secret.example.yaml) to `secret.yaml`, replace
the placeholders, and manage it out-of-band (sealed-secrets or
external-secrets). Then:

```bash
kubectl apply -k k8s/
```

The portal is exposed at `backstage.example.com` via the Ingress (TLS through
cert-manager). Adjust the host and image tag in
[`k8s/kustomization.yaml`](k8s/kustomization.yaml).

## Contributing

Contributions are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md) and our
[Code of Conduct](CODE_OF_CONDUCT.md).

## Security

Please report vulnerabilities as described in [SECURITY.md](SECURITY.md).

## License

Released under the [MIT License](LICENSE).
