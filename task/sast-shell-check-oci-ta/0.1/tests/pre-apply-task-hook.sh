#!/usr/bin/env bash
set -euo pipefail

# Apply local registry and resource settings to the temporary CI task copy.
yq -i '
  .spec.steps[].computeResources = {} |
  .spec.stepTemplate.env = (.spec.stepTemplate.env // []) + [
    {"name": "ORAS_OPTIONS", "value": "--insecure"}
  ] |
  (.spec.steps[] | select(.name == "upload") | .script) |=
    sub("oras attach --no-tty", "oras attach --no-tty --insecure")
' "$1"
