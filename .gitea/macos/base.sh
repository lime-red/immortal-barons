#!/bin/bash
# Base VM for Immortal Barons' macOS CI: the Xcode image plus Go. Built once per change of
# this file by common/macos-ci's bin/tart-ci (the base is named after its hash), so bump
# GO_VERSION/GO_SHA256 here when go.mod's `toolchain` line moves. A newer toolchain than
# this still works in the meantime (ci.sh sets GOTOOLCHAIN=auto), it just downloads per run.
set -euo pipefail
GO_VERSION=1.26.11
GO_SHA256=e3a42e67a7a8acf450ebada2b074c7ca863000ca514907b7185b45e8f5cdff57   # go1.26.11.darwin-arm64.tar.gz

curl -fsSL -o /tmp/go.tgz "https://go.dev/dl/go${GO_VERSION}.darwin-arm64.tar.gz"
echo "$GO_SHA256  /tmp/go.tgz" | shasum -a 256 -c
sudo rm -rf /usr/local/go
sudo tar -C /usr/local -xzf /tmp/go.tgz
rm -f /tmp/go.tgz
/usr/local/go/bin/go version
