#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/_utils.sh"

DRY_RUN=1
[[ "${1:-}" == "--apply" ]] && DRY_RUN=0

PKG=$(detect_pkg_manager)
info "Detected package manager: $PKG"

case "$PKG" in
  apt) CMD="apt update && apt install -y jq" ;;
  dnf) CMD="dnf install -y jq" ;;
  *) die "Unsupported package manager" ;;
esac

dry_run_check "$CMD"
[[ $DRY_RUN -eq 0 ]] && eval "$CMD"
