# Changelog

All notable changes to this project are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and this project
adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-07-08

### Added

- Backstage configuration: `app-config.yaml` and `app-config.production.yaml`
  covering backend, GitHub integration, GitHub auth, catalog, TechDocs, and the
  Kubernetes plugin.
- Software Catalog entities: portal Component, `developer-platform` System,
  Catalog API, and the `platform-team` Group / user.
- Software Templates for Node.js and Python services, each with a skeleton and
  scaffolder steps (`fetch:template`, `publish:github`, `catalog:register`).
- Multi-stage `Dockerfile` (non-root, healthcheck) and `.dockerignore`.
- Kubernetes manifests under `k8s/` (namespace, deployment, service, ingress,
  configmap, example secret, PostgreSQL StatefulSet, kustomization).
- Documentation (`docs/`) and TechDocs (`mkdocs.yml`).
- Open-source hygiene: LICENSE (MIT), CONTRIBUTING, SECURITY, CODE_OF_CONDUCT,
  CI workflow, pre-commit hooks, issue/PR templates, CODEOWNERS, dependabot.
