@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo 正在启动本地预览，构建完成后请访问 http://localhost:8080 ...
npx quartz build --serve
pause
