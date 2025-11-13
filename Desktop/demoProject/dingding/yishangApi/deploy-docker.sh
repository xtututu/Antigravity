#!/bin/bash

# Docker部署脚本
set -e

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

# 构建Docker镜像
build_docker() {
    log "构建Docker镜像..."
    docker build -t new-api:latest .
}

# 停止并删除旧容器
stop_old_container() {
    log "停止旧容器..."
    docker stop new-api-container || true
    docker rm new-api-container || true
}

# 启动新容器
start_new_container() {
    log "启动新容器..."
    docker run -d \
        --name new-api-container \
        -p 3000:3000 \
        -v $(pwd)/data:/data \
        -v $(pwd)/logs:/app/logs \
        --restart unless-stopped \
        new-api:latest
}

# 清理无用镜像
cleanup() {
    log "清理无用镜像..."
    docker image prune -f
}

# 主函数
main() {
    log "开始Docker部署..."
    
    build_docker
    stop_old_container
    start_new_container
    cleanup
    
    log "Docker部署完成！"
    log "服务地址: http://localhost:3000"
}

main "$@"