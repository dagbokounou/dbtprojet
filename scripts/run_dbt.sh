#!/usr/bin/env bash
cd "$(dirname "$0")/.." || exit 1
mkdir -p logs
export PATH="$HOME/.local/bin:$PATH"
dbt deps
dbt build 2>&1 | tee -a logs/run_dbt.log
dbt docs generate 2>&1 | tee -a logs/run_dbt.log
