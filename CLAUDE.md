# CLAUDE.md — demo-app

Public container image source for *Continuous Promotion with Kargo* (O'Reilly, 2026).
Canonical location: https://github.com/kargobook/demo-app

Pre-built images are published at `ghcr.io/kargobook/demo-app` (tags: `1.0.0`, `1.1.0`).
Readers use those images directly and do not need to build anything.

## Contents

```
Dockerfile          # nginx:1.27-alpine base; bakes VERSION into HTML response
build-and-push.sh   # Builds and pushes 1.0.0 and 1.1.0 to ghcr.io/kargobook/demo-app
```

## Building

Only needed if you want to publish images under your own registry:

```bash
GITHUB_ORG=your-org bash build-and-push.sh
```

Then update `setup/03-warehouse.yaml` and the stage files in `demo-gitops` to point to your registry.

## Versioning

Two tags are provided intentionally — `1.0.0` and `1.1.0` — so readers can watch Kargo
discover both as Freight and promote each through dev → staging → prod.
