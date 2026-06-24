# Gummiente -> GitHub
# Pusht das Projekt zu https://github.com/DSZGmbH/Gummiente.git
# Ausfuehren in VS Code: Terminal > Aufgabe ausfuehren... > "Gummiente: Auf GitHub pushen"
# oder direkt im Terminal:  powershell -ExecutionPolicy Bypass -File .\push-to-github.ps1

Set-Location -Path $PSScriptRoot
$repo = "https://github.com/DSZGmbH/Gummiente.git"

# Git vorhanden?
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git ist nicht installiert. Bitte von https://git-scm.com/download/win installieren." -ForegroundColor Red
    exit 1
}

# Repository initialisieren (falls noch nicht geschehen)
if (-not (Test-Path ".git")) {
    git init | Out-Null
    Write-Host "Neues Git-Repository angelegt."
}

# Aenderungen aufnehmen
git add .
git commit -m "Update Gummiente" 2>$null
if ($LASTEXITCODE -ne 0) { Write-Host "Keine neuen Aenderungen zum Committen - fahre fort." }

# Branch auf main
git branch -M main

# Remote "origin" setzen oder aktualisieren
$remotes = git remote
if ($remotes -notcontains "origin") {
    git remote add origin $repo
} else {
    git remote set-url origin $repo
}

# Hochladen
Write-Host ""
Write-Host "Pushe zu $repo ..." -ForegroundColor Cyan
git push -u origin main

Write-Host ""
if ($LASTEXITCODE -eq 0) {
    Write-Host "Fertig! Online unter: https://github.com/DSZGmbH/Gummiente" -ForegroundColor Green
} else {
    Write-Host "Push fehlgeschlagen - meist wegen der Anmeldung." -ForegroundColor Yellow
    Write-Host "Bei der Abfrage als Passwort einen Personal Access Token verwenden:"
    Write-Host "GitHub > Settings > Developer settings > Personal access tokens (Scope: repo)."
}
