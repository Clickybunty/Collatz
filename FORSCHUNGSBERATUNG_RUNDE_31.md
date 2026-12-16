# Forschungsberatung vor Runde 31

17. Dezember 2026 · Entscheidungsvorlage für Projektinhaber und ChatGPT · [Externe Quellen und sechs Lean-Nachprüfungen](COLLATZ_EXTERNE_LEAN_FORSCHUNG.md)

**Meine Empfehlung ist ein Vergleich weniger Verschiebungen auf denselben ganzzahligen Zuständen.** Beginnen würde ich mit den Verschiebungen 1 und 2. Die zweite muss die Summe zweier benachbarter Abstände der ersten sein. Zunächst sollte man beweisen, wann diese Kopplung im rationalen Modell Freiheitsgrade entfernt. Dann lässt sich gezielt prüfen, ob eine externe Höhenschranke die letzte zulässige ungerade Belegung entfernt. Der aussagekräftigste Erfolg wäre eine Familie, bei der beide Einzeltests einschließlich der neuen Höhengrenzen bestehen und erst die Kopplung scheitert.

Dies ist eine Beratung. Die Lemma-Kandidaten sind Beweispläne für die gemeinsame Auswahl. Es wurden weder neue Lean-Module angelegt noch eine Familiensuche durchgeführt.

## Was Runde 30 trägt

**LEAN-VERIFIZIERT laut [Prüfbericht](COLLATZ_RUNDE30_LEAN_PRUEFUNG.md) und [Axiomprotokoll](formal/lean/AXIOMS30.txt).** [Collatz.R30.cycleThree](formal/lean/CollatzFormal/Three.lean) gilt für eine primitive positive ganzzahlige Zusatzperiode mit globalem Minimum an $u$ und Maximum an $v$. Für $k$ ungerade Zustände gibt es mindestens drei $0\le j<k$ mit $S_v(j)\ge S_u(j)+2$. Der Zweitrefferausschluss benötigt hier keine externe Python-Falltabelle mehr. cycleRun liefert den gemeinsamen vorzeichenbehafteten Faktor, coupled die Summen über Bahnen und widthTen den isolierten arithmetischen Schluss. Die gesamte Übersetzung eines konkreten Wortes in diese Matrix ist ein separater Nachweis.

**MATHEMATISCH BEWIESEN in [Runde 30](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md).** Bei 1111212232 beträgt die Extremverschiebung 6, die Prüfverschiebung 2 und $h=7$. Alle lokalen Lauf- und M02-Grenzen liegen bei höchstens 54. Die rationale Breite $444046/6487$ liegt zwischen 68 und 69. Die beiden Zeilen
$$26a+24b=4c+6d,\qquad 12a+34b+2e=8d$$
sind einzeln innerhalb 68 mit positiven ungeraden Faktoren lösbar. Gemeinsam verlangen sie 88. Die Schärfe lässt sich am Vektor $(3,1,9,11,9)$ nachrechnen. Das Beispiel trennt die Tests. Schon der Anfang mit vier Einsen verlangt bei ganzzahligem Minimum $2^5\mid N+1$ durch $x_4+1=3^4(N+1)/2^4$ und ungerades $x_4$. Der rationale Start $87049/6487$ liegt unter 31. Die [unendliche Familie](COLLATZ_RUNDE30_FAMILIE.md) mit $h=k-1$ scheitert ebenfalls an D03 und benötigt nur eine Bahn. Damit fehlen weiterhin Belege für eine echte Trennung vom stärkeren Testbestand.

## Prioritäten und Entscheidungskriterien

| Rang | Richtung aus dem Vorschlag | Warum in dieser Reihenfolge? |
|---|---|---|
| 1 | Mehrere Verschiebungen | Die gemeinsame Herkunft aller Differenzen fehlt selbst bei vollständig gelösten Einzelmatrizen. Für 1 und 2 ist sie lokal prüfbar. |
| 2 | Externe Lean-Methoden übertragen | Die Quellenprüfung liegt vor. Präfixordnung und Rotationsgrenze liefern testbare Vorzeichen und Obergrenzen ohne Annahme eines externen m-Zyklus-Rekords. |
| 3 | Allgemeine Matrixbedingungen | Nach Einbau dieser Informationen sind Kongruenzen mit endlichen Intervallen sinnvoll. Die homogene Matrix allein besitzt ein systematisches Gegenmodell. |
| 4 | Trennende unendliche Familien | Den Vergleichskatalog vorab festlegen. Erst einen belastbaren Mechanismus nachweisen, dann Parameter verallgemeinern. |
| 5 | Weitere literaturbasierte Erweiterungen | Brox und Kettenbruchzertifikate gezielt einsetzen, sobald eine eigene Abschätzung ihre Eingangsvoraussetzungen erfüllt. |

