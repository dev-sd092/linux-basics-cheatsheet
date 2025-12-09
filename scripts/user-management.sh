#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/_utils.sh"

DRY_RUN=1
[[ "${1:-}" == "--apply" ]] && DRY_RUN=0

USERNAME="demo_devops"
GROUP="devops_team"

info "Ensuring group exists"
dry_run_check "groupadd -f $GROUP"
[[ $DRY_RUN -eq 0 ]] && groupadd -f "$GROUP"

info "Creating demo user"
dry_run_check "useradd -m -s /bin/bash -G $GROUP $USERNAME"
if [[ $DRY_RUN -eq 0 ]]; then
  if ! id "$USERNAME" &>/dev/null; then
    useradd -m -s /bin/bash -G "$GROUP" "$USERNAME"
  fi
fi

info "Showing user details"
dry_run_check "id $USERNAME"
[[ $DRY_RUN -eq 0 ]] && id "$USERNAME"
