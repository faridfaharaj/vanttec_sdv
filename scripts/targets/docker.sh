#!/bin/bash

REPO_DIR="${1:-/workspace}"
SHELL_TYPE="${2:-bash}"
DEPS_DIR="/opt/vanttec_deps"

SETUP_FILE="install/setup.$SHELL_TYPE"

source "$REPO_DIR/scripts/lib/install_tinyspline.sh"
source "$REPO_DIR/scripts/lib/build_workspace.sh"

echo "=== 🐳 Setup: Docker ==="

if [ -z "$(ls -A "$REPO_DIR/src/deps/navpilot-framework" 2>/dev/null)" ]; then
  echo -e "\033[31m[error] Dependencies missing. On the host run: git submodule update --init\033[0m" >&2
  return 1 2>/dev/null || exit 1
fi

install_tinyspline "/opt" ""    
build_workspace "$REPO_DIR" "$SHELL_TYPE"
