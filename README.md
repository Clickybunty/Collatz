# The Paradox of One | Das Paradoxon der Eins

## Nachtrag · Supplement · 29. Dezember 2026

**[Restklassen und Präfixe in Bereich A (PDF)](paper/Teiler_DE.pdf)** · **[Residues and prefixes in branch A (PDF)](paper/Teiler_EN.pdf)**

[LaTeX DE](paper/Teiler_DE.tex) · [LaTeX EN](paper/Teiler_EN.tex) · [Prüfbericht](research/ausschluss/TEILER_A.md) · [Lean](research/ausschluss/FamilyA.lean) · [Nanoda](research/ausschluss/kernel.json) · [Änderungsprotokoll](paper/NACHTRAG.md)

Alle 11.190.050.737 Restklassen modulo dem Produkt der beiden gefundenen Primteiler treten auf. Dennoch schließt das gemeinsame Präfix mit 25 Kanten unter der Präfixdecke jede ganzzahlige Rückkehr in diesem Zweig aus. Lean und Nanoda bestätigten 28 neue Sätze. Die Bereiche A und B und die Collatz-Vermutung bleiben offen.

The same family attains every residue modulo the product of the two divisors. Its 25-step prefix excludes every integral return under the prefix ceiling. The result is local. Both general cases and the Collatz conjecture remain open.

[Forschungsarchiv · Research archive](COLLATZ_NACHTRAG_A.zip) · [SHA-256](COLLATZ_NACHTRAG_A.zip.sha256) · [Beweisexport · Proof export](research/ausschluss/proofs.zip)

## Forschungsmanuskript · 29. Dezember 2026

**[Positive Collatz-Zyklen. Arithmetik, Phasen und Grenzen des Ausschlusses](paper/collatz_forschung.pdf)**

[LaTeX-Quelle](paper/collatz_forschung.tex) · [Literatur](paper/references.bib) · [Prüfbefehle und Protokolle](paper/README.md) · [Datenindex](paper/daten.tsv)

Die Synthese behandelt die frühen Beweisansätze und ihre Korrekturen, die Runden bis 51, die Methoden- und Verifikationsberichte, S01 bis S03 sowie die [abc-Untersuchung](COLLATZ_ABC_PRUEFBERICHT.md) und die [33 Ausschlusskriterien](research/ausschluss/KRITERIEN.md). Unter der dokumentierten Abstiegsrechnung bleiben für zusätzliche primitive Perioden die Bereiche A und B aus [der Entscheidungskette](research/ausschluss/KETTE.md). Beide sind offen. Der lokale Phasenfaktor 1,0001 begründet keine allgemeine abc-Qualitätsschranke.

**Es wird kein vollständiger Beweis der Collatz-Vermutung beansprucht.** Ältere Forschungsstände sind nachfolgend in ihrem historischen Zusammenhang zu lesen.

## Runde 49 · Rangkosten und Präfixsieb

[Runde 49](COLLATZ_RUNDE49_ABSCHLUSS.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_49.md) · [Prüfung](COLLATZ_RUNDE49_LEAN_PRUEFUNG.md)  
Neue Rangkosten und Präfixsieb. [Deutsches Kernmanuskript](manuscript49/Kern_DE.pdf) · [English research note](manuscript49/Kern_EN.pdf). Zyklusausschluss offen.

## Runde 48 · Gleichzeitige Belegung

[Entscheidungsmatrix](COLLATZ_RUNDE48_ABSCHLUSS.md) · [Injektivität bis Tiefe 20 unter Mindesthöhe](COLLATZ_RUNDE48_MEHRSTUFIGE_NACHFOLGER.md) · [Prüfbericht](COLLATZ_RUNDE48_LEAN_PRUEFUNG.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_48.md)

Der allgemeine Ausschluss zusätzlicher positiver Zyklen bleibt offen.

## Runde 47 · Ganzzahlige Höhenbelegung

[Ergebnisse und Grenzen](COLLATZ_RUNDE47_ABSCHLUSS.md) · [Lean und Nanoda](COLLATZ_RUNDE47_LEAN_PRUEFUNG.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_47.md)

Die geordnete Fensterzählung liefert eine Mindestzahl hoher Quellen. Zusammen mit der Kehrwertbilanz entsteht ein parametrisierter Ausschlusstest. Das allgemeine Zyklusproblem bleibt offen.

## Runde 46 · Besuchsgrenzen für hypothetische Zusatzzyklen

[Ergebnisse und Grenzen](COLLATZ_RUNDE46_ABSCHLUSS.md) · [Lean-Prüfung](COLLATZ_RUNDE46_LEAN_PRUEFUNG.md) · [Daten](research/round46) · [Graphnachtrag](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_46.md)

