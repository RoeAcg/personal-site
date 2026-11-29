@echo off
chcp 65001 >nul
cd /d "%~dp0"
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo [错误] 尚未绑定你的 GitHub 仓库 origin！
    echo 请先在终端执行：git remote add origin https://github.com/你的用户名/personal-site.git
    pause
    exit /b 1
)
echo 正在同步最新内容到 GitHub ...
git add .
git commit -m "docs: update notes %date:~0,10% %time:~0,8%"
git push -u origin HEAD
echo 完成！GitHub Actions 将在 1-2 分钟内自动更新你的网页。
pause
