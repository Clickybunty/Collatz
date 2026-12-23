# Unabhängige Kontrolle der neuen Wurzeln

check.py ergänzt die 27 benannten Theoreme in Grain.lean im temporären Verzeichnis um je eine #print axioms-Abfrage. [axioms.txt](s01/axioms.txt) zeigt für jede Wurzel die drei Abhängigkeiten propext, Classical.choice und Quot.sound. Der Export enthält die transitiven Abhängigkeiten aller ausgewählten Namen in **einem** gemeinsamen Datenstrom. Keine 27 separaten Kernelprozesse.

[kernel.json](s01/kernel.json) enthält die Namen, die Größe des Exports, den Hash des Nanoda-Prüfers und die zugelassenen Axiome. Die Erweiterungen für Nat und String waren aktiv. Die Prüfung endete mit Code 0. Für die Negativkontrolle wurde allein propext von der erlaubten Liste entfernt. Derselbe Export wurde ausdrücklich wegen des unzulässigen propext mit Code 1 verworfen.

Die Quellkontrolle verbietet Platzhalter und zusätzliche Axiomdeklarationen. Der zweite Kernel kontrolliert den exportierten Beweis einschließlich seiner Prämissen. Er bestätigt weder die Übertragung auf nicht formalisierte Papierlemmata noch die Wahrheit einer Seite der geprüften Äquivalenz. Die historische V01-Prüfung aller Projektwurzeln bleibt eine eigene Untersuchung.