Eine weitere Zählung fester Trefferzahlen würde ich zurückstellen. Auch eine vollständige kontrahierende Blocküberdeckung ist als Einstieg zu restriktiv. [cycleBlocks und Schnittgraph](COLLATZ_RUNDE30_P5_SCHNITTGRAPH.md) bleiben wichtige Kontrollen für einen behaupteten Zugewinn.

## Lemma A · Gemeinsame Potentiale und Rang der Verschiebungen

**Kandidat für eine exakte Strukturformel.** Sei $a$ ein primitives Wort positiver Tiefen, $k>1$, $A=\sum a_i$, $G=2^A-3^k>0$. Alle Indizes sind zyklisch. Wähle $1\in D\subseteq\{1,\ldots,k-1\}$. Für $s\in D$ sei $d_i^s$ eine Abstandsvariable. Sie ist hier keine Präfixdifferenz. Fordere
$$\sum_i d_i^1=0,\qquad d_i^s=\sum_{j=0}^{s-1}d_{i+j}^1,\qquad
2^{a_i}d_{i+1}^s=3d_i^s\quad\text{falls }a_i=a_{i+s}.$$
Im ungerichteten Graphen auf allen $k$ Positionen verbinde $i$ und $i+s$ genau bei dieser Tiefengleichheit für $s\in D$. Auch isolierte Knoten zählen. Sei $c(D)$ die Komponentenzahl.

**Ziel.** Der rationale Lösungsraum dieser Gleichungen hat Dimension $c(D)-1$. Sind die Abstände gerade ganze Zahlen, so entsprechen sie eindeutig einem ganzzahligen Potential mit geraden Werten, $z_0=0$ und $d_i^s=z_{i+s}-z_i$. Die Dimensionsaussage betrifft ausschließlich die lineare Relaxation ohne Ungeradheit der Faktoren, Breite, Extremstellen oder Vorzeichen.

**Beweisskizze.** Setze $z_i=\sum_{j<i}d_j^1$. Die Nullsumme erlaubt Schnitte über den Index null. Die weiteren Gleichungen für Summen identifizieren alle Sehnen und liefern automatisch jede Bahnnullsumme. Schreibe
$$b_i=2^{a_i}z_{i+1}-3z_i.$$
Auf einer Kante lautet die letzte Gleichung genau $b_{i+s}=b_i$. Vor der Normierung ist die lineare Abbildung $z\mapsto b$ über den Rationalen invertierbar. Der homogene Umlauf erzwingt $Gz_0=0$, danach verschwinden alle Einträge. Komponentenweise konstante $b$ haben Dimension $c(D)$. Translation um $t$ addiert $(2^{a_i}-3)t$ zu $b_i$, also eine auf jeder Komponente konstante Größe. Der Schnitt $z_0=0$ entfernt exakt eine Dimension. Die ganzzahlige Potentialaussage folgt direkt aus den Partialsummen, ohne rationale Inversion.

**Einsatz im Ganzzahltest.** Bei einem maximalen gemeinsamen Lauf der Länge $L$ mit $L+1$ Positionen, Präfixsummen $S_i$ und kleinerer nächster Tiefe $m_R$ fordere wie bei cycleRun
$$d_{b+i}^s=C_{R,i}n_R,\quad C_{R,i}=2^{m_R+S_L-S_i}3^i,\quad n_R\in2\mathbb Z+1.$$
Primitivität garantiert ein Ende mit verschiedenen Tiefen für jede nichttriviale Verschiebung. Für $L=0$ bleibt die Endbewertung. Die durch $z$ rekonstruierten Werte müssen paarweise verschieden sein, die vorgeschriebenen Extremstellen besitzen und $\max z-\min z\le W_{\rm oben}$ erfüllen. Diese letzte Bedingung testet auch Paare außerhalb von $D$. Für einen fairen Vergleich ist separat auszuweisen, ob erst sie den Widerspruch erzeugt.

Eine zusätzliche Verschiebung entfernt genau so viele rationale Dimensionen wie sie Komponenten zusammenführt. Ein unveränderter Rang schließt einen Paritäts- oder Intervallgewinn nicht aus. Auf der formalen Seite genügen zunächst zyklische Teleskopsummen, danach ein Kernargument in endlichdimensionalen rationalen Vektorräumen. Die Brücke von cycleRun und coupled zur neuen Summengleichung ist getrennt von der Rangformel zu prüfen.

### Warum Smith-Normalformen allein nicht reichen

