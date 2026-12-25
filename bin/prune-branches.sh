#!/usr/bin/env sh
set -eu
jq --unbuffered -r 'select(.merged == true) | .branch' | while IFS= read -r br; do
  if git branch -d "$br" >/dev/null 2>&1; then
    printf "%s\tpruned\n" "$br"
  else
    printf "%s\tskipped\n" "$br"
  fi
done