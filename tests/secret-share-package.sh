#!/usr/bin/env bash
# Install and uninstall on a disposable CI runner.
set -euo pipefail
formula=juanfontes/tap/secret-share
brew install "$formula"
brew test "$formula"

binary="$(brew --prefix)/bin/secret-share"
state="$(mktemp -d)"
"$binary" --port 51986 --data-dir "$state" &
pid=$!
trap 'kill "$pid" 2>/dev/null || true' EXIT
curl --fail --silent --show-error --retry 5 --retry-connrefused --max-time 5 \
  http://127.0.0.1:51986/healthz | grep -qx ok
"$binary" check --port 51986
"$binary" doctor --port 51986 --data-dir "$state"
test -s "$state/secret.key"
test -s "$state/secrets.db"
kill "$pid"
wait "$pid"
trap - EXIT

brew uninstall "$formula"
test ! -e "$binary"
test -s "$state/secret.key"
test -s "$state/secrets.db"
