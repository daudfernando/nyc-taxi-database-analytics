#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

mkdir -p data/raw logs query_results/csv query_results/markdown

echo "$(date '+%Y-%m-%d %H:%M:%S') - Starting PostgreSQL"
docker compose up -d db

echo "$(date '+%Y-%m-%d %H:%M:%S') - Building pipeline image"
docker compose build pipeline

echo "$(date '+%Y-%m-%d %H:%M:%S') - Running database pipeline"
docker compose run --rm pipeline

echo "$(date '+%Y-%m-%d %H:%M:%S') - Pipeline completed"
