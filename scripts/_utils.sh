#!/usr/bin/env bash
set -uo pipefail

die() { echo "ERROR: $*" >&2; exit 1; }
info() { echo "[INFO] $*"; }
dry_run_check() {
  if [[ "${DRY_RUN:-1}" -eq 1 ]]; then
    echo "[DRY-RUN] $*"
  else
    echo "[RUN] $*"
  fi
}
require_root() {
  if [[ $EUID -ne 0 ]]; then
    die "This action requires root privileges (sudo)."
  fi
}
detect_pkg_manager() {
  if command -v apt >/dev/null 2>&1; then
    echo "apt"
  elif command -v dnf >/dev/null 2>&1; then
    echo "dnf"
  else
    echo "unknown"
  fi
}