Der Fall ausschließlich elementarer Bandabstände ist ausgeschlossen. Der allgemeine Zyklusausschluss und die Collatz-Vermutung bleiben offen.

## Runde 44 · Wissenschaftliches Gesamtaudit

**Die Collatz-Vermutung bleibt offen.** Der saubere Neuaufbau des Stands von Runde 43 bestätigt 784 benannte Lean-Sätze in 79 Modulen. Das Audit trennt formale Beweise, Papierargumente, endliche Zertifikate und offene Ziele. Der frühe vollständige Beweisanspruch aus 2025 ist zurückgenommen.

**Research audit.** The conjecture remains open. The strongest publication candidate concerns lower bounds on the search for a smaller merging witness. The audit makes no claim of international priority.

[Gesamtaudit](COLLATZ_RUNDE44_GESAMTAUDIT.md) · [Hauptsätze](COLLATZ_RUNDE44_HAUPTSAETZE.md) · [Literatur](COLLATZ_RUNDE44_LITERATURVERGLEICH.md) · [Reproduktion](COLLATZ_RUNDE44_REPRODUZIERBARKEIT.md) · [ZIP](COLLATZ_RUNDE44_DOKUMENTATION.zip)

## Runde 43 · Kleinere Einmündungszeugen

Selbst bei festen Werten v₂(n+1)=2 und v₃(n)=0 reichen keine festen Suchfenster. Die [Gegenfamilie](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md) widerlegt die vorgeschlagene adaptive Schranke. Das erweiterte [Siebenerfenster](COLLATZ_RUNDE43_RESTKLASSEN.md) erfasst 52 884 weitere Klassen auf dem gemeinsamen Modul. Die Collatz-Vermutung bleibt offen.

[Abschluss](COLLATZ_RUNDE43_ABSCHLUSS.md) · [Lean und Reproduktion](COLLATZ_RUNDE43_LEAN_PRUEFUNG.md) · [Archiv](COLLATZ_RUNDE43_DOKUMENTATION.zip)

## Runde 42 · Inverse Überdeckung

Für jede feste Vorwärtslänge und jeden festen erlaubten Rückwärtsüberschuss gibt es beliebig große Starts ohne kleineres Einmündungszeugnis in diesem Bereich. Für injektive Wege gilt eine längenunabhängige Kompensationsgrenze. Die Collatz-Vermutung und der allgemeine Zyklusausschluss bleiben offen.

[Abschluss](COLLATZ_RUNDE42_ABSCHLUSS.md) · [Lean und Reproduktion](COLLATZ_RUNDE42_LEAN_PRUEFUNG.md) · [ZIP](COLLATZ_RUNDE42_DOKUMENTATION.zip) · [Offene Ziele](COLLATZ_RUNDE42_FEHLENDES_LEMMA.md)

## Runde 41 · Erster Koeffizientenschnitt

[Abschluss](COLLATZ_RUNDE41_ABSCHLUSS.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_41.md) · [Dokumentationsarchiv](COLLATZ_RUNDE41_DOKUMENTATION.zip) · [Lean und Reproduktion](COLLATZ_RUNDE41_LEAN_PRUEFUNG.md)

Der allgemeine Zyklusausschluss bleibt offen. Lean prüft die Mindestlänge bereits für das erste kontrahierende Präfix mit nichtnegativem Rest. Die endliche Suche und die [Schranken aus Injektivität](COLLATZ_RUNDE41_KOMPENSATION.md) ergänzen diesen Satz.

**[Runde 40 · Winkel und exakte Rückkehr](COLLATZ_RUNDE40_ABSCHLUSS.md)** · Der allgemeine Zyklusausschluss bleibt offen. Lean prüft die Nullphasen-Äquivalenz und widerlegt die Aufenthaltszeitschranke mit 559 statt weniger als 501 Schritten. [Gemeinsame Restklassen und V2-Höhen](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md) machen H3 zum äquivalenten Ziel. [Interaktive Darstellung zum lokalen Öffnen](research/round40/index.html) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_40.md) · [Reproduktion](COLLATZ_RUNDE40_LEAN_PRUEFUNG.md).

