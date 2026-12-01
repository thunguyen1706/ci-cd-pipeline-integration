#!/usr/bin/env bash
set -euo pipefail

url="${1:?Provide the Terraform application URL}"
body=$(mktemp)
trap 'rm -f "$body"' EXIT

docker ps --filter 'name=^/ci-cd-pipeline-web$'
test "$(docker inspect --format '{{.State.Running}}' ci-cd-pipeline-web)" = true
status=$(curl --silent --show-error --fail --retry 10 --retry-connrefused \
  --retry-delay 1 --max-time 5 --output "$body" --write-out '%{http_code}' "$url")
test "$status" = 200
grep -F '<h1>CI/CD Pipeline Demo</h1>' "$body"
printf 'GET %s returned HTTP %s with the expected page.\n' "$url" "$status"
