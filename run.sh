#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cli=""
for candidate in \
  "$DIR/requests-cli-linux-amd64" \
  "$DIR/libs/requests-cli-linux-amd64" \
  "$DIR/../requests/libs_dist/requests-cli-linux-amd64" \
  "$DIR/../../../requests/libs_dist/requests-cli-linux-amd64" \
  "$(command -v requests-cli-linux-amd64 2>/dev/null || true)"
do
  if [ -n "$candidate" ] && [ -x "$candidate" ]; then
    cli="$candidate"
    break
  fi
done
if [ -z "$cli" ]; then
  echo "ERROR: requests-cli-linux-amd64 not found" >&2
  echo "Searched in:" >&2
  echo "  $DIR/requests-cli-linux-amd64" >&2
  echo "  $DIR/libs/requests-cli-linux-amd64" >&2
  echo "  $DIR/../requests/libs_dist/requests-cli-linux-amd64" >&2
  echo "  $DIR/../../../requests/libs_dist/requests-cli-linux-amd64" >&2
  echo "  PATH" >&2
  exit 1
fi
case "${1:-}" in
  version)
    "$cli" version
    ;;
  request)
    shift
    "$cli" request "$@"
    ;;
  *)
    echo "Usage: $0 <version|request> [args...]" >&2
    exit 1
    ;;
esac