Für jedes solche Wort gibt es die rationale Schließung $x_i=Z_i/q$ mit gemeinsamem gekürztem ungeradem Nenner. Aus $2^{a_i}Z_{i+1}=3Z_i+q$ folgen ungerade Zähler. Subtraktion hebt $q$ auf. Am Laufende ist die Zweierbewertung der Zählerdifferenz exakt die kleinere Tiefe, da nach Ausklammern eine ungerade und eine gerade Zahl subtrahiert werden. Somit lösen die Zählerdifferenzen **alle** homogenen Sehnen- und Laufgleichungen gleichzeitig, einschließlich ungerader Faktoren und korrekter Vorzeichen. Ihre Breite ist $qW$. Rationale Umläufe wie $19/5,31/5,49/5$ illustrieren die Skalierung. Ohne eine Beschränkung der Skala ist der beabsichtigte allgemeine Widerspruch **WIDERLEGT**.

Nach Vorzeichenwahl schreibe die Faktoren als $\varepsilon_R(1+2t_R)$ mit $0\le t_R\le\lfloor(U_R-1)/2\rfloor$. Für jede ganzzahlige Zeilenkombination können die verbleibenden Variablen nur Werte in ihrem Summenintervall und in der durch den doppelten Koeffizienten-ggT bestimmten Restklasse liefern. Nach Fixierung einzelner enger Variablen lässt sich das gegen den benötigten Rest prüfen. Smithfaktoren und Minoren helfen bei der Projektion. Das Weglassen der Intervalle würde gerade die Skalierungsinformation verlieren.

### Wo die Rekonstruktion von G03 beginnt

Sind alle Positionen gleicher Tiefe je verbunden, bleibt ein Parameter pro vorkommender Tiefe vor Translation. Bei zwei Tiefen bleibt nach Translation nur eine rationale Richtung, die der Zählerdifferenzen. Bei mindestens drei Tiefen lassen die linearen Gleichungen im Allgemeinen weitere Richtungen zu. Erzwingt man zusätzlich ein gemeinsames ganzzahliges Startniveau $t$ mit
$$b_i+(2^{a_i}-3)t=1\quad\text{für jedes }i,$$
erhält man die vollständige affine Rekursion und damit über den Umlauf wieder $G\mid B_k$. Das wäre als allgemeiner neuer Test zirkulär, wenn man den benötigten Widerspruch bereits aus der Nichtteilbarkeit übernimmt. Ich würde gezielt Fälle mit $c(D)\ge3$ und ohne diese letzte Gleichung wählen.

## Lemma B · Von der externen Rotationsgrenze zu Laufkapazitäten

**Kandidat mit zwei unabhängig überprüften externen Bausteinen.** Sei ein tatsächlicher primitiver positiver ganzzahliger Zusatzzyklus wie oben vorausgesetzt. Rotiere zum Minimum $x_0=N$. Setze $\Lambda=A\ln2-k\ln3>0$, $\rho=e^\Lambda$, $T_i=3^i/2^{S_0(i)}$ für $0\le i<k$. Hier bezeichnet $T_i$ einen Faktor. Mit $w$ als HH-Aufrundungswort der Länge $A$ mit $k$ Einsen setze
$$H=\min\left\{\frac{k}{3\Lambda},\ \frac{\phi(w)}G,\
\frac{\rho}{3\Lambda}\left(\frac{k}{2\ln2}+\frac{3k}{1330}+665\right)\right\}.$$
Ist für zwei verschiedene Stellen $i,j$ die Richtung $x_j>x_i$ vorgegeben, so soll gelten
$$0<x_j-x_i\le H\left(\rho T_j-\max(1,T_i)\right).$$
Für jeden Lauf und jede gewählte Orientierung ordne jedes Paar vom kleineren zum größeren Zustand. Dann muss
$$|n_R|\le\min_{p=0,\ldots,L}
\left\lfloor\frac{H(\rho T_{j_p}-\max(1,T_{i_p}))}{C_{R,p}}\right\rfloor$$
gelten. Ein Wert unter eins verbietet die Orientierung, ein gerader positiver Wert kann auf den vorigen ungeraden reduziert werden.

**Beweisweg.** Das Produkt der Faktoren $1+1/(3x_i)$ ist $\rho$. Logarithmieren gibt $0<\Lambda\le k/(3N)$. Aus [HH-Lemma 5 und Alicks sharp_cycle_bound_665](COLLATZ_EXTERNE_LEAN_FORSCHUNG.md) folgen die anderen beiden Grenzen für $N$, weil der Kurzschritt in $A$ Schritten genau $k$ ungerade Schritte zählt und sein Minimum $N$ ist. Jedes Präfixprodukt liegt zwischen 1 und $\rho$. Daher
$$N\max(1,T_i)\le x_i\le N\rho T_i.$$
Subtraktion bei positiver Differenz sichert zuerst die Positivität der Klammer. Erst dann darf $N$ nach oben ersetzt werden. Indizes nach dem Umlauf werden vor der Berechnung auf $0,\ldots,k-1$ reduziert. HH-Lemma 4 kann bei vergleichbaren Präfixen die Richtung vorgeben. Sonst sind beide Vorzeichen zuzulassen, innerhalb eines Laufs jeweils einheitlich.

