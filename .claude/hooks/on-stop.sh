#!/usr/bin/env bash
set -uo pipefail
output=$(npm test 2>&1)
code=$?
if [ $code -ne 0 ]; then
  echo "Stop hook failed: npm test exited with $code" >&2
  echo "$output" >&2
  exit 2
fi
exit 0
