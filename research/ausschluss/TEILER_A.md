# Bereich A · Gemeinsamer Test der kleinen Primteiler

[Entscheidungskette](KETTE.md) · [Prüfprogramm](teiler_a.py)

**Ergänzung zur Fassung 6dadf2d.** Die 25-Kanten-Prüfung unten verwirft alle Fortsetzungen des angegebenen Präfixes unter der Präfixdecke. Die globale Obergrenze für Bereich A bleibt 691374249164.

## Befund zur Gemini-Antwort

Die Rotationsrekursion erhält den ggT mit D, weil 2 und 3 Einheiten modulo D sind. Für (1,1,1,4) gilt jedoch C = 27 + 18 + 12 + 8 = 65 und D = 47. Der Rest 18 widerlegt die Voraussetzung des vorgeschlagenen Gegenbeispiels. Ob Ganzzahligkeit bei zusätzlichen positiven Zyklen eine abc-Qualitätslücke erzwingt, bleibt offen. Auch aus der Redundanz einer Bedingung folgt keine gemeinsame Erfüllbarkeit der zehn Bedingungen.

## Satz für die gelockerten Höhenbedingungen

Seien k = 190537, s = 301994, D = 2^s − 3^k, F_i = ⌊is/k⌋ und j_i = is mod k. Das Eratosthenes-Sieb mit anschließendem Potenzvergleich bis einschließlich 100 Millionen liefert genau folgende Primteiler von D.

| Primzahl | Vielfachheit | Ordnung von 2 | Ordnung von 3 |
|---:|---:|---:|---:|
| 15661 | 1 | 15660 | 7830 |
| 714517 | 1 | 238172 | 10826 |

Beide sind 1 modulo 3. Setze P und Q in Tabellenreihenfolge und M = PQ = 11190050737.

**Alle Restklassen von C modulo M kommen vor**, selbst bei gemeinsamem Präfix der ersten 189037 Tiefen, genau 20160 positiven Höhen und identischer Belegung aller virtuellen Treffer. Die konstruierten Wörter haben nur Tiefen 1 und 2. Sie erfüllen auch die rationalen Rotationsgrenzen und die Größenbeschränkung für C/D. Dieser Satz betrifft eine Teilmenge der Anforderungen aus Lemma A.

### Konstruktion und Nachweis

Beginne mit h_i = 1 für 0 < j_i < 20000 und sonst 0. Variiere nur Positionen der letzten 1500 Indizes mit 20000 ≤ j_i < 79080. Alle möglichen Einsen sind isoliert, denn bei 0 < j_i < 79080 sind die Nachbarphasen j_i + 79080 und j_i + 111457. Die angrenzenden Differenzen von F sind 2 und 1. Eine Erhöhung vertauscht diese beiden Tiefen. Somit bleiben S_i = F_i − h_i, a_i = S_{i+1} − S_i ≥ 1 und h_0 = h_k = 0 gültig. Unter den virtuellen Treffern j_i ≤ 13411 ist nur der Start niedrig.

Eine Erhöhung ändert C um w_i = −3^(k−1−i) 2^(F_i−1). Das Programm bildet disjunkte Gruppen mit je zwei gleich großen Positionsmengen zur Auswahl.

1. In 17 Gruppen wird jeweils eine von zwei Positionen erhöht. Die Differenzen der Gewichtssummen erreichen durch Teilmengensummen alle 15661 Klassen modulo P.
2. In 24 weiteren Gruppen werden je sechs aus 13 Positionen gewählt. Zwei Auswahlen mit gleicher Summe modulo P und verschiedener Summe modulo M bilden ein Paar. Die Differenzen erreichen alle 714517 Klassen modulo Q und erhalten dabei die erste Kongruenz.

