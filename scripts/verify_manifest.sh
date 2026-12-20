#!/usr/bin/env bash
set -euo pipefail
HOME_DIR="${HOME}"
MANIFEST="$HOME_DIR/openroot/state/showcase/release-manifest-20261219T092700Z.json"
EXPECTED_SHA="d1f523d4cb9c42ba33f4086996f381280692de4875881eabc2fdd173bb3af566"
if [ ! -f "$MANIFEST" ]; then
  echo "MISSING_MANIFEST $MANIFEST" >&2
  exit 1
fi
ACTUAL_SHA=$(sha256sum "$MANIFEST" | awk '{print $1}')
if [ "$ACTUAL_SHA" != "$EXPECTED_SHA" ]; then
  echo "MANIFEST_SHA_MISMATCH expected=$EXPECTED_SHA actual=$ACTUAL_SHA" >&2
  exit 1
fi
echo "MANIFEST_OK $MANIFEST ($ACTUAL_SHA)"
