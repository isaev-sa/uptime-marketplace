#!/usr/bin/env bash
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
cd -- "$root/backend"

go tool swag init -g cmd/server/main.go --parseInternal --output docs --outputTypes json,yaml
npx --yes @redocly/cli@1.34.5 build-docs docs/swagger.json --output docs/redoc.html
