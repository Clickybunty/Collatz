# Reichweite des Katalogs · Runde 33

Der [Prüfer](audit_runde33.py) zählt **200 Datensätze in drei Namensräumen**. Dies ist eine Zählung von Aussagefassungen. Insbesondere erscheinen G02 und G03 als Alt-ID und Projektreferenz im Kern. Die 16 Rundensätze können bestehende Aussagen verschärfen, anwenden oder wiederholen.

| Quelle | A | B | C | D | E | Summe |
|---|---:|---:|---:|---:|---:|---:|
| [Legacy](research/round33/legacy.json) |74|38|1|39|4|156|
| [Arbeitskatalog](research/round33/core.json) |6|14|0|7|1|28|
| [Je ein Schwerpunkt 17 bis 32](research/round33/survey.json) |5|7|0|4|0|16|
| Insgesamt |85|59|1|50|5|200|

* A erfasst notwendige Bedingungen für jeden zusätzlichen primitiven positiven ganzzahligen Zyklus, auch wenn sie über seine vorhandenen Stellen quantifizieren oder sich im ganzzahligen Spezialfall vereinfachen. Die Klasse umfasst keine Garantie unabhängiger Ausschlusskraft.
* B erfordert ein Profil, eine Zusatzlage, eine Bahnklasse, eine spezielle Familie oder die Eingaben eines bedingten Verfahrens. C enthält den formalen Modellvergleich F07.
* D umfasst Definitionen, Identitäten, äquivalente Kriterien und unmittelbare Umformulierungen. E enthält drei widerlegte Hypothesen (O01, O02, LOSS) und zwei offene (O03, O04). Korrekturen früherer Zwischenbehauptungen sind nicht automatisch eigene IDs.
* Primärthemen 1 bis 12 sind Existenz, Extrema, Parität, Wachstum, Reste, Rückkehr, Addition, Teiler, Wort, Abstände, Realisierbarkeit und Verträglichkeit. Für die ersten 121 Einträge sind die Themen eine grobe Zuordnung nach Registerabschnitt. Die Klassen folgen dem [Audit Runde 12](COLLATZ_KATALOG_AUDIT_RUNDE_12.md). Der Primärstatus ist keine rein syntaktische Zählung der 116 N-Etiketten.

## 35 nachgeprüfte Geltungsbereiche

Jede Zeile enthält die unveränderte Quellzeile samt bisherigen Tags und eine gesonderte Auslegung. Ergebnis der neuen Reichweitenlesung:

* Q01–Q07, Q09, Q10 sind A, Q08 ist B. Die enge Höhenlage darf nicht aus ihrer eigenen Konsequenz abgeleitet werden. Q09 macht die Umkehrung der alten P10-Häufigkeitsannahme nicht gültig.
* R01,R02 sind D. R03,R05,R06 sind A, da für ganzzahlige Zusatzzyklen insbesondere N≥7 gilt. R04,R07–R09 sind B. Die Selbstreferenz „wie in R05“ in der kurzen Katalogzeile ist in [Runde 14, Abschnitt R05](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md) als Paar gerichteter (1,2)-Starts am gleichen Schnitt präzisiert. R04 braucht das binäre Wort, R07 eine Folge wachsender Länge.
* S01,S04,S07 sind B, S02 ist D, S03,S05,S06 sind A. In S01 ist der Rang zwei eine echte Voraussetzung. Lokale Fenstermittelwerte in S06 gehören zur selben Teilmenge.
* T01,T02,T08,T09 sind B, T03–T05 sind A, T06,T07 sind D. T02 ist ein Grenzsatz. Ein Nenner-kgV in T06 oder T07 liefert allein keine neue Schranke für q=1.

Diese Lesung ist eine semantische Klassifikation der vorhandenen Sätze, keine erneute formale Beweisführung aller Alttexte. [survey.json](research/round33/survey.json) präzisiert für jede Runde 17–32 genau einen Kernsatz und verlinkt den Bericht mit den Parameterdefinitionen. Für eine vollständige Nacherschließung bleiben sämtliche dortigen weiteren Aussagen außerhalb der 156 IDs und des Kernkatalogs offen. Es gibt dafür noch keine vollständige Liste atomarer Textaussagen. Die formalen Deklarationen sind dagegen im [Lean-Inventar](formal/lean/INVENTORY33.tsv) einzeln identifizierbar. Offen bleiben die bijektive Zuordnung von Text und Lean sowie die Prüfung aller nur aus Querverweisen gewonnenen Abhängigkeiten. Die Anzahlen 200 und 462 dürfen nicht addiert werden.

## Messbarer Beitrag

20 vorab formulierte Regeln, danach CUT40, PR134, PAIR, RUN, GEOM, LIFT, LOSS und POS77. Die 35 gerichteten Prämissenverweise im Kern sind ausdrücklich benannte Regelbezüge. Sie sind keine 35 Nachweise logischer Unabhängigkeit. Bei einer Projektion kann eine Definition als Hilfsregel statt eines ganzen Satzes verwendet werden. Die Felder für Lean verweisen teils nur auf Teilaspekte. Die Aussagen selbst sind lesbare mathematische Daten, kein ausführbares SMT-Format.

Vier untersuchte Verfahrensgruppen sind Schnittelimination, mehrzeiliger Linkskern, affine Gruppenauslöschung und Vorzeichenprüfung im gemeinsamen Gitter. Für die Zählung nachgewiesener Trennungen halten wir sechs repräsentative Vergleiche getrennt: Schnitt 40, Startreste 134, Zeilenpaar 25/40, Anstiegshälften, K4 von 5 auf 25 und Positivität 77. Die Bezugsmodelle unterscheiden sich. Der Nachweis der Irredundanz einzelner Bedingungen ist im [Synergiebericht](COLLATZ_RUNDE33_SYNERGIEN.md) auf die jeweils genannte Hintergrundmenge beschränkt. Es gibt **null nachgewiesene neue Ausschlussmechanismen gegenüber dem gesamten M0**. Die Zahl der 30 neuen formalen Theoreme zählt auch Hilfssätze.
