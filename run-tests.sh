#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
CRUSH_RUN="${CRUSH_RUN:-/workspace/bin/release/crush-run}"
CRUSH_TEST_SRC="${CRUSH_TEST_SRC:-$ROOT/../crush-test/src}"

CAPS="$("$CRUSH_RUN" caps "$ROOT/src/template.crush")"
if echo "$CAPS" | grep -qE "needs these grants to run:"; then
    echo "FAIL: template.crush must require zero capabilities"
    exit 1
fi
echo "OK: template.crush requires zero capabilities"
"$CRUSH_RUN" run -L "$ROOT/src" -L "$CRUSH_TEST_SRC" --max-steps 50000000 "$ROOT/tests/test_template.crush" < /dev/null
(cd "$ROOT" && /workspace/bin/release/crush-pkg check)
