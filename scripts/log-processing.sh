#!/usr/bin/env bash
set -euo pipefail

LOG="examples/sample.log"

if [[ ! -f "$LOG" ]]; then
  cat > "$LOG" <<EOF
2025-12-01 12:00:00 INFO serviceA request_id=abc123 status=200 time_ms=23
2025-12-01 12:00:01 ERROR serviceB request_id=def456 status=500 time_ms=102
2025-12-01 12:00:02 INFO serviceA request_id=ghi789 status=200 time_ms=18
2025-12-01 12:00:03 WARN serviceC request_id=jkl012 status=429 time_ms=5
EOF
fi

echo "ERROR entries:"
grep "ERROR" "$LOG"

echo
echo "Status code frequency:"
awk '{for(i=1;i<=NF;i++) if($i ~ /^status=/) print $i}' "$LOG" | sed 's/status=//' | sort | uniq -c

echo
echo "Average time_ms for INFO:"
awk '/INFO/ {for(i=1;i<=NF;i++) if($i ~ /^time_ms=/) {split($i,a,"="); sum+=a[2]; n++}} END {print n>0 ? sum/n : 0}' "$LOG"
