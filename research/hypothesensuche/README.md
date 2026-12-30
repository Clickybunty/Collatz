# Lean-Hypothesensuche · Batch 001

Ausgangspunkt ist `8e8a22c` auf `main`. Seed **301994190537**. Dieser Lauf enthält genau 100 Aussagen. Der Startbefehl reproduziert nur Batch 001.

| Klasse | A | B | Lokale Gegenproben | Gesamt |
|---|---:|---:|---:|---:|
| FORMAL BEWIESEN | 42 | 36 | 0 | 78 |
| FORMAL WIDERLEGT | 0 | 0 | 8 | 8 |
| NUR NUMERISCH GETESTET | 0 | 0 | 0 | 0 |
| ZU SCHWACH | 0 | 0 | 0 | 0 |
| NICHT FORMALISIERBAR | 0 | 0 | 0 | 0 |
| OFFEN | 14 | 0 | 0 | 14 |

**A und B bleiben offen.** 78 bewiesene Instanzen beruhen auf zwei gemeinsamen Kriterien. Die Instanzen sind teilweise voneinander ableitbar. Eine logische Unabhängigkeit von früheren Filtern oder eine Priorität gegenüber der Literatur wurde nicht nachgewiesen. Die lokalen Gegenproben sagen nichts gegen die Existenz oder Nichtexistenz einer vollständigen Periode aus.

[Bewiesene Aussagen](FORMAL_RESULTS.md) · [Übrige Aussagen](REJECTED_RESULTS.md) · [Prüfprotokoll](TESTS.md) · [Gemeinsame Beweise](Search.lean) · [Einzelbeweise](Batch001.lean)

## Formale Grundlage

[Inventar](inventory.tsv) erfasst alle 169 versionierten Lean-Dateien und die Texte im Basisbaum (909 Markdown, 21 TeX, 93 TXT) anhand der Git-Objekte, Deklarationen und Stichwörter. Die automatische Erfassung ist keine inhaltliche Einzelbegutachtung aller historischen Fassungen. Die Auswahl folgt der [Entscheidungskette](../ausschluss/KETTE.md), den [33 Kriterien](../ausschluss/KRITERIEN.md) und der [Synthese](../../paper/collatz_forschung.tex).

| Baustein | Geltung und Verwendung |
|---|---|
| [Definitions](../../formal/lean/CollatzFormal/Definitions.lean) | `exactStep`, `oddU`, `uniqueStep`, `ordinary` verbinden Syracuse und Einzelschritte. `Cycle w` fordert Werte größer eins, Ungeradheit, Schrittgleichung, Rückkehr und Injektivität innerhalb der Periode. Letztere verhindert wiederholte Teilperioden. |
| [Words](../../formal/lean/CollatzFormal/Words.lean), [IntegerClosure](../../formal/lean/CollatzFormal/IntegerClosure.lean) | $S_i$ summiert Tiefen, $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$. Aus `openPath` folgt $2^{S_i}x_i=3^ix_0+B_i$. Bei Rückkehr gilt $C=B_k=DN$ mit $D=2^s-3^k$. Für positives D liefert `q_one` bei Teilbarkeit die normalisierte ganzzahlige Bahn. |
| [Bereiche](../ausschluss/README.md) | Die endliche Python-Rechnung für $N>2^{33}$ und die Exponentenprojektion auf $k\ge190537$, A mit $s=301994$ oder B mit $k\ge269872$ bleiben außerhalb der neuen Beweise. Die Parameter werden explizit gebunden. `sector` liefert unabhängig die strikte Schranke $16266s>25781k$. |
| [PrefixA](../ausschluss/PrefixA.lean) | `cap` begrenzt den Offset unter der Präfixdecke. Die alte feste 25er-Folge wird in keinem der 56 A-Präfixe fortgesetzt. |
| [Rank47](../../formal/lean/CollatzFormal/Rank47.lean), [Load48](../../formal/lean/CollatzFormal/Load48.lean), [Gaps48](../../formal/lean/CollatzFormal/Gaps48.lean) | Rangpackung, Deckung durch hohe Zustände und Anstiege, Kosten der Lücken zwischen virtuellen Treffern. |
| [Phase47](../../formal/lean/CollatzFormal/Phase47.lean), [Split47](../../formal/lean/CollatzFormal/Split47.lean), [Quota47](../../formal/lean/CollatzFormal/Quota47.lean) | `phaseBound` liefert $46k\le665v\le47k$. `splitCount` und `decomposition` verbinden reale, verfehlte und virtuelle Treffer mit den 29er-Abständen. |
| [abc-Bericht](../../COLLATZ_ABC_PRUEFBERICHT.md) | Im positiven Zweig ist das Radikal des Tripels $3^k+D=2^s$ gleich $6\operatorname{rad}(D)$. Eine universelle Qualitätslücke über 1,0001 ist offen. Der lokale Phasenfaktor liefert sie nicht. Keine abc-Annahme im Beweis. |

## Stärkste gemeinsame Ergebnisse

### A · `Collatz.Batch001.sieve`

Für **jedes** Wort mit den A-Parametern, $S_i\le\lfloor301994i/190537\rfloor$ für $i<k$ und $S_{26}=41$ gilt

$$
r=(2^{41}-2288108718169 B_{26})\bmod 2^{42}>984572842736
\quad\Longrightarrow\quad D\nmid C.
$$

