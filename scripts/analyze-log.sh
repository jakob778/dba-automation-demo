#!/usr/bin/env bash

mkdir -p reports

logfile="logs/database.log"
reportfile="reports/errors.txt"

grep -E '^[0-9-]+ [0-9:]+ ERROR ' "$logfile" > "$reportfile"
grep -Ec '^[0-9-]+ [0-9:]+ ERROR ' "$logfile" >> "$reportfile"
