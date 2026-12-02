
#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

bad_http=$(
  grep -rl 'package:http' lib/ |
  grep -v -e 'core/api/' \
          -e '_repository.dart' \
          -e '^lib/main.dart$' || true
)

bad_ui=$(
  grep -rl 'package:flutter/material' lib/ |
  grep -e '_model.dart' \
       -e '_repository.dart' \
       -e 'core/api/' || true
)

if [[ -n "$bad_http" || -n "$bad_ui" ]]; then
  if [[ -n "$bad_http" ]]; then
    printf 'HTTP layer violation:\n%s\n' "$bad_http"
  fi

  if [[ -n "$bad_ui" ]]; then
    printf 'UI layer violation:\n%s\n' "$bad_ui"
  fi

  exit 1
fi
