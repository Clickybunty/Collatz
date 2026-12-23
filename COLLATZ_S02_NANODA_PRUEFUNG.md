# S02 · Zweiter Prüfer

Jedes Modul hat eine Datei NameAudit.json mit Wurzeln, Konfiguration, SHA-256 der ausführbaren Nanoda-Datei, Exportgröße und beiden Rückgabewerten. Grain, Diff, Example, Batch, More und Prefix wurden separat exportiert. Bei erlaubten Standardaxiomen war der Rückgabewert stets null. Entfernen von propext aus der Erlaubnisliste verursachte in jedem Lauf eine Ablehnung mit Verweis auf propext.

Dieser Negativtest kontrolliert die Durchsetzung der Liste im gesamten jeweiligen Export. Er behauptet keine logische Unverzichtbarkeit einzelner Axiome für jede denkbare Herleitung. Exportdateien werden im temporären Aufbau erzeugt und sind über check.py regenerierbar. Nanoda prüft keine externen CSV-Berechnungen und keine allgemeinen Aussagen über den Suchraum außerhalb der exportierten Sätze.
