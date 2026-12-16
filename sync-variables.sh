#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

terraform get -no-color

output=$(mktemp "${TMPDIR:-/tmp}/module-variables.XXXXXX.tf")
trap 'rm -f "$output"' EXIT

jq -r '.Modules[] | select(.Key != "" and (.Key | contains(".") | not)) | .Dir' \
  .terraform/modules/modules.json |
  while IFS= read -r module_dir; do
    cat "$module_dir/variables.tf"
    printf '\n\n'
  done > "$output"

terraform fmt -no-color "$output" > /dev/null
mv "$output" variables.tf