**[Runde 39 · Bitlänge des Minimums und Primzahlpotenzen](COLLATZ_RUNDE39_ABSCHLUSS.md)** · Lean beweist für jeden hypothetischen Zusatzzyklus mit Minimum N und ungerader Periode k die Grenze $N^{10}<2^k$. [Beide Ränder](COLLATZ_RUNDE39_SYNERGIEN.md) bestimmen N einzeln. Ihre Übereinstimmung allein reicht nicht. [H ist bis 60 endlich geprüft](COLLATZ_RUNDE39_NUMERISCHE_PRUEFUNG.md). Der allgemeine Ausschluss bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_39.md) · [Graph](COLLATZ_RUNDE39_ABHAENGIGKEITSGRAPH.md) · [Reproduktion](COLLATZ_RUNDE39_REPRODUKTION.md).

**[Runde 37 · Produktintervalle und gemeinsame Schnittwerte](COLLATZ_RUNDE37_ABSCHLUSS.md)** · Beide Fassungen von M widerlegt, [H bis k=50 endlich geprüft](COLLATZ_RUNDE37_HYPOTHESE_H.md). Eine Preisgrenze für einen einzelnen Wert erzeugt einen lokalen Zweierwiderspruch. 568 benannte Lean-Theoreme und 290 Katalogeinträge. Der allgemeine Zyklusausschluss bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_37.md).

**[Runde 36 · Diskrete Phasen und verkettete Fenster](COLLATZ_RUNDE36_ABSCHLUSS.md)** · Zwei starke Randkonflikte mit überlappenden exakten Hüllen, Lean-Beweis für das Wort mit Minimum 66943 und [endliche Prüfung der Überdeckungshypothese H](COLLATZ_RUNDE36_HYPOTHESE_H.md) bis k=41. 535 benannte Lean-Theoreme, 266 Katalogeinträge. Der allgemeine Zyklusausschluss bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_36.md).

**[Runde 35 · Kompensation und diskrete Lücken](COLLATZ_RUNDE35_ABSCHLUSS.md)** · Beide L4-Typen bei h=14 und 20, drei zusätzliche Teilbilanzkonflikte und [wachsende exakte Endstücke](COLLATZ_RUNDE35_STREIFENTRANSFER.md). 517 benannte Lean-Theoreme, 242 Katalogeinträge. Der allgemeine Zyklusausschluss bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_35.md).

**[Runde 34 · Gemeinsame Positivität](COLLATZ_RUNDE34_ABSCHLUSS.md)** · Zwei gemischte Fenster trennen nach zwölf korrekten Startschritten. [Gewichtete und diskrete Zertifikate](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md), [unendliche Vergleichsfamilien](COLLATZ_RUNDE34_L5_TRANSFER.md) und [26 neue Lean-Theoreme](COLLATZ_RUNDE34_LEAN_PRUEFUNG.md). Längere Präfixtests verwerfen beide Beispiele. Kein allgemeiner Zyklusausschluss. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_34.md).

**[Runde 33 · Gemeinsame innere Zustände](COLLATZ_RUNDE33_ABSCHLUSS.md)** · Die [positive relative Zunahme](COLLATZ_RUNDE33_PLUS_EINS_GITTER.md) schließt am Schnitt 77 beide verbleibenden Fehler aus. [Unendliche Testfamilien](COLLATZ_RUNDE33_UEBERDECKUNG.md) und [30 neue Lean-Theoreme](COLLATZ_RUNDE33_LEAN_PRUEFUNG.md). Kein zusätzlicher Gesamtausschluss gegenüber den Altverfahren nachgewiesen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_33.md).

**[Runde 32 · 17. Dezember 2026](COLLATZ_RUNDE32_ABSCHLUSS.md)** · 31 und 671 erreichen Vielfache des Starts vor der ersten Unterschreitung. [Zwei Primfaktoren](COLLATZ_RUNDE32_P8_MATRIXVERKETTUNG.md) schließen zusammen eine lokal zulässige Belegung aus. [38 neue Lean-Sätze](COLLATZ_RUNDE32_LEAN_PRUEFUNG.md) und [Gesamtaudit](COLLATZ_RUNDE32_P11_GESAMTAUDIT.md). Der allgemeine Zyklusausschluss bleibt offen.

**[Runde 31 · 17. Dezember 2026](COLLATZ_RUNDE31_ABSCHLUSS.md)** · Die gemeinsame Prüfung zweier Verschiebungen trennt eine [unendliche Familie](COLLATZ_RUNDE31_P5_FAMILIEN.md) von den getrennten Abstandstests. Ältere Verbote greifen ebenfalls. [20 neue Lean-Sätze](COLLATZ_RUNDE31_LEAN_PRUEFUNG.md) sind geprüft. Der allgemeine Zyklusausschluss bleibt offen.

*Mathematical and Philosophical Investigation of the Collatz Conjecture*

