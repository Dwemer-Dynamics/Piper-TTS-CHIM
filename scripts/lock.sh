#!/bin/bash
# Regenerate the hashed uv lock files that ddistro_component installs from.
# The cu130 lock swaps onnxruntime for onnxruntime-gpu, so it is complete and installs with --no-deps.
# Usage: scripts/lock.sh [path/to/uv]   (uv 0.13.15, the version DwemerDistro Core pins)
set -euo pipefail

cd "$(dirname "$0")/.."
uv="${1:-uv}"
common=(--quiet --python-version 3.11 --python-platform x86_64-manylinux_2_28 --generate-hashes --no-header --no-annotate)
"$uv" pip compile "${common[@]}" --torch-backend cpu locks/cpu.in -o locks/cpu.txt
"$uv" pip compile "${common[@]}" --torch-backend cu130 --excludes locks/cu130-excludes.txt locks/cu130.in -o locks/cu130.txt
