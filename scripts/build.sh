#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$repo_dir"

dotnet build "$repo_dir/src/DotKtX.Experimental.LspSupport/DotKtX.Experimental.LspSupport.csproj" \
  --configuration Release "$@"
