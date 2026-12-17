# Formale Reichweite

Der vollständige Lake-Build in formal/lean hat 8193 Jobs erfolgreich abgeschlossen. Es blieb eine Linterwarnung zum implizit von omega verarbeiteten Argument hc in mixedGap. Die Kernentscheidungen verwenden decide +kernel. Keine neue Axiomdeklaration und keine Beweislücke in den vier neuen Modulen.

|Modul|Geprüfte Aussagen|
|---|---|
|[Memory37](formal/lean/CollatzFormal/Memory37.lean)|okLeft, okRight, sides, notM prüfen die wortweisen Gitter, Enden, Primitivität, sämtliche Kanten und die Trennung. memory gibt die Schwelle aus einem maximalen Konfliktpaar, memoryPair die konkrete Gleichheit bis acht. cut ist der positive Quotientenschnitt. equalZero, constantBlock, conflict und rejectH schließen den lokalen H-Block auf den beiden Listen. shiftStep und jumpCut prüfen den homogenen Schritt und das Sprungkriterium.|
|[Memory37, weitere Kontrollen](formal/lean/CollatzFormal/Memory37.lean)|single46, notIndividual, mixedGap, mixed46 prüfen das Einzelwort und die gemischte Naht. phase48 ist die ganzzahlige Elimination unter expliziten Gleichungen. jointPrice und jointCut prüfen das zweite Wort, die streng überschrittene Produktgrenze und den Schluss bei entfernter 1055.|
|[Table37](formal/lean/CollatzFormal/Table37.lean)|runAdd, evenRun, bitBlock und clock übersetzen tatsächliche Schritte in die T-Uhr. bound29, table29 und cycle29 prüfen eine Obermenge aller realen Minimumskandidaten (384 Startwerte mal fünf Zeithorizonte) und schließen bei vorliegender Minimumsrotation unmittelbar Cycle der Länge 29 aus.|
|[HTable37](formal/lean/CollatzFormal/HTable37.lean)|H29.rows ist die zweite vollständige boolesche Tabelle mit 190 Zellen. H29.allRows beweist die Parameterabdeckung unter den angegebenen Phasen- und Produktannahmen. H29.controls prüft den kritischen Anker mit und ohne hintere Hülle.|
|[Wide37](formal/lean/CollatzFormal/Wide37.lean)|readWide liest die mit Basis 512 kodierten Präfixsummen. ends25727 leitet die beiden Randwerte aus den Schritten her. cycle25727 folgert aus Cycle, k=306, den angegebenen Tiefen, Start 25727 und Minimumseigenschaft einen Widerspruch über die wirklichen Höhen und Restgitter, widePhase und wideGap. Der Vergleich mit der [Quelldatei](research/round36/seamWide14.json) erfolgt außerhalb von Lean.|

## Abgrenzung

Die semantische Korrektheit des H-Tabellenverfahrens ist im [H-Bericht](COLLATZ_RUNDE37_HYPOTHESE_H.md) mathematisch begründet. Die allgemeine Implikation von einem hypothetischen Überlebenden der gesamten Preis- und Abschnittsdefinition zur negativen Programmantwort ist kein Lean-Satz. cycle29 bietet einen eigenständigen direkten Beweis für tatsächliche Zyklen. Die formalen lokalen Widersprüche arbeiten auf X, sie gelten daher auch auf Y. Die vollständige Python-Dynamik, der globale Vergleich der fünf Historien, die Kostenmessungen, die Hüllenvarianten von M4 sowie der Nichtregularitätssatz sind nicht als Lean-Theoreme ausgegeben.

## Audit und Reproduktion

[Prüfbefehle](formal/lean/Audit37.lean) · [Typen und Axiome](formal/lean/AXIOMS37.txt) · [transitives Inventar](formal/lean/INVENTORY37.tsv) · [Abgleich](audit_runde37.py).

59 Projektmodule, 568 benannte Theoreme einschließlich 20 privater, 33 neue direkte Zuordnungen. 1971 Umgebungseinträge der Art thm enthalten auch automatisch erzeugte Sätze. Über alle 568 ergeben sich 481 mit propext, Classical.choice und Quot.sound, 54 mit propext und Quot.sound, 24 nur mit propext, acht ohne Axiome und einer nur mit Classical.choice. Alle 548 öffentlichen eigenen Namen sind durch die Auditdateien erfasst. Unter den neuen Aussagen benötigen memory und table29 keine Axiome, notM und notIndividual nur propext, cycle29 und cycle25727 alle drei Standardaxiome.

Aus formal/lean mit der Projekttoolchain lake build, lake env lean Audit37.lean und lake env lean Inventory35.lean ausführen. Die letzten beiden Standardausgaben als UTF-8 in AXIOMS37.txt bzw. INVENTORY37.tsv speichern. Danach im Wurzelverzeichnis python -B audit_runde37.py ausführen. Der Prüfer vergleicht Quellnamen, Umgebungsdeklarationen, transitive Axiome, Druckprotokolle der Runden 32–37 und die neuen Katalogverweise.
