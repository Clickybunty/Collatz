# Unabhängige Kernelprüfung

kernel.py erzeugt über leanexport einen Export für die expliziten Namen und prüft diesen zweimal mit nanoda_bin. Der SHA-256 des verwendeten Programms ist a76bed8bc1091842ea7f85996464687ca3945edc6f8194237bf6963503d2d31b. Nat- und String-Erweiterungen sind aktiv. Zwei Threads, harter Fehler bei unerlaubten Axiomen.

|Protokoll|angeforderte Wurzeln|mit drei Standardaxiomen|ohne propext|
|---|---:|---|---|
|full.json|1000 benannte Hauptprojektsätze einschließlich privater Namen|Exit 0|Exit 1 wegen propext|
|local.json|8 M01, 9 M02 und 10 V01|Exit 0|Exit 1 wegen propext|
|bridges.json|3 Brückensätze aus R44 und R45|Exit 0|Exit 1 wegen propext|

Der große Export hatte 939624355 Byte und keine gemeldete Exportdiagnose. Die Negativkontrolle zeigt, dass die Axiomliste wirksam ist. Sie prüft nicht die gesamte Implementierung des zweiten Kernels. Die Namenslisten bezeichnen angeforderte Wurzeln. Mitgeprüft werden exportierte transitive Abhängigkeiten. Die 4042 Einträge der Umgebung sind keine Liste von 4042 unabhängig exportierten Hauptresultaten.

Das R45-Auslieferungspaket wurde getrennt neu übersetzt, einschließlich 14 Axiomberichten in package.txt. Dafür wurde kein vierter Nanoda-Export durchgeführt. Ebenso wenig sind alle früheren Git-Fassungen, jedes Hilfsprogramm, historische externe Beweise oder die numerische Höhenannahme durch diese Prüfung abgedeckt.
