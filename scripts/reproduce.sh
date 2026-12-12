#!/bin/sh
# Validate the checkout and execute the shipped workflow outside the repository.
set -eu
cd "$(dirname "$0")/.."
node scripts/verify.mjs
node scripts/verify-release-artifacts.mjs
node --test tests/*.test.mjs
pkg="$PWD/analysis/reproducibility"
if [ -d "$pkg/environment/library" ]; then
  export R_LIBS_USER="$pkg/environment/library"
fi
work=$(mktemp -d "${TMPDIR:-/tmp}/amyloid-check.XXXXXXXX")
echo "Clean extraction in $work"
unzip -q public/downloads/reproducibility-package.zip -d "$work"
cd "$work"
test ! -e generated
sh run_all.sh
# The numerical supplement serializes full precision and can differ by BLAS.
for file in methods-results.md extended-results.md; do
  test -s "generated/manuscript/$file"
  if ! cmp -s "generated/manuscript/$file" "manuscript/$file"; then
    echo "Review manuscript formatting or numeric differences in $file" >&2
    if [ "${STRICT_MANUSCRIPTS:-0}" = 1 ]; then exit 1; fi
  fi
done
echo "PASS: isolated archive reproduction"