**Stevan Menicanin** · Version 1.1 · 13 December 2026 / 13. Dezember 2026 · [v1.0](https://github.com/Clickybunty/Collatz/tree/13e08af10156535be0ec1572f0071da0a1f2e32e)

**[English PDF](The_Paradox_of_One_EN.pdf)** · [LaTeX source](The_Paradox_of_One_EN.tex)

**[Deutsches PDF](Das_Paradoxon_der_Eins_DE.pdf)** · [LaTeX-Quelle](Das_Paradoxon_der_Eins_DE.tex) · [Online lesen](DAS_PARADOXON_DER_EINS.md)

**The Collatz conjecture remains open.** This paper claims no complete proof.

**Die Collatz-Vermutung bleibt offen.** Die Arbeit beansprucht keinen vollständigen Beweis.

[Runde 30 · Gekoppelte Abstände](COLLATZ_RUNDE30_ABSCHLUSS.md) · [Mindestens drei Extremfenster in Lean](COLLATZ_RUNDE30_P3_LEAN_ABSCHLUSS.md) · [Lean-Prüfung](COLLATZ_RUNDE30_LEAN_PRUEFUNG.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_30.md)

[Runde 29 · Mindestens drei Extremfenster](COLLATZ_RUNDE29_ABSCHLUSS.md) · [Lean-Teilsätze](COLLATZ_RUNDE29_LEAN_PRUEFUNG.md) · [Exakte Endkontrolle](pruefe_runde29.py) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_29.md)

[Runde 28 · Blockwörter und Extremfenster](COLLATZ_RUNDE28_ABSCHLUSS.md) · [Lean 4](COLLATZ_RUNDE28_LEAN_PRUEFUNG.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_28.md)

[Runde 27 · Symmetrie und Zyklusgrenzen](COLLATZ_ABSCHLUSS_RUNDE_27.md) · [Lean 4](COLLATZ_LEAN_PRUEFUNG_RUNDE_27.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_27.md)

## Why +1 matters | Warum das +1 zählt

> **4 → 2 → 1 → 4**<br>
> 3 · 1 + 1 = 4<br>
> 4n − (3n + 1) = n − 1

**English** · Start with any positive integer. Halve it if it is even,
or triple it and add one if it is odd. Will you always reach 1?

Only at 1 does the extra unit bring the result to exactly four times the input.
It accounts for **25%** of the result and increases the product by **33⅓%**.
Both percentages shrink as the input grows. Even a tiny relative change can
determine how many times the result can be halved.

**Deutsch** · Beginne mit einer positiven ganzen Zahl. Ist sie gerade, halbiere
sie. Ist sie ungerade, verdreifache sie und addiere eins. Erreichst du immer die 1?

Nur bei 1 ergänzt die Einheit das Dreifache zum Vierfachen.
Sie macht **25 %** des Ergebnisses aus und erhöht das Produkt um **33⅓ %**.
Beide Anteile sinken mit wachsender Eingabe. Selbst eine relativ winzige
Änderung kann bestimmen, wie oft sich das Ergebnis halbieren lässt.

## Results and thesis | Ergebnisse und These

**Proved** · Only the known cycle contains a single odd value. It is also the only positive integer cycle averaging at least two halvings per odd step.<br>
**Bewiesen** · Nur der bekannte Zyklus hat genau einen ungeraden Wert. Er ist auch der einzige positive ganzzahlige Zyklus mit durchschnittlich mindestens zwei Halbierungen je ungeradem Schritt.

**Open** · Could a cycle close with fewer halvings on average? Can an orbit be unbounded?<br>
**Offen** · Kann sich ein Zyklus mit weniger Halbierungen im Mittel schließen?
Kann eine Bahn unbeschränkt sein?

**Philosophical thesis** · Menicanin sees the special role of 1 as the key
to the conjecture. When does such a structural explanation count as a proof?

**Philosophische These** · Menicanin sieht in der Sonderstellung der Eins
den Schlüssel zur Vermutung. Wann gilt eine solche strukturelle Erklärung
als Beweis?

## Evidence and history | Nachweise und Geschichte

**[First attempt to prove nonvanishing · Erster Nicht-Null-Beweisversuch](BEWEISVERSUCH_NICHT_NULL.md)** (DE) — Partial results for families of halving patterns · Teilergebnisse für Familien von Halbierungsmustern.

[Technical report · Prüfbericht](PRUEFBERICHT_PLUS_EINS.md) · [Python](pruefe_plus_eins.py) · [Data · Daten (CSV)](filtered_collatz_results.csv)

The [first paper][first] appeared on 29 January 2025. Version 3.1 of
12 February 2025 proposed a lower bound of 0.00418 for the smallest distance
to $2n$ divided by the start $n$. [Sections 5–6 of the report][bound] show
that this ratio can be arbitrarily small without an exact return.

