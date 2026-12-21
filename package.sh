#!/bin/bash
set -euo pipefail
project="$(cd -- "$(dirname -- "$0")" && pwd)"
base=${SIGNER_DIR:-"$project/../../signer"}
exec bash "$base/rsc/native-messaging/host-linux/package.sh" "${1:-deb}" "$project"
