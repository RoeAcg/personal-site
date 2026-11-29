@echo off
chcp 65001 >nul
set "SCRIPT_PATH=%~dp0auto_sync.ps1"
echo 正在注册 Windows 定时任务 PersonalSiteAutoSync（每 2 小时静默自动同步一次）...
schtasks /Create /F /SC HOURLY /MO 2 /TN "PersonalSiteAutoSync" /TR "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File \"%SCRIPT_PATH%\""
if %errorlevel%==0 (
    echo [成功] 已注册！以后只要你在 Obsidian 里写了新笔记，系统每 2 小时会自动静默同步到 GitHub。
    echo 日志查看：%~dp0auto_sync.log
) else (
    echo [失败] 注册定时任务失败，请右键以管理员身份运行重试。
)
pause
