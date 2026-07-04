$ErrorActionPreference = "Stop"

Set-Location -LiteralPath $PSScriptRoot

$logPath = Join-Path $PSScriptRoot "git_setup_log.txt"
"Git setup started: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Out-File -FilePath $logPath -Encoding utf8

$gitUserName = "murakami190-max"
$gitUserEmail = "murakami190-max@users.noreply.github.com"
$repoUrl = "https://github.com/murakami190-max/codex-workspace.git"
$safeRepoPath = ($PSScriptRoot -replace "\\", "/")

function Run-Step {
    param(
        [string]$Label,
        [scriptblock]$Command
    )

    Write-Host ""
    Write-Host "== $Label =="
    "== $Label ==" | Out-File -FilePath $logPath -Encoding utf8 -Append
    & $Command 2>&1 | Tee-Object -FilePath $logPath -Append
}

try {
    Run-Step "Initialize Git" { git -C $PSScriptRoot init }
    Run-Step "Mark this folder as safe for Git" {
        git config --global --add safe.directory $safeRepoPath
    }
    Run-Step "Rename branch to main" { git -C $PSScriptRoot branch -M main }
    Run-Step "Add files" { git -C $PSScriptRoot add . }
    Run-Step "Create first commit" {
        git -C $PSScriptRoot `
            -c user.name="$gitUserName" `
            -c user.email="$gitUserEmail" `
            commit -m "Initial Codex workspace setup"
    }
    Run-Step "Set GitHub remote" {
        git -C $PSScriptRoot remote remove origin 2>$null
        git -C $PSScriptRoot remote add origin $repoUrl
    }
    Run-Step "Push to GitHub" { git -C $PSScriptRoot push -u origin main }

    Write-Host ""
    Write-Host "DONE: First upload to GitHub completed."
    "DONE: First upload to GitHub completed." | Out-File -FilePath $logPath -Encoding utf8 -Append
}
catch {
    Write-Host ""
    Write-Host "STOPPED: Setup failed. Please show this window or git_setup_log.txt to Codex."
    Write-Host $_
    "ERROR: $_" | Out-File -FilePath $logPath -Encoding utf8 -Append
}

Write-Host ""
Write-Host "Log file: $logPath"
Pause
