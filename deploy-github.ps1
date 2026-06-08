# Git init + commit for GitHub Pages
# Run: .\deploy-github.ps1

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host ""
Write-Host "coord-distance-calculator - GitHub Pages prep" -ForegroundColor Cyan
Write-Host "Dir: $PSScriptRoot"
Write-Host ""

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "git not found. Install Git for Windows first." -ForegroundColor Red
    exit 1
}

if (-not (Test-Path .git)) {
    git init
    git branch -M main
    Write-Host "git init done (branch main)" -ForegroundColor Green
} else {
    Write-Host "Already a git repo, skip init" -ForegroundColor DarkGray
}

git add -A
$status = git status --porcelain
if (-not $status) {
    Write-Host "Nothing to commit." -ForegroundColor Yellow
} else {
    git commit -m "deploy: WGS84 coordinate distance calculator static site"
    Write-Host "Committed." -ForegroundColor Green
}

Write-Host ""
Write-Host "Next on GitHub website:" -ForegroundColor Yellow
Write-Host "  1. https://github.com/new"
Write-Host "  2. Repo name: coord-distance-calculator"
Write-Host "  3. Public repo (free GitHub Pages)"
Write-Host "  4. Do NOT add README (files already here)"
Write-Host ""
Write-Host "Then in this folder (replace YOUR_USER):" -ForegroundColor Yellow
Write-Host "  git remote add origin https://github.com/YOUR_USER/coord-distance-calculator.git"
Write-Host "  git push -u origin main"
Write-Host ""
Write-Host "Enable Pages: Settings > Pages > Branch main / folder root" -ForegroundColor Yellow
Write-Host ""
Write-Host "Live URL (after 1-2 min):" -ForegroundColor Green
Write-Host "  https://YOUR_USER.github.io/coord-distance-calculator/"
Write-Host ""
