# Kleinere Einmündungszeugen · Prüfentwurf

Projektleitung und vorgesehener Autor Stevan Menicanin. Bitte zuerst article/DE.pdf lesen. Der Kern ist Satz 1, keine Lösung der Collatz-Vermutung. Die Vergleichsrechnung in §7 und die logarithmische Folgerung sind Papierbeweise. KI-Einsatz siehe §6.

## Prüfung

Im Paketstamm mit Python 3.11 oder neuer ohne Optimierung prüfen. Für Lean werden Git, Elan, Netzwerkzugang beim ersten Abruf und Speicherplatz für Mathlib benötigt. Das Manifest enthält feste Git-Revisionen. Kein lake update ausführen. Für die PDF-Erstellung genügt eine LaTeX-Installation mit pdfLaTeX, BibTeX, AMS-Mathematik, geometry, url und T1-Schriften. Für Englisch DE durch EN ersetzen.

```
python verify.py
cd lean
lake exe cache get
lake build CollatzFormal
lake env lean Audit.lean
cd ../article
pdflatex DE
bibtex DE
pdflatex DE
pdflatex DE
```

Die Axiomausgaben mit axioms.txt vergleichen. kernel.json hält den separaten Test des Exports fest. Optionale Nachprüfung nach dem Build im Ordner lean mit python ../kernel.py bei installiertem leanexport und nanoda_bin im Suchpfad. Die Negativkontrolle muss propext ablehnen. Der Pakettest nutzte vorinstallierte externe Bibliotheken. Das Paket enthält keine fremden Binärbibliotheken. SHA256SUMS deckt das Manifest und alle Nutzdateien ab.

## Abhängigkeiten

- Definitions → Copy45 (pull, copyBack)
- Definitions + Mathlib.Data.Nat.ModEq → Prefix45 (binary, simultaneous, starts)
- Copy45 + Prefix45 → Adaptive45 (alignment → blocked → obstruction → fixedPair, noFunctions → noAdaptive)
- Lean 4.36.0 · mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842
- control.py → control.json (1333 Starts, 14521 Fenster einschließlich Unterfenstern)
