#!/usr/bin/env bash
set -euo pipefail
# CNB 官方制品类型目前没有 Go module 仓库，默认发附件。不要编造 registry URL。
ls -la artifacts
echo "go overlay: upload artifacts via cnbcool/attachments"
