#!/bin/bash

# 部署脚本 - 适用于Linux服务器
set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 日志函数
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

error() {
    echo -e "${RED}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

# 检查必要命令
check_commands() {
    local commands=("git" "go" "node" "npm")
    for cmd in "${commands[@]}"; do
        if ! command -v "$cmd" &> /dev/null; then
            error "命令 $cmd 未安装，请先安装"
            exit 1
        fi
    done
    log "所有必要命令检查通过"
}

# 拉取最新代码
pull_latest_code() {
    log "拉取最新代码..."
    git fetch origin
    git reset --hard origin/main
    git pull origin main
}

# 构建前端
build_frontend() {
    log "构建前端..."
    cd web
    npm install
    npm run build
    cd ..
}

# 构建后端
build_backend() {
    log "构建后端..."
    go mod tidy
    go build -o new-api
}

# 重启服务
restart_service() {
    log "重启服务..."
    sudo systemctl stop new-api || true
    sleep 2
    sudo systemctl start new-api
    sudo systemctl status new-api
}

# 主函数
main() {
    log "开始部署 New API..."
    
    check_commands
    pull_latest_code
    build_frontend
    build_backend
    restart_service
    
    log "部署完成！"
    log "服务地址: http://localhost:3000"
}

# 执行主函数
main "$@"