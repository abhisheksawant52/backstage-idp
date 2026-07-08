# Software Templates

Software Templates (the **Scaffolder**) let developers create new projects from
golden-path skeletons and wire them into the catalog automatically.

## Available templates

| Template         | Path                                    | Produces                       |
| ---------------- | --------------------------------------- | ------------------------------ |
| Node.js Service  | `templates/nodejs-service/template.yaml`| A Node.js microservice repo    |
| Python Service   | `templates/python-service/template.yaml`| A FastAPI microservice repo    |

## Anatomy of a template

Each `template.yaml` is a `scaffolder.backstage.io/v1beta3` `Template` with:

1. **`parameters`** — the form the developer fills in (name, description,
   owner, and a repository picker).
2. **`steps`** — the actions executed in order:
   - `fetch:template` — render the `skeleton/` directory with the supplied
     values.
   - `publish:github` — create the GitHub repository and push the content.
   - `catalog:register` — register the new `catalog-info.yaml` in the catalog.
3. **`output`** — links shown to the user (repository + catalog entry).

## Placeholders

Skeleton files use Nunjucks-style placeholders like `${{ values.name }}`. These
are rendered at scaffold time. They are intentionally left unrendered in this
repository, so YAML tooling that lints the skeleton must tolerate them (our CI
lints only the concrete manifests, not the skeleton files).

## Adding a new template

1. Create `templates/<name>/template.yaml` and a `skeleton/` directory.
2. Add a catalog location for it under `catalog.locations` in
   `app-config.yaml` with an `allow: [Template]` rule.
3. Commit — the template appears in **Create** on next backend start.