Die [erste Arbeit][first] erschien am 29. Januar 2025. Version 3.1 vom
12. Februar 2025 schlug 0,00418 als natürliche Untergrenze für den kleinsten
Abstand zu $2n$ geteilt durch den Startwert $n$ vor. [Abschnitte 5–6 des Prüfberichts][bound]
zeigen, dass dieser Quotient ohne exakte Rückkehr beliebig klein werden kann.

**Historical papers · Historische Fassungen (3.1)**

- The Collatz Bound · [PDF](27JanuarCollatzSchrankeEn.pdf) · [LaTeX](27JanuarCollatzSchrankeEn.TeX)
- Die Collatz-Schranke · [PDF](27JanuarCollatzSchrankeDe.pdf) · [LaTeX](27JanuarCollatzSchrankeDe.TeX)

<details>
<summary>Reproduce the results and build the PDFs · Ergebnisse prüfen und PDFs erstellen</summary>

Run these commands from the repository root. The checks use Python 3.13
and its standard library. The script tests the example below and all 29,806
rows in the filtered CSV.

Führe die Befehle im Projektstamm aus. Das Programm nutzt Python 3.13
und dessen Standardbibliothek. Es prüft das Beispiel unten und alle 29.806
Zeilen der gefilterten CSV.

```sh
python pruefe_plus_eins.py
```

With MiKTeX or TeX Live, run pdfLaTeX three times for each language
to resolve the references.

Mit MiKTeX oder TeX Live jedes Dokument für korrekte Verweise
dreimal mit pdfLaTeX übersetzen.

```sh
pdflatex The_Paradox_of_One_EN.tex
pdflatex The_Paradox_of_One_EN.tex
pdflatex The_Paradox_of_One_EN.tex
pdflatex Das_Paradoxon_der_Eins_DE.tex
pdflatex Das_Paradoxon_der_Eins_DE.tex
pdflatex Das_Paradoxon_der_Eins_DE.tex
```

</details>

<details>
<summary>Historical test case · Historisches Rechenbeispiel</summary>

**13–14 February 2025 · 13.–14. Februar 2025**

The project [withdrew the universal bound][correction] on 13 February.
The [archived README][archive] gives the 146-digit starting value published
on 14 February.

Am 13. Februar [verwarf das Projekt die allgemeine Schranke][correction].
Am 14. Februar erschien in der [README][archive] der folgende 146-stellige Start.

```text
n  =
43045749691519391662234871502175203525367331558768944682108381055353238270094588347601511591952251440777223207432030508159293304623794342789536763

2n =
86091499383038783324469743004350407050734663117537889364216762110706476540189176695203023183904502881554446414864061016318586609247588685579073526

closest_value = 86003538249760689946722862766177585044545149542931578918802111142788731229001367707983513921922704035507783219652064879004836428627681981666156114

growth =
0.002043433646955925550320348222048043390260034632581369821679007207949020041491836522183881807635519538
```

Here `closest_value` is the orbit value closest to $2n$.
The relative distance `growth` is $d(n)/n$, with $d(n)$ the absolute distance.
The minimum occurs after 790 steps. The orbit reaches 1 after 3,604 steps.

Hier ist `closest_value` der Bahnpunkt mit dem kleinsten Abstand zu $2n$.
Der relative Abstand `growth` ist $d(n)/n$ mit dem absoluten Abstand $d(n)$.
Das Minimum tritt nach 790 Schritten auf, die 1 nach 3.604 Schritten.

The archived text still includes the conclusions of version 3.1.
Its claims of universal convergence and exclusion of all other cycles remain unproved.

Im Archiv stehen auch die Schlussfolgerungen der Version 3.1.
Die dort behauptete allgemeine Konvergenz und der Ausschluss aller
weiteren Zyklen bleiben unbewiesen.

</details>

© Stevan Menicanin · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
· Contact / Kontakt · [GitHub @Clickybunty](https://github.com/Clickybunty)

[first]: https://github.com/Clickybunty/Collatz/tree/cdd8c425a842adf273bb06ae5950e4956ac91315
[bound]: PRUEFBERICHT_PLUS_EINS.md#5-abgleich-mit-den-projektdaten
[correction]: https://github.com/Clickybunty/Collatz/blob/29a6af241a3598972f9163a3098bf85fe3d7f8bf/README.md#L7-L12
[archive]: https://github.com/Clickybunty/Collatz/blob/5ee6b6884f77d0a63987547cbe5da3fa9431df67/README.md#L112-L146
