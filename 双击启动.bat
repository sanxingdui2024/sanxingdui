@echo off
chcp 65001 >nul
title 古蜀奇遇 · 三星堆
cd /d "%~dp0"

echo ================================
echo   古蜀奇遇 · 三星堆 - 启动中...
echo ================================

REM 方式一：直接打开网页（推荐，无需任何依赖）
echo [方式一] 直接打开网页...
start "" "index.html"

REM 方式二：如果有 Python，启动本地服务器（视频加载更稳定）
where python >nul 2>&1
if %errorlevel% equ 0 (
    echo [方式二] 检测到 Python，启动本地服务器...
    start "" python -m http.server 5174
    timeout /t 2 /nobreak >nul
    start "" "http://localhost:5174"
    echo 服务器已启动: http://localhost:5174
) else (
    echo 未检测到 Python，已通过方式一直接打开网页。
    echo 如页面显示异常，请安装 Python 后重新运行。
)

echo.
echo 启动完成！
timeout /t 3 /nobreak >nul
