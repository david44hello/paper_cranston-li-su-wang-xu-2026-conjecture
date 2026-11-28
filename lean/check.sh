#!/usr/bin/env bash
# Checks the Lean proof: downloads Mathlib's prebuilt files, builds the proof, checks it, prints the result.
# Author: Dave Goel. Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0; see LICENSE.
set -euo pipefail
cd "$(dirname "$0")"
if [[ "${CHECK_SKIP_CACHE_GET:-0}" != 1 ]]; then
    lake exe cache get
else
    echo "check.sh: CHECK_SKIP_CACHE_GET=1: not running lake exe cache get"
fi
bash scripts/check.sh
