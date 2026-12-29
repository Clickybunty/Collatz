# Runde 38 · Formale Reichweite

Im Verzeichnis formal/lean lief der folgende gezielte Build erfolgreich mit 8166 Jobs.

```
lake build CollatzFormal.Semantic38 CollatzFormal.Pair38 CollatzFormal.Reserve38
```

Zu Pair38 meldete Lean eine Warnung zum Modulsystem beim Import Mathlib.Tactic.NormNum.Prime. Die drei Module wurden zusammen mit ihren Abhängigkeiten geprüft.

- [Semantic38](formal/lean/CollatzFormal/Semantic38.lean) schließt mit semantic29 einen Kandidaten unter den expliziten Annahmen über N, Gesamtproduktgrenzen, drei Präfixschritte, Tail, V2, Resttiefe, bracket und Local auf Teilmengen aus. valExact verbindet den ungeraden Quotienten mit der berechneten Tiefe. extractDouble macht aus zwei gleichen Fehlern mit Summe null zwei exakte Schritte. band23 liefert das innere Produktband. restore und live sichern das Wiederöffnen der Progression. backwards und h29 verbinden die Zeugen mit der geprüften Tabelle aus Runde 37. Die Anwendung auf eine externe Implementierung erfordert weiterhin den Nachweis, dass sie diese Voraussetzungen liefert.
- [Pair38](formal/lean/CollatzFormal/Pair38.lean) prüft 122 verschiedene Listenwerte, die beiden Kanten, die vier Einzelpreiszeugen und die gemeinsame strikte Untergrenze. singles quantifiziert über rationale Basen größer eins und ganze Preisexponenten. windowEmpty gilt für jede mit der Kante verträgliche gültige Liste. primeGap und twoPrimes schließen exakte Produktgleichheit aus.
- [Reserve38](formal/lean/CollatzFormal/Reserve38.lean) zeigt mit reserve, dass ein echter Zyklus selbst beide verlangten Ergänzungen liefert. coverToJoint überträgt die bisherige Überdeckung auf JointCover. jointExcludes liefert den bedingten Zyklusausschluss. Die allgemeine Überdeckung bleibt offen.

Die Minimalitätszertifikate für alle 17 Wörter und die Pilotläufe sind Python-Ergebnisse. Der Lean-Build prüft diese JSON-Dateien nicht.
