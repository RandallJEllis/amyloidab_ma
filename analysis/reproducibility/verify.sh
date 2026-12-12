#!/bin/sh
set -eu

PACKAGE_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$PACKAGE_ROOT"

if [ -d "$PACKAGE_ROOT/environment/library" ]; then
  export R_LIBS_USER="$PACKAGE_ROOT/environment/library"
fi
mkdir -p generated
Rscript code/04_verify_outputs.R
node code/05_verify_evidence.mjs
printf '%s\n' 'PASS: primary, extended, audit and companion tables and website evidence registry match the published package.' | tee generated/verification-report.txt
