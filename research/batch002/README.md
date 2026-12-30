# Batch 002 · Präfixfortsetzung und Lastgrenzen

Ausgangspunkt ist Commit `6e7b3b6265f12c3a54b8b1b0e35c647d5e5dca62`. **Genau 100 neue Kandidaten**, fester Seed **2026123002**. [Beweise](FORMAL_RESULTS.md) · [Grenzen und Gegenproben](REJECTED_RESULTS.md) · [Prüfprotokoll](TESTS.md)

| Familie | Bewiesen | Widerlegt | Offen | Zu schwach |
|---|---:|---:|---:|---:|
| R001–R014 · Fortsetzung früher offener Präfixe | 14 | 0 | 0 | 0 |
| A015–A038 · variables Modul und Größenbudget | 24 | 0 | 0 | 0 |
| B039–B062 · mit k wachsende Höhenobergrenze | 0 | 0 | 24 | 0 |
| F063–F068 · freie Lastschwelle | 6 | 0 | 0 | 0 |
| M069–M086 · Kongruenz und Last | 18 | 0 | 0 | 0 |
| P087–P092 · fehlende Endparität | 0 | 6 | 0 | 0 |
| W093–W096 · erreichbare lokale Untergrenze | 0 | 0 | 0 | 4 |
| O097–O100 · zusätzliche Lasteinheit | 0 | 0 | 4 | 0 |
| **Gesamt** | **62** | **6** | **28** | **4** |

Die 62 Instanzen teilen Beweisideen. Ihre logische Unabhängigkeit ist nicht behauptet. **Die allgemeinen Lemmas A und B und die Collatz-Vermutung bleiben offen.**

## A · Alle 14 früher offenen Fälle dieses Siebs sind geschlossen

Für ein positives periodisches Tiefenwort sei $S_n$ die Summe der ersten n Tiefen, $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$, $C=B_k$ und $D=2^{S_k}-3^k$. Aus $D>0$ und $D\mid C$ konstruiert der vorhandene Satz `Word.q_one` zusammen mit `normalized` und `oddZ` einen ganzzahligen ungeraden Pfad mit $Dx_0=C$.

[General002.lean](General002.lean) beweist `transport` für **beliebige** n und $d=S_n$. Für $M=2^{d+1}$, $B_n\equiv a\bmod M$ und $3^nr+a\equiv 2^d\bmod M$ folgt $x_0\equiv r\bmod M$. Denn $2^dx_n=3^nx_0+B_n$, der Endwert ist ungerade und $3^n$ ist modulo M kürzbar. Es genügt eine Restklasse des Offsets. Die A-Instanzen nutzen zwölf verschiedene Zweierpotenzen von $2^{43}$ bis $2^{61}$ unter dem expliziten Budget $C<D(H+1)$, $H=984572842736$. Sie benötigen keine feste Periode und keine Präfixdecke. Das Budget muss bei der Anwendung begründet werden.

Für $k=190537$, $S_k=301994$ und $S_i\le\lfloor301994i/190537\rfloor$ für $i<k$ beweist `capA` genau dieses strikte Budget. Der Übergang $C\le DH$ wäre vor der Teilbarkeitsannahme zu stark. Unter Teilbarkeit folgt $x_0\le H$. Falls $0\le r<M$ und $H<r+M$, bleibt höchstens $x_0=r$. Für die 14 alten Fälle liegt r tatsächlich im Intervall. `follow` prüft mittels `uniqueStep` jedes Glied der erzwungenen Fortsetzung. Spätestens nach 34 Kanten überschreitet die Tiefensumme das Raster.

Beispiel R001 zum früheren A001. Aus $r=737824103419$ ergibt sich $S_{31}=54$ bei erlaubten 49. Der frühere lokale Zeuge bleibt korrekt, scheitert aber bei der Fortsetzung. Die 14 Sätze `old_A…` in [Batch002.lean](Batch002.lean) haben als Typ direkt die importierten offenen Propositionen aus Batch 001. Sie zählen als Rückprüfung. Die 14 neuen R-Ziele verwenden die schwächere Offsetkongruenz. Für andere Präfixe fehlen weiterhin eine vollständige Überdeckung und eine einheitliche Verletzung.

## B · Größere Höhenbereiche und freier Lastparameter

