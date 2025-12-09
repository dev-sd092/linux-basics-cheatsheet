#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/_utils.sh"

DRY_RUN=1
[[ "${1:-}" == "--apply" ]] && DRY_RUN=0

BASE="examples/demo-tree"
info "Creating demo directory tree at: $BASE"

dry_run_check "mkdir -p $BASE/{logs,data}"
[[ $DRY_RUN -eq 0 ]] && mkdir -p "$BASE/logs" "$BASE/data"

info "Creating sample files"
for f in file{1..3}.txt; do
  dry_run_check "echo 'sample for $f' > $BASE/$f"
  [[ $DRY_RUN -eq 0 ]] && echo "sample for $f" > "$BASE/$f"
done

info "Copying and moving files"
dry_run_check "cp $BASE/file1.txt $BASE/logs/"
[[ $DRY_RUN -eq 0 ]] && cp "$BASE/file1.txt" "$BASE/logs/"

dry_run_check "mv $BASE/file2.txt $BASE/data/"
[[ $DRY_RUN -eq 0 ]] && mv "$BASE/file2.txt" "$BASE/data/"

info "Use rm -rf $BASE to delete demo tree manually"
