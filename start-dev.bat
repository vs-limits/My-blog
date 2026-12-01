@echo off
chcp 65001 >nul
title Lynmeto's Blog - 本地实时预览服务
cd /d "%~dp0"

echo ==================================================
echo 正在同步 OneDrive 最新文章与图片并启动本地预览...
echo 预览地址: http://localhost:4321
echo 提示：在 Obsidian 保存文章后，再次运行本脚本或 deploy.bat 即可同步最新内容！
echo ==================================================
echo.

if exist "%~dp0sync-obsidian.ps1" (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync-obsidian.ps1"
)

call npm run dev
pause
