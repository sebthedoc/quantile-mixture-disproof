#!/bin/sh
# Builds the four Lean files with the pinned toolchain and Mathlib and prints the axiom report.
# Run "lake exe cache get" once before the first use.
set -e
cd "$(dirname "$0")"
lake build
