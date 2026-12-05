#!/usr/bin/env bash
set -euo pipefail
test "$(uname -s)" = Linux
node --version
git --version
python3 --version
npm run check
npm test
