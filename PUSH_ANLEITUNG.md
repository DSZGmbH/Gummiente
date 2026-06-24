# Auf GitHub pushen – Anleitung

## Variante A: Per VS-Code-Aufgabe (am einfachsten)

1. Ordner in VS Code öffnen (oder `Gummiente.code-workspace` doppelklicken).
2. Menü **Terminal → Aufgabe ausführen…** (oder `Strg+Umschalt+P` → „Run Task").
3. **„Gummiente: Auf GitHub pushen"** wählen.
4. Bei der Anmeldung als **Passwort einen Personal Access Token** eingeben (siehe unten).

## Variante B: Im VS-Code-Terminal von Hand

```bash
git init
git add Gummiente.html
git commit -m "Gummiente: Top-Down Sammelspiel"
git remote add origin https://github.com/DSZGmbH/Gummiente.git
git branch -M main
git push -u origin main
```

## Anmeldung – Personal Access Token

GitHub akzeptiert kein normales Passwort mehr. Wenn beim Push nach Username/Passwort
gefragt wird:

1. GitHub → **Settings → Developer settings → Personal access tokens → Tokens (classic)**.
2. **Generate new token**, Häkchen bei **`repo`** setzen, Token kopieren.
3. Beim Push: Username = dein GitHub-Name, **Passwort = der Token**.

Tipp: Mit der GitHub CLI einmalig `gh auth login` ausführen – danach läuft der Push
ohne Token-Eingabe.

## Falls `git init` meckert

Sollte ein unvollständiger `.git`-Ordner existieren: einmal löschen (versteckte Dateien
einblenden) und neu starten.
