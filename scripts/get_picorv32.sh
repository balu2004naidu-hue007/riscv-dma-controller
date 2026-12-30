#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
dir=third_party/picorv32
rev=ef203c2b0a3fb793280f5114941416c425c5b461
if [[ ! -e "$dir" ]]; then
  git clone --no-checkout https://github.com/YosysHQ/picorv32.git "$dir"
  git -C "$dir" checkout --detach "$rev"
fi
if [[ ! -e "$dir/.git" || "$(git -C "$dir" rev-parse HEAD)" != "$rev" || -n "$(git -C "$dir" status --porcelain)" ]]; then
  echo "Expected clean PicoRV32 at $rev. Preserve your work and move $dir aside before retrying." >&2
  exit 1
fi
echo "PicoRV32 $rev (see $dir/LICENSE)"
