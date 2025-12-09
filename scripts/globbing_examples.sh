#!/usr/bin/env bash
set -euo pipefail

DEMO="examples/glob-demo"
mkdir -p "$DEMO"

touch "$DEMO"/{alpha,beta,gamma}.txt
touch "$DEMO"/notes_{a,b}.md

echo "*.txt files:"
ls "$DEMO"/*.txt

echo
echo "notes_?.md:"
ls "$DEMO"/notes_?.md

echo
echo "Brace expansion example:"
echo "touch demo_{1..3}.log"
