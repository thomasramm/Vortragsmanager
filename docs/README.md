# Handbuch für Vortragsmanager DeLuxe 1.1

[Online lesen](https://thomasramm.github.io/Vortragsmanager/)

GitHub Pages erstellt das Handbuch direkt aus diesem Ordner mit dem eingebauten Jekyll. Layout, Navigation, Styles und Suche liegen im Repository. Es gibt keine eigene Gemfile und kein externes Theme.

Für die lokale Vorschau im Projektordner `generate_page.cmd` starten. Dafür ist PowerShell 7 nötig. Alternativ erstellt `./Handbuch-Vorschau.ps1 -OhneBrowser` die Vorschau ohne Browserstart. Das Ergebnis in `.handbuch-vorschau` verwendet den Markdown-Renderer von PowerShell und kann in Details von GitHub Pages abweichen.

Kapitel liegen als Markdown-Dateien in diesem Ordner. Den bisherigen `permalink` bei Änderungen beibehalten. Neue Kapitel in `_data/navigation.yml` eintragen. Das Layout unter `_layouts` verwendet die Bausteine aus `_includes`. Die Suche berücksichtigt alle Kapitel automatisch.
