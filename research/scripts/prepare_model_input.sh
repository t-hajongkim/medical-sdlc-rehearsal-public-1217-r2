#!/usr/bin/env bash
set -euo pipefail
exec python -m harness.demo_model.densenet run --preset view --out "$2"
