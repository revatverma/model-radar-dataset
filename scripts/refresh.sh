#!/usr/bin/env bash
# Refresh the dataset files from the live Model Radar site.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p data
curl -fsSL https://radar.revai.dev/data/models.csv    -o data/models.csv
curl -fsSL https://radar.revai.dev/data/snapshot.json -o data/snapshot.json
curl -fsSL https://radar.revai.dev/feed.xml           -o data/feed.xml
echo "Refreshed: $(wc -l < data/models.csv) CSV lines, snapshot $(wc -c < data/snapshot.json) bytes"