Der exakte Nachweis startet mit der Menge {0} und ersetzt sie für jede Differenz d durch die Vereinigung mit ihrer Verschiebung um d im jeweiligen Restklassenring. Eine zyklische Bitverschiebung implementiert diesen Schritt. Die beiden vollständigen Mengen genügen, da zuerst die P-Komponente und anschließend die Q-Komponente frei eingestellt werden kann. Die Zahl der Einsen ist 19999 + 17 + 24·6. Die Rechnung hängt nur von den variablen Positionen ab. Jeder feste Beitrag außerhalb der Gruppen verschiebt die vollständige Restmenge lediglich.

Für die gemeinsame Nullklasse liefert die Rückverfolgung ein Wort mit **ggT(C,D) = M** und ⌊C/D⌋ = 660035588182. Das Programm berechnet C nochmals direkt aus den Tiefen durch rekursive Blockverkettung. Der ggT gilt für alle Rotationen.

### Rationale Höhen und Ausschluss durch das Präfix

Der rationale Umlauf x_i = C_i/D ist positiv. Die Produktformel liefert für die Summe der logarithmischen Korrekturen K = −ln(1−D/2^s) < ln(2)/k. Wie im [Rasterbeweis](README.md) liegt ln(x_i/x_0) innerhalb von K um (h_i + j_i/k) ln 2. Wegen ggT(k,s) = 1 folgt für jeden inneren Index 2^h_i C ≤ C_i < 2^(h_i+1) C. Dieser Schritt benötigt keine Ganzzahligkeit.

C fällt mit jeder einzelnen Erhöhung. Einsetzen aller bzw. keiner variablen Positionen ergibt für die ganze Familie

    659372551529 ≤ ⌊C/D⌋ ≤ 660384405332.

Bei ganzzahligem N = C/D müsste nach den ersten 21 Kanten der Quotient (3^21 N + B_21)/2^33 ungerade sein. Hier ist B_21 der Zähler des Präfixes. Daraus folgt

    N ≡ 11061682171 (mod 17179869184).

Der erste passende Wert ab der Untergrenze ist 663896711163 und liegt bereits über der Obergrenze. **Damit ist diese gesamte Familie ausgeschlossen**, obwohl die beiden Primteilertests gemeinsam jede Restklasse zulassen. Die Intervallgrenzen nutzen die festgelegten Höhen außerhalb der Gruppen. Das Präfix allein rechtfertigt diese Grenzen für freie Fortsetzungen nicht.

Weder die gemeinsame Erfüllbarkeit aller weiteren Filter noch ein Ausschluss von Bereich A oder B folgt daraus. Größere Primteiler und andere Höhenfamilien bleiben offen.

## Stärkerer Ausschluss mit 25 Kanten

Sei p(i) = F_i − 1 für 0 < j_i < 20000 und sonst p(i) = F_i. Für beliebige positive Tiefen mit den festen Exponenten aus A genügen S_i ≤ F_i für i < k und S_i = p(i) für 0 ≤ i ≤ 25. Die variablen Gruppen spielen in diesem Ausschluss keine Rolle.

Mit B_0 = 0 und B_{i+1} = 3B_i + 2^{S_i} ergibt sich B_25 = 4834229433647 bei S_25 = 39. Für einen ganzzahligen Umlauf wäre

    2^39 (2z+1) = 847288609443 N + 4834229433647.

Die Inverse von 847288609443 modulo 2^40 ist 267256387851. Damit ist N kongruent zu 1007494094843 modulo 1099511627776. Andererseits gilt für jedes i < k

    (3^(k−i) 2^S_i)^k ≤ (2^s)^(k−i) 2^(is) = (2^s)^k.

Hier werden nur 3^k < 2^s und k S_i ≤ is verwendet. Summieren nach dem Ziehen der k-ten Wurzel gibt 3C ≤ k 2^s, folglich N ≤ ⌊k 2^s/(3D)⌋ = 984572842736. Das widerspricht dem kleinsten nichtnegativen Vertreter. Diese gröbere Schranke reicht ohne Abstiegsrechnung, Minimalität, Primitivität oder abc. Sie ersetzt die stärkere allgemeine Rangschranke nicht.

