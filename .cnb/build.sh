#!/usr/bin/env bash
set -euo pipefail
mkdir -p artifacts
export PATH="/usr/local/go/bin:${PATH}"
command -v go >/dev/null || { echo "go not found in PATH"; exit 1; }
go version
if [ -f go.mod ]; then
  go test ./...
  go build ./...
  name="$(basename "$(go list -m)")"
  if [ "$(go list -f '{{.Name}}' . 2>/dev/null || true)" = "main" ]; then
    go build -o "artifacts/${name}" .
  else
    main_pkgs="$(go list -f '{{if eq .Name "main"}}{{.ImportPath}}{{end}}' ./... 2>/dev/null || true)"
    if [ -n "${main_pkgs}" ]; then
      for pkg in ${main_pkgs}; do
        go build -o "artifacts/$(basename "${pkg}")" "${pkg}"
      done
    else
      echo "no main package; archive sources after go test/build"
      tar -czf "artifacts/${name}-src.tar.gz" --exclude=.git --exclude=artifacts .
    fi
  fi
else
  echo "no go.mod; skip tests, archive sources"
  tar -czf artifacts/go-src.tar.gz --exclude=.git --exclude=artifacts .
fi
ls -la artifacts