N ist das markierte Minimum eines `Cycle w`. Dabei zählt g Anstiege von unter $2N$ auf mindestens $2N$, m die verfehlten virtuellen Treffer. Die Summe misst Ereignisse. Eine Gleichsetzung mit disjunkten Plätzen oder einer Geldgröße ist nicht nötig.

* `coarse` kombiniert `runCover` mit dem ersten Teil von `highGaps` für beliebige b. Es gilt $k\le b+1+\lfloor(N-1)/(2\cdot3^b)\rfloor+(b+27)g+29m$. F063 liefert für jedes natürliche t bereits aus $486(6+32t)+N\le486k$ die strikte Grenze $g+m>t$. Es gibt keine externe Höhen- oder Periodenuntergrenze.
* Die 24 B-Hypothesen testen eine affine Höhenobergrenze. Ihre jeweilige Lastungleichung lässt ein abstraktes Zahlenbeispiel zu. Das ist keine Widerlegung mit einem echten Zyklus. Lean beweist zu jeder Hypothese eine Variante mit um $2\cdot3^b$ reduzierter Obergrenze. Diese 24 Zusatzsätze sind **nicht** als erfolgreiche Kandidaten gezählt. 20 davon kommen dank `coarse` ohne $N\ge4000000$ aus.
* Zum Beispiel liefert `B042_restricted` bei $k\ge269872$, $N\ge4000000$ bereits $g+m\ge8750$, wenn
  $$N\le17244197568+2958505(k-269872).$$
  Schon am linken Rand liegt diese Grenze 64.328.384 über $2^{34}$. Für die ursprünglich angesetzte Grenze 17.247.386.214 reicht das gewählte Fenster bei $k=269873$ rechnerisch nicht. Der betreffende Zeuge ist in `B042_barrier` exakt geprüft.
* O097–O100 verlangen jeweils eine weitere Lasteinheit. Auch hier reicht die einzelne Ungleichung nicht. Eine globale Unverträglichkeit der notwendigen Last mit sämtlichen verfügbaren Kapazitäten bleibt offen.

## Kombination ohne widersprüchliche Periodenannahmen

`coupled` setzt das allgemeine Kongruenzlemma direkt auf die Bahn eines Zyklus an. $N<r+2^{d+1}$ und $r<2^{d+1}$ erzwingen $N=r$. Dieser Wert geht in `Batch001.load` ein. Die Kombination benutzt keine Festlegung $k=190537$. Für $k\ge269872$ und $4000000\le N\le2^{34}$ ergeben die 18 gewählten Präfixe Lastgrenzen von 8755 bis 8935. Beispiel M082 erfordert $S_{23}=34$ und $B_{23}\equiv234461010707\bmod 2^{35}$. Dann ist $N=9713783975$ und Fenster 12 liefert **$g+m\ge8935$**. Diese Schranke gilt nur unter den genannten Präfixbedingungen. Die Existenz einer Vervollständigung wird nicht vorausgesetzt.

## Auswertung und Reproduktion

[generator.py](generator.py) ordnet Masken und Startwerte deterministisch per SHA-256 von `Seed/Familie/Index`. R, B, F und O verwenden systematische Auswahl. Python liefert nur Vorschläge und Zertifikatsdaten. Eine Prüfung gegen alle 100 früheren Aussagen und die 100 neuen Ziele verhindert Wiederholungen von Formeln. Die sechs P-Fälle widerlegen nur eine lokale Schlussregel ohne ungerades Ende. W beweist eine erreichbare Schranke innerhalb des Budgets. Bei B und O prüft Lean den Zieltyp, den gescheiterten Beweisversuch und ein Gegenmodell zur benutzten arithmetischen Relaxation. Die Einstufung erfolgt erst nach dem erfolgreichen Export und der unabhängigen Prüfung. Die Dateien [candidates.json](candidates.json) und [results.json](results.json) trennen Ziel, tatsächlich geprüfte Formel, Parameter und Wurzel.

Das Archiv enthält ausschließlich Dateien dieses Laufs und benötigt die bestehenden Projektquellen und Abhängigkeiten für die Wiederholung. Im ausgecheckten Repository liegt es entpackt unter `research/batch002/`. Die Befehle in [TESTS.md](TESTS.md) reproduzieren nur Batch 002. `COMMIT_SHA.txt` im ZIP nennt den Ergebnis-Commit. Ein nachfolgender Commit fügt das daraus gebaute Archiv hinzu.
