#!/usr/bin/env bash
set -euo pipefail

TODAY=$(date +%F)
TMP_FILE=$(mktemp)
trap 'rm -f "$TMP_FILE"' EXIT

curl -fsSL -H "Accept: text/csv" "https://api.frankfurter.dev/v2/rates.csv?quotes=USD,GBP,NGN" -o "$TMP_FILE"
rows=$(wc -l < "$TMP_FILE")

if [ "$rows" -lt 2 ]; then 
    echo "WARNING: empty FX response $TODAY" >&2
    exit 1
fi

#Append data rows skipping headers
tail -n +2 "$TMP_FILE" | awk -v d="$TODAY" -F',' '{print d","$0}' >> fx_history.csv
echo "$TODAY,$(wc -l < fx_history.csv)" >> fx_row_counts.log