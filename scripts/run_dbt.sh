#!/usr/bin/env bash
cd "$(dirname "$0")/.." || exit 1
mkdir -p logs
export PATH="$HOME/.local/bin:$PATH"
dbt deps
dbt build >> logs/run_dbt.log 2>&1
