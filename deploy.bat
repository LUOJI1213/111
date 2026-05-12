@echo off
REM Windows 一键部署脚本 (本地测试用)
chcp 65001 >nul
echo ======================================
echo   机场地面服务系统 - 一键启动
echo ======================================

cd /d "%~dp0"

echo.
echo [1/5] 检查环境...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo 错误: 请先安装 Docker Desktop
    echo 下载地址: https://www.docker.com/products/docker-desktop
    echo.
    pause
    exit /b 1
)
echo √ Docker 已安装

echo.
echo [2/5] 构建镜像...
docker-compose build

echo.
echo [3/5] 启动服务...
docker-compose up -d

echo.
echo [4/5] 等待服务就绪...
timeout /t 15 /nobreak >nul

echo.
echo [5/5] 服务启动完成！
echo.
echo ======================================
echo   🎉 系统已启动！
echo.
echo   前端地址: http://localhost:3000
echo   后端地址: http://localhost:8080
echo.
echo   查看日志: docker-compose logs -f
echo   停止服务: docker-compose down
echo ======================================
echo.
pause