Ein Zirkelschluss ist ausgeschlossen. Die Richtung von D | C zu ungeraden ganzzahligen Schritten folgt aus der Rotationsrekursion und den Sätzen in [IntegerClosure](../../formal/lean/CollatzFormal/IntegerClosure.lean). Die Restklassenkonstruktion benötigt diese Teilbarkeit an keiner Stelle. Zu jeder Zielklasse existiert eine eigene Wahl der Gruppen. Es wird keine Wahl behauptet, die verschiedene Zielklassen zugleich realisiert.

## Formale Reichweite

| Modul | Neue Sätze | Inhalt |
|---|---:|---|
| [PrefixA](PrefixA.lean) | 8 | Übertragung der Präfixwerte, bedingter 21er-Test, 25er-Test, Summenschranke, numerischer Potenzvergleich, Nichtteilbarkeit, Ausschluss für Cycle und Anbindung an U |
| [CoverA](CoverA.lean) | 8 | Korrektheit der Bitrotation, Abdeckung durch beide Tabellen, Invarianz und Zusammenführung |
| [FamilyA](FamilyA.lean) | 12 | Zulässigkeit der Auswahl, Tiefen 1 und 2, Periodisierung, Zählersumme, alle Zielklassen, 20160 Erhöhungen, gemeinsamer Teiler aller Rotationen und Gegenprobe |

Die Lean-Tabellen enthalten die tatsächlichen Positionen. Der Kernel berechnet die ungekürzten Gewichte und die Bitmengen selbst. Lean verwendet die positiven Verluste gegenüber dem Grundwort und beide Optionen je Gruppe. Python rechnet mit vorzeichenbehafteten Änderungen gegenüber einer festen Wahl. Das Skript vergleicht seine Gruppen mit dem Lean-Quelltext. Für die Kombination genügt die Teilerfremdheit, die im Kernel geprüft wird.

**Außerhalb des Kernels** liegen die Vollständigkeit des Primzahlsiebs, Ordnungen und Vielfachheiten, der konkrete ggT des rückverfolgten Python-Worts, die beiden Endpunkte des 21er-Intervalls, die analytischen Aussagen zu rationalen Höhen und die Übertragung allgemeiner Kandidaten auf die Rasterbedingungen. Der stärkere formale Ausschluss ist davon unabhängig. Der genaue ursprüngliche Wortlaut der zehn Gemini-Bedingungen liegt im übermittelten Auszug nicht vor. Eine vollständige Äquivalenz zu dieser Liste oder die logische Unabhängigkeit der Filter wird nicht behauptet.

## Reproduktion ab Repository-Wurzel

    python -B research/ausschluss/teiler_a.py --scan

Ohne --scan endet das Sieb bei 714517. Alle übrigen Prüfungen bleiben gleich. Python mit aktivierten Assertions verwenden. Die Rechnung ist keine Lean-Formalisation.

Für den isolierten Neuaufbau unter Windows gelten die [Werkzeugvoraussetzungen des Papers](../../paper/README.md). Verwendet werden die Revisionen in [build.json](build.json) und der Projektbaum im Arbeitsverzeichnis. Für den Archivtest genügen Python und die protokollierte Nanoda-Binärdatei.

    python -B -X utf8 research/ausschluss/verify_lean.py
    python -B -X utf8 research/ausschluss/replay.py "$env:USERPROFILE/.elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin.exe"

[Axiomausgabe](axioms.txt) · [Nanoda-Protokoll](kernel.json) · [Transitive Beweise](proofs.zip)

Die 28 Ergänzungssätze und das wieder aufgenommene historische escapeIff ergeben 29 Wurzeln mit 4344 Theoremdeklarationen im gemeinsamen Export. Der unabhängige Prüfer akzeptierte den frischen und den archivierten Export. Jeder einzelne Entzug von propext, Classical.choice oder Quot.sound führte zur erwarteten Ablehnung. Nur diese drei Axiomdeklarationen treten auf.
