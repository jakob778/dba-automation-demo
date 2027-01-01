#!/usr/bin/env bash

mkdir -p reports

logfile="${1:-logs/database.log}"
value="${2:-ERROR}"
reportfile="reports/errors.txt"
tmpfile=$(mktemp "reports/errors.XXXXXX")

if [[ ! -f "$logfile" || ! -r "$logfile" ]]; then
      echo "Could not find $logfile." >&2
      exit 1
fi

grep -E "^[0-9-]+ [0-9:]+ $value " "$logfile" > "$tmpfile"
grep_status="$?"

if [[ "$grep_status" -eq 0 || "$grep_status" -eq 1 ]]; then
      mv "$tmpfile" "$reportfile"
      echo "Report file updated."
      exit 0
         else rm -f "$tmpfile"
	      echo "Could not search/update report." >&2
	      exit 1
fi
