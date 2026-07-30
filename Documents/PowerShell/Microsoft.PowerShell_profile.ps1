# ==========================
# PowerShell Profile
# ==========================

# Oh My Posh
oh-my-posh init pwsh --config $HOME\.config\ohmyposh.json | Invoke-Expression

# Terminal Icons
Import-Module Terminal-Icons -ErrorAction SilentlyContinue

# PSReadLine
Import-Module PSReadLine -ErrorAction SilentlyContinue

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Windows

# Optional: Better completion colors
Set-PSReadLineOption -Colors @{
    Command = '#4FC1FF'
    Parameter = '#C586C0'
    String = '#CE9178'
    Number = '#B5CEA8'
    Operator = '#D4D4D4'
}

# Folder color (PowerShell 7 only)
if ($PSStyle.FileInfo.Directory) {
    $PSStyle.FileInfo.Directory = "`e[38;5;39m"
}

# eza replacements
Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue

function ls {
    eza --icons @Args
}

function ll {
    eza -lh --icons @Args
}

function la {
    eza -lah --icons @Args
}

function lalala {
    eza -lah --icons @Args
    eza -lah --icons @Args
    eza -lah --icons @Args
}

function lt {
    eza --tree --icons @Args
}

Remove-Item Alias:cat -Force -ErrorAction SilentlyContinue

function cat {
    bat @Args
}

# Handy navigation
function .. { Set-Location .. }
function ... { Set-Location ../.. }
function .... { Set-Location ../../.. }

# Git shortcuts
function gs { git status }
function ga { git add @Args }
function gc { git commit @Args }
function gp { git push }
function gl { git log --oneline --graph --decorate --all }

# Clear screen
Set-Alias c clear
# Fastfetch on startup
if (Get-Command fastfetch -ErrorAction SilentlyContinue) {
    fastfetch
}
