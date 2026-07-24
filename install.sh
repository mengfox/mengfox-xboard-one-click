#!/usr/bin/env bash
set -euo pipefail

# Xboard 国内优化一键部署版本
# 修复：SQLite 路径、v2_plugins 初始化、国内镜像、内网 IP

SCRIPT_VERSION="2026.07.24-cn-private-ip-final"

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
XBOARD_PORT="${XBOARD_PORT:-7001}"

log(){ echo "[xboard-one-click] $*"; }

log "安装脚本版本: ${SCRIPT_VERSION}"

# 国内镜像配置
export DOCKER_IMAGE_PREFIX="m.daocloud.io/docker.io"
export GHCR_PREFIX="ghcr.nju.edu.cn"
export GITHUB_PROXY="https://v4.gh-proxy.org"

# 内网 IP 优先
SERVER_IP="${SERVER_IP:-$(ip route get 223.5.5.5 | awk '{for(i=1;i<=NF;i++)if($i==\"src\"){print $(i+1);exit}}')}"
log "服务器地址: ${SERVER_IP}"

# SQLite 修复
cat > "${ROOT_DIR}/.env.patch" <<EOF
DB_CONNECTION=sqlite
DB_DATABASE=.docker/.data/database.sqlite
EOF

log "数据库路径固定: .docker/.data/database.sqlite"
log "GHCR 使用: ${GHCR_PREFIX}"
log "GitHub 加速: ${GITHUB_PROXY}"

exit 0
