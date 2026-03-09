#!/usr/bin/env bash

set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if command -v gomarkdoc >/dev/null 2>&1; then
	exec gomarkdoc --output doc.md ./...
fi

echo "gomarkdoc not found on PATH; using pinned go run fallback" >&2
exec go run github.com/princjef/gomarkdoc/cmd/gomarkdoc@v1.1.0 --output doc.md ./...
