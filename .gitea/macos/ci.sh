#!/bin/bash
# Immortal Barons on macOS, run inside a throwaway Tart VM on the build Mac by
# common/macos-ci (bin/tart-ci), from .gitea/workflows/macos.yml. cwd = the source.
#
# The macOS legs of upstream's .github/workflows/ci.yml: build-test (macos-latest) and
# sysop-panel (macos-latest). -race and GOARCH=386 stay with the Linux job (gitea-ci.yml);
# they add nothing here. What macOS adds is running the tests natively (flock, ptys, x/term,
# paths and time behave differently) and building the Gio sysop panel with cgo and Xcode.
set -euo pipefail
export PATH="/usr/local/go/bin:$HOME/go/bin:$PATH"
# Fetch the exact toolchain if go.mod asks for a newer one than base.sh installed.
export GOTOOLCHAIN=auto

go version
sw_vers -productVersion | sed 's/^/macOS /'

echo '== gofmt (must be clean)'
out="$(gofmt -l .)"
if [ -n "$out" ]; then echo "gofmt needed on:"; echo "$out"; exit 1; fi

echo '== go vet'
go vet ./...
echo '== go build'
go build ./...
echo '== go test'
go test ./...

echo '== sysop panel (cmd/ib-sysop): go vet, build, test'
cd cmd/ib-sysop
go vet ./...
go build ./...
go test ./...