**Prüfgrenze.** Die Formel verwendet keine individuelle Auswertung von $B_k\bmod G$. Der Maximin-Term ist ein Extremwert für die ganze Klasse $(A,k)$. Für kleine $k$ kann der Rest 665 die analytische Abschätzung unbrauchbar machen. Auch bei großer Periode kann die Rundung unverändert bleiben. Die Kontrollrechnung soll deshalb dieselben Variablen einmal mit den alten Schranken, einmal mit HH und einmal zusätzlich mit Alick vergleichen. Für Lean sind die Zeitumrechnung, der Minimalitätstransfer und zertifizierte Abrundungen die kritischen Übergänge. Die beiden Verbindungssätze sind hier **nicht Lean-verifiziert**.

## Alternative und konkreter Ablauf für die Entscheidung

Eine eigenständige Alternative ist die Verteilung der Abstiege über die Komponenten aus Lemma A. Die [Brox-Portierung](COLLATZ_EXTERNE_LEAN_FORSCHUNG.md) verlangt im sehr großen Bereich $k\ge2^{1500}$ mindestens $2\ln k$ Tiefen ab zwei. Die Familie aus Runde 30 hat nur drei solche Positionen trotz $h=k-1$. Ein neuer Familientest sollte daher wachsendes $m$ zulassen. Viele Abstiege können räumlich konzentriert sein. Aus ihrer Zahl allein folgt keine hohe Zahl von Kanten gleicher Tiefe. Deshalb würde ich diese Richtung erst vorziehen, wenn eine Verteilungsaussage statt einer weiteren Zählgrenze vorliegt.

1. **Erster Arbeitsauftrag nach Freigabe.** Lemma A für $D=\{1,2\}$ und $k\ge3$ am Zyklusmodell formulieren. Die Projektion auf die Einzeltests, die Potentialdarstellung und die rationale Dimension getrennt beweisen. Das Zehnstellenwort dient nur als Regression, da bereits die Verschiebung 2 scheitert.
2. **Vergleich vorab festlegen.** Für eine behauptete Trennung positive Zeugen pro Einzelverschiebung unter identischen Grenzen verlangen. D03, M02, segmentWidth, Anstiegs- und Teilwegtests, cycleThree, cycleBlocks und die einschlägigen bisherigen Strukturverbote einzeln protokollieren. G03 als vollständiges Entscheidungskriterium separat führen. Ein Wort, das G03 tatsächlich besteht und zugleich sicher ausgeschlossen wird, wäre ein Widerspruch in der Prüfung.
3. **Rückkopplung nur mit messbarem Gewinn.** Ein neues Vorzeichen, eine kleinere Menge ungerader Faktoren oder eine neue unabhängige Sehnenbedingung rechtfertigt eine erneute Matrixprüfung. Bei einem Widerspruch die entscheidenden Zeilen und ganzzahligen Restintervalle als kleines Zertifikat sichern. Bei bloßer Änderung einer reellen Konstante ohne Auswirkung auf die Kandidaten endet der Durchlauf.
4. **Verallgemeinerung.** Zuerst eine nachvollziehbare Trennung für ein Wort, dann eine Familie mit unbeschränktem $h$ und möglichst wachsendem $m$. Werden die alten Tests nur teilweise geprüft, ist die Reichweite ausdrücklich auf die geprüften Tests zu beschränken.

**OFFEN bleibt der entscheidende Schritt.** Für jedes primitive Kandidatenwort müsste man aus unabhängig kontrollierten Höhen und Kongruenzen erzwingen, dass jede zulässige gemeinsame ganzzahlige Belegung die verfügbare Breite überschreitet oder eine andere notwendige Bedingung verletzt. Das skalierte rationale Modell erklärt, warum zusätzliche homogene Gleichungen allein diesen Schritt nicht liefern. Selbst ein universeller Ausschluss zusätzlicher positiver Zyklen ließe die Frage unbeschränkter nichtperiodischer Bahnen offen.

## Git-Nachweis

Am 17. Dezember 2026 wurde der [Beratungscommit 192db05a605f1a1078a1092b907305afd07d3297](https://github.com/Clickybunty/Collatz/commit/192db05a605f1a1078a1092b907305afd07d3297) mit beiden Berichten von main auf origin/main gepusht. Der direkte Abruf von refs/heads/main ergab dieselbe SHA wie der lokale HEAD. Die drei bereits unversionierten Forschungsdateien blieben unangetastet. Dieser Nachweis folgt im separaten Dokumentationscommit.
