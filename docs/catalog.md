# Software Catalog

The Software Catalog is the heart of Backstage: it tracks the ownership and
metadata of every software component, API, resource, and team in the
organization.

## Entities in this repository

| File                 | Kind      | Name                    |
| -------------------- | --------- | ----------------------- |
| `catalog-info.yaml`  | Component | `backstage-idp`         |
| `catalog/system.yaml`| System    | `developer-platform`    |
| `catalog/api.yaml`   | API       | `backstage-catalog-api` |
| `catalog/org.yaml`   | Group     | `platform-team`         |
| `catalog/org.yaml`   | User      | `abhisheksawant52`      |

## Registration

Catalog locations are declared under `catalog.locations` in
[`app-config.yaml`](../app-config.yaml). On startup the backend reads each
location and ingests the referenced entities.

To register an existing repository from the UI, use **Create → Register
Existing Component** and point it at a `catalog-info.yaml`.

## Ownership model

- The **`platform-team`** Group owns the portal Component, the
  `developer-platform` System, and the Catalog API.
- The **`abhisheksawant52`** User is a member of `platform-team`.
- Ownership is expressed with `spec.owner` using entity references such as
  `group:default/platform-team`.

## Annotations

The portal Component carries annotations that light up plugins:

- `github.com/project-slug` — links the component to its GitHub repository.
- `backstage.io/techdocs-ref` — tells TechDocs where the docs live.
- `backstage.io/kubernetes-id` — links the component to Kubernetes workloads.