Die Konstante ist das Inverse von $3^{26}$ modulo $2^{42}$. Bei Teilbarkeit wäre der normierte Endwert des Präfixes ungerade, also $x_0\equiv r$. Andererseits erzwingt $3Dx_0\le k2^s$ die entgegengesetzte Schranke. Lean prüft den großen Potenzvergleich direkt. A002 hat zum Beispiel $B_{26}=15902849049185$ und $r=1552277161031$. Die Aussage erfasst alle Fortsetzungen des jeweiligen Offsets. Sie braucht weder einen vorgegebenen Primteiler noch die numerische Abstiegsrechnung. Ein kleines r allein entscheidet die Rückkehr nicht. Die 14 offenen Fälle sind relativ zu diesem Beweisverfahren offen.

### B · `Collatz.Batch001.rare` und `load`

Für jeden Zyklus am Minimum $N\ge4000000$ sei $g$ die Zahl der Übergänge von unter $2N$ auf mindestens $2N$, $m$ die Zahl verfehlter virtueller Treffer und $t$ die Zahl aufeinanderfolgender virtueller Trefferpaare im Abstand 29. Für **alle** Fensterlängen $b\ge0$ gilt mit $P_b=b+1+\lfloor(N-1)/(2\cdot3^b)\rfloor$

$$
10816890t+3325\le65059k,\qquad
10036182k+39900\le10816890(P_b+(b+15)g+17m).
$$

Für $t>0$ gilt $8k=5s+v+t$. Die untere Phasenschranke für v und die strikte Sektorschranke liefern die erste Ungleichung. Lean behandelt $t=0$ gesondert. Die Deckung $k\le P_b+u+bg$ und $u\le15g+17m+12t$ für die Zahl u hoher Zustände ergeben die zweite. Sie benötigt keine obere Schranke für k oder N.

Beispielsweise erzwingt B065 bei $k\ge269872$ und $4000000\le N\le2^{34}$ mindestens $g+m\ge8750$. B083 liefert bis $2^{40}$ noch 7692, B098 bis $2^{45}$ noch 7010. Die Summen zählen Ereignisse mit ihren Gewichten, keine disjunkten Plätze. Es fehlt eine unvereinbare Obergrenze oder ein allgemeiner Hall-Konflikt. Ein Widerspruch für alle größeren Parameter folgt daraus nicht.

## Erzeugung und Prüfung

Die strukturierte Sprache in [candidates.json](candidates.json) hat die Familien A (Tiefe und Offset), L (lokale Gleichung) und B (Höhenintervall, Fenster und Gewichte). Maßgeblich ist jeweils `statement`. Die Tiefenlisten sind Erzeugungsdaten. Der formale Satz setzt nur die dort genannten Summen und Offsets voraus.

* 15 systematische Masken sind das Raster und alle Einzelabsenkungen an 14 zulässigen Stellen. Weitere 41 Masken folgen in aufsteigender SHA-256-Reihenfolge von `Seed/Maskennummer` in Dezimalschreibweise. Es gibt keine Systemzufälligkeit. Die acht L-Proben werden gezielt mit lokalem Zeugen aus den verbleibenden Masken gewählt. Ihre Trefferquote ist keine statistische Schätzung.
* Für zwölf Zweierpotenzen und drei Gewichte wählt Python unter 40 Fensterlängen die beste aus `load` berechnete ganzzahlige Untergrenze. Lean prüft jede Schranke direkt. Die Optimierung und die Maskenwahl sind keine Beweisschritte.
* Die Maskenmenge entfernt Wiederholungen. Doppelte Aussagen oder A/L-Offsets stoppen die Ausgabe. Die Implementierung ist auf genau 100 begrenzt. Es gibt keine automatische Fortsetzung.
* `#check` und `fail_if_success` prüfen die offenen Ziele und das Scheitern des konkreten Versuchs. `_barrier` widerlegt nur den lokalen Hilfssatz. `_refuted` beweist die Negation einer L-Aussage. [results.json](results.json) ordnet jedem Ziel die tatsächlich geprüfte Wurzel zu. Bei unerwarteten Lean-Fehlern bricht der Lauf ab. Für diese drei festen Familien werden nur typisierte, formal angebundene Kandidaten erzeugt. Die übrigen drei Klassen bleiben leer.
* [Batch001.log](Batch001.log) protokolliert die transitiven Axiome. [kernel.json](kernel.json) dokumentiert den separaten Nanoda-Lauf. Die 102 Wurzeln zählen 78 Beweise, acht Widerlegungen, 14 lokale Hindernisse und zwei gemeinsame Sätze.

## Reproduktion

Vom Repository-Stamm mit Python 3.13, Lean 4.36.0, `leanexport`, Nanoda und den gebauten Lake-Paketen gemäß [Paper](../../paper/README.md). Der erste Befehl erzeugt einen isolierten Projektbuild. Alternativ akzeptiert der zweite den Ordner mit `env.json` und den 109 Projektmodulen aus `research/ausschluss/verify_lean.py`. Der dokumentierte Lauf nutzte die zweite Variante mit Quellvergleich.

```powershell
python -B -X utf8 research/hypothesensuche/run.py
python -B -X utf8 research/hypothesensuche/run.py $Build
```

Die Einzelbeweise stehen als benannte Theoreme in `Batch001.lean`. Beide Varianten prüfen denselben Batch vollständig.
