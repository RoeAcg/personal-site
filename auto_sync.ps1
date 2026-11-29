# 静默自动同步个人网站到 GitHub（仅在有真实改动或远端更新时执行）
$ErrorActionPreference = "Continue"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$LogFile = Join-Path $RepoDir "auto_sync.log"

function Write-Log($msg) {
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $LogFile -Value "[$ts] $msg" -Encoding UTF8
    # 防止日志文件无限增长（超过 200 行自动保留最新 100 行）
    if ((Test-Path $LogFile) -and ((Get-Content $LogFile).Count -gt 200)) {
        (Get-Content $LogFile | Select-Object -Last 100) | Set-Content $LogFile -Encoding UTF8
    }
}

Set-Location $RepoDir

# 检查是否为 git 仓库且存在 origin
git remote get-url origin *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Log "ERROR: origin remote not found."
    exit 1
}

# 1. 拉取远端元数据
git fetch origin main *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Log "WARN: git fetch failed (network offline or unreachable)."
    exit 0
}

# 2. 检查本地是否有改动
$status = git status --porcelain
$hasLocalChanges = -not [string]::IsNullOrWhiteSpace($status)

if ($hasLocalChanges) {
    $tsCommit = Get-Date -Format "yyyy-MM-dd HH:mm"
    git add -A *> $null
    git commit -m "docs: auto sync notes ($tsCommit)" *> $null
    if ($LASTEXITCODE -eq 0) {
        Write-Log "Committed local changes."
    }
}

# 3. 对比本地与远端差异
$ahead = (git rev-list --count origin/main..HEAD 2>$null)
$behind = (git rev-list --count HEAD..origin/main 2>$null)

if ([int]$behind -gt 0) {
    git pull --rebase origin main *> $null
    if ($LASTEXITCODE -ne 0) {
        git rebase --abort *> $null
        Write-Log "ERROR: rebase conflict detected, aborted safely."
        exit 1
    }
    Write-Log "Pulled $behind remote commit(s)."
}

if ([int]$ahead -gt 0 -or $hasLocalChanges) {
    git -c http.postBuffer=524288000 push origin main *> $null
    if ($LASTEXITCODE -eq 0) {
        Write-Log "Pushed changes to origin/main successfully."
    } else {
        Write-Log "WARN: git push failed, will retry next cycle."
    }
} else {
    Write-Log "No changes (up to date)."
}
