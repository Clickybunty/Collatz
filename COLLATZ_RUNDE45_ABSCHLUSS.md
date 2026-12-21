# Runde 45 · Entscheidungsvorlage für Stevan Menicanin

**Empfehlung zur externen Prüfung.** Der [Hauptsatz](COLLATZ_RUNDE45_HAUPTTHEOREM.md) ist mathematisch und formal abgesichert. Internationale Priorität und menschliche Freigabe bleiben offen. Die Collatz-Vermutung bleibt ungelöst.

## Vierzehn Entscheidungen

1. **Vollständig bewiesen?** Ja. Der Originalbeweis und die [Rekonstruktion](COLLATZ_RUNDE45_BEWEISREKONSTRUKTION.md) tragen den Ausschluss auch bei I oder R gleich null. Es gibt beliebig große Starts je Fenster.
2. **Lean vollständig?** Ja für den Hauptsatz samt Funktionen und Konstante. Der Zusatz zu mehreren Stellen, die Literaturableitung und das logarithmische Korollar sind Papierbeweise.
3. **Typ passend?** Ja. fixedPair enthält beliebiges I,R,L, strikt größere ungerade Starts, beide Bewertungen, sämtliche i,b,z und echte Iteration. obstruction erlaubt jedes u≥2. Siehe [Zuordnung](COLLATZ_RUNDE45_LEAN_FORMALISIERUNG.md).
4. **Zusätzliche Axiome?** Nein. [Axiomaudit](COLLATZ_RUNDE45_AXIOMAUDIT.md) und unabhängiger Nanoda-Lauf einschließlich Negativtest im Kern.
5. **Schwachstelle?** Keine im geprüften Grundbeweis. Die [18 Angriffe](COLLATZ_RUNDE45_WIDERLEGUNGSPRUEFUNG.md) zeigen insbesondere, warum eine beliebige Fortsetzung mit weiteren Zweierstellen eine neue Begründung braucht.
6. **Identischer oder stärkerer Satz?** Ungeklärt. [rStation 178, Satz 5](https://rstation.ai/problems/collatz/papers/178/v1) erlaubt beliebige Besucherzeiten und fixiert u=2. Die genannte Dichteschranke garantiert r=0 allein nicht. Mit einer Zusatzrechnung aus der dortigen Beweisidee lässt sich der feste Fall herleiten. [Literaturmatrix](COLLATZ_RUNDE45_LITERATURRECHERCHE.md).
7. **Eigene Leistung?** Explizite Progression für jedes u≥2, Intervallargument, formale Verifikation und prüfbarer Quellbestand. Eigenständige Ausarbeitung ist belegt, historische Erstleistung ungeklärt. [Einstufung](COLLATZ_RUNDE45_NEUHEITSPRUEFUNG.md).
8. **Publikationsfähig?** Als fachlich prüfbarer Entwurf ja. Vor Einreichung sind die Vergleichsfrage und Autorenverantwortung zu klären. [Bewertung](COLLATZ_RUNDE45_PUBLIKATIONSBEWERTUNG.md).
9. **Öffentlich vertretbar?** Der genaue Satz über Fenster aus zwei Bewertungen, die dokumentierte Formalisierung und ihre Grenzen, jeweils mit Quellen und KI-Offenlegung.
10. **Noch nicht vertretbar?** Weltpriorität, externer Peer Review, Lösung oder Widerlegung von Collatz, Scheitern jeder Induktion, ein einzelner für immer gesperrter Start oder vollständige Formalisierung aller Zusätze.
11. **Externe Prüfung?** Zahlentheoretische Dynamik, unabhängige Beweislektüre und Lean-Reproduktion. Das [interne Gutachten](COLLATZ_RUNDE45_INTERNES_GUTACHTEN.md) wurde durch KI erstellt.
12. **Fortsetzung?** [Mehrstellenlemma und Anker 3 und 9](COLLATZ_RUNDE45_VERALLGEMEINERUNG.md) sowie bedingte Dichten im negativen Zyklus prüfen.
13. **Neue Lösungsmöglichkeit?** Der [Minimumansatz](COLLATZ_RUNDE45_RUECKKOPPLUNGEN.md) präzisiert die notwendige globale Information. Eine erzwingende Schranke fehlt. Der Befund erklärt das Versagen einer genau abgegrenzten lokalen Methode.
14. **Unabhängigem Mathematiker vorlegen?** Ja, als Prüfentwurf mit besonderer Bitte um Vergleich von §7 und der Vorarbeit. Eine Einreichung wurde nicht vorgenommen.

## Soll-Ist-Abgleich

|Punkt|Nachweis und Grenzen|
|---|---|
|P0|Auditreferenz ad3f33edf16353f9ffd94c361bc3a1c20c6e25d8, Pflichttexte und früherer Gesamtkatalog berücksichtigt. Kein zweiter Vollreplay aller 44 Runden.|
|P1–2|Zwei Rechnungen, alle Grenzen und Negativkontrollen dokumentiert.|
|P3–4|A–O zugeordnet, 83 Module, 801 Axiomausgaben, zusätzliche Brücke. Kernprüfung durch Nanoda. Fremdpakete aus Cache.|
|P5|Öffentlicher Vergleich durchgeführt. Direkter Vollzugriff auf drei Fachdatenbanken eingeschränkt. Priorität bleibt N6.|
|P6–7|Zehn Richtungen in Mehrstellenbeweis, Fensterfolgen und Rückkopplung behandelt. Kein globaler Konvergenzschluss.|
|P8–9|Interne KI-Prüfung, sechsseitige [deutsche](research/round45/package/article/DE.pdf) und [englische](research/round45/package/article/EN.pdf) Entwürfe mit LaTeX, BibTeX und technischem Anhang.|
|P10|Eigenständiges Archiv. [Extraktionstest](research/round45/testzip.json) samt Kontrollrechnung, neu gesetzten PDFs und identischer Axiomausgabe.|
|P11–12|15 Berichte einschließlich Übergabe, Auftrag und Status separat. Dokumentationsarchiv enthält zusätzlich Quellen und Protokolle.|
|P13|Auftrag 7f12bf3, Beweis 094f536, Gutachtenstand d5d981b. Archivhashes separat. Endgültigen Git-Stand nach dem Push direkt mit git rev-parse HEAD, git rev-parse origin/main und git ls-remote origin refs/heads/main vergleichen.|
|P14|Alle 14 Antworten oben.|

[Reproduktion](COLLATZ_RUNDE45_REPRODUZIERBARKEIT.md) · [Lücken](COLLATZ_RUNDE45_FORSCHUNGSLUECKEN.md) · [Fortschritt](COLLATZ_RUNDE45_ARBEITSSTATUS.md)
