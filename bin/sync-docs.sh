#!/usr/bin/env bash
# pane-branch-prune (fennel-warden): Run tests locally before making changes.
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
