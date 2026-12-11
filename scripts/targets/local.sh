#!/bin/bash

REPO_DIR="$1"
SYNC="${2:-false}"  
DEPS_DIR="$REPO_DIR"

source "$REPO_DIR/scripts/lib/clone_deps.sh"
source "$REPO_DIR/scripts/lib/install_tinyspline.sh"
source "$REPO_DIR/scripts/lib/build_workspace.sh"

echo "=== Setup: Local ==="

source /opt/ros/humble/setup.bash

echo "[rosdep] Installing workspace dependencies..."
[ -f /etc/ros/rosdep/sources.list.d/20-default.list ] || sudo rosdep init
rosdep update

rosdep install \
    --from-paths "$REPO_DIR/workspace/src" \
    --ignore-src \
    --rosdistro "$ROS_DISTRO" \
    -r -y

clone_deps         "$DEPS_DIR" "$REPO_DIR" "$SYNC"
install_tinyspline "$REPO_DIR" "sudo"
build_workspace "$REPO_DIR/workspace" "$SHELL_TYPE"
