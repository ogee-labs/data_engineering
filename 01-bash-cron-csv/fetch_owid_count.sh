#!/usr/bin/env bash
set -euo pipefail

TODAY=$(date +%F)
row_count=$(curl -fsSL "https://owid-public.owid.io/data/co2/owid-co2-data.csv" | wc -l)

if [ "$row_count" -lt 2 ]; then
    echo "WARNING: empty download $TODAY" >&2
    exit 1
fi

echo "$TODAY,$row_count" >> row_count.log