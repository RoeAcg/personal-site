@echo off
chcp 65001 >nul
schtasks /Delete /F /TN "PersonalSiteAutoSync"
if %errorlevel%==0 (
    echo [成功] 已取消定时自动同步任务 PersonalSiteAutoSync。
) else (
    echo [提示] 未找到任务 PersonalSiteAutoSync 或已删除。
)
pause
