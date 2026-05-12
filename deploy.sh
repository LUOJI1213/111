#!/bin/bash
# 一键部署脚本 (本地测试用)
set -e

echo "======================================"
echo " 机场地面服务系统 - 一键启动"
echo "======================================"

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "[1/5] 检查环境..."
command -v docker >/dev/null 2>&1 || { echo >&2 "请先安装 Docker: https://www.docker.com"; exit 1; }
command -v docker-compose >/dev/null 2>&1 || { echo >&2 "请先安装 Docker Compose"; exit 1; }

echo "✓ Docker 已安装"

echo ""
echo "[2/5] 构建镜像..."
cd "$PROJECT_DIR"
docker-compose build

echo ""
echo "[3/5] 启动服务..."
docker-compose up -d

echo ""
echo "[4/5] 等待服务就绪..."
sleep 10

echo ""
echo "[5/5] 服务启动完成！"
echo ""
echo "======================================"
echo "  🎉 系统已启动！"
echo ""
echo "  前端地址: http://localhost:3000"
echo "  后端地址: http://localhost:8080"
echo ""
echo "  查看日志: docker-compose logs -f"
echo "  停止服务: docker-compose down"
echo "======================================"