#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

terraform get -no-color

output=$(mktemp "${TMPDIR:-/tmp}/module-variables.XXXXXX.tf")
trap 'rm -f "$output"' EXIT

jq -r '.Modules[] | select(.Key != "" and (.Key | contains(".") | not)) | .Dir' \
  .terraform/modules/modules.json |
  {
    first_module=true
    while IFS= read -r module_dir; do
      if [ "$first_module" = false ]; then
        printf '\n\n'
      fi
      first_module=false
      cat "$module_dir/variables.tf"
    done
  } > "$output"

terraform fmt -no-color "$output" > /dev/null
mv "$output" variables.tf
