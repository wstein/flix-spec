#!/usr/bin/env bash
# Compare the released 0.80 and 0.81 compilers on FLIX-0002.
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: bash tools/oracle/check-namemath-history.sh FLIX_0_80_JAR FLIX_0_81_JAR" >&2
  exit 2
fi
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
old="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
new="$(cd "$(dirname "$2")" && pwd)/$(basename "$2")"
test "$(shasum -a 256 "$old" | cut -d ' ' -f 1)" = 0e9dec1e93071ada5eaba2e187499f0880b574e7e4ef62937d6f31c661c1fda0
test "$(shasum -a 256 "$new" | cut -d ' ' -f 1)" = 8adc20d60e2a6227aa167782448032eb17a87b5591af7a40c18f3289732c9b74
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
repro="$root/defects/reproducers/math-name-binary-operator.flix"
if (cd "$work" && java -jar "$old" check --Xlib nix "$repro") >"$work/old.log" 2>&1; then
  echo '0.80 unexpectedly accepted the reproducer' >&2
  exit 1
fi
grep -Fq 'Expr.Binary operator not recognized' "$work/old.log"
(cd "$work" && java -jar "$new" check --Xlib nix "$repro") >"$work/new.log" 2>&1
echo 'FLIX-0002: 0.80 crashes; 0.81 checks successfully'
