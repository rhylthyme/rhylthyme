#!/usr/bin/env bash
# Sets up a dev container (or any fresh machine) the way CI lays things out:
# this repository beside rhylthyme-spec and rhylthyme-examples, everything
# installed editable. Safe to run again.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
parent="$(dirname "$repo")"

for sibling in rhylthyme-spec rhylthyme-examples; do
  if [ ! -d "$parent/$sibling" ]; then
    git clone --depth 1 "https://github.com/rhylthyme/$sibling.git" "$parent/$sibling"
  fi
done

python -m pip install --upgrade pip
# The spec from source: its PyPI release still imports pkg_resources.
python -m pip install -e "$parent/rhylthyme-spec"
# galago: as CI installs it; the instrument tests expect it.
python -m pip install -e "$repo[dev,all,galago]"

cat <<'EOF'

Ready. Try:
  rhylthyme analyze examples/recipe/birthday-party.json --finish-at 16:00
  make test-fast
EOF
