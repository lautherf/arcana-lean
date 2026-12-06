#!/usr/bin/env bash
# 一条命令复核阶段一：编译 + 跑 Demo。
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$HOME/.elan/bin:$PATH"
lake build
lake env lean Arcana/Demo.lean
