# Übergabe · Collatz-Forschung Runde 20

**Der universelle Ausschluss bleibt offen.** Die gewöhnliche Nullstelle ist im ersten Umlauf eindeutig. Die neuen Kongruenzen schränken einen Teilbereich weiter ein. In einem größeren Bereich folgt mit einem externen Satz sogar Endlichkeit. Keine dieser Aussagen beweist die Leerheit der zulässigen Menge.

Dabei sind N und M die ungeraden Extrema, $k>1$ die erste ungerade Periodenlänge, A die Summe der Halbierungsexponenten, $D=2^A-3^k$ und B der affine Zähler ab N. Alle Ergebnisse sind theoretisch. Es wurden weder Bahnen simuliert noch Kandidaten aufgezählt.

## Antworten auf die 15 Forschungsfragen

1. **Konstanten.** Untersucht wurden $\pi,e,\gamma,\ln2,\ln3,\log_2 3$, der goldene Schnitt, Primzahl- und Zetabezüge, Entropie sowie die Abschätzungen von Matveev und Rhin. Die [Bewertung nach Kategorien](COLLATZ_MATHEMATISCHE_KONSTANTEN_RUNDE_20.md) trennt Anwendungen von Analogien.
2. **3145517 und $\pi$.** Kein belastbarer Bezug. Die [exakte Rechnung](COLLATZ_PI_STRUKTURPRUEFUNG_RUNDE_20.md) rundet $(243\cdot336555+557)/26$ strikt nach oben. Schon $N\equiv3\bmod4$ widerlegt die Deutung als kleinstes gemeinsam zulässiges Minimum.
3. **Erklärte Muster.** Die Moduln 5184, 20736, 497664 und 127401984 sind $3^s2^h$. Die Paarung $3^s\mid\delta$ und $2^h\mid3\delta-1$ legt jeweils einen Vertreter fest. Fibonacci und Lucas zählen Masken mit verbotenem Doppelanstieg in gewöhnlicher Zeit. Rationale Phasen erklären die Frequenzstruktur.
4. **Numerische Ähnlichkeiten.** Die Dezimalziffern von 3145517 und die Nähe von 5040 zu 5184 tragen keinen Beweis. Der Faktor $2\pi$ in der Fourierdarstellung ist eine Einheitenwahl.
5. **Theoreme.** [Literaturprüfung](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md) mit Voraussetzungen und Quellen. Verwendbar sind Paritätskodierung, chinesischer Restsatz, das Kettenbruchkriterium von Legendre bei hinreichender Genauigkeit, Fejér-Kerne sowie Linearformen nach Matveev und Rhin. Robin liefert ein methodisches Beispiel für eine strikte universelle Äquivalenz. Eine Übertragung seiner Teilersummenabschätzung ist unbegründet.
6. **Neue Bedingungen.** Bei $243M+557<512N$ gilt formal
   $$
   M-2N\equiv101362347\pmod{127401984},\quad
   N\equiv40786939\pmod{63700992},\quad N\ge996301819.
   $$
   Mit Rhin folgt zusätzlich $N<\max(C_{512},e^{8000})$. Für $4M<9N+5$ gibt es höchstens endlich viele primitive Perioden bis auf Rotation. Für jede hypothetische Familie mit wachsendem Minimum gilt $\liminf M/N\ge2\cdot3^{1/8.616}$. Diese analytischen Folgerungen verwenden Literatur außerhalb des Lean-Beweises. Rhins Originalkapitel war nicht direkt zugänglich. Die verwendeten Fassungen wurden bei Waldschmidt und Siefken abgeglichen.
7. **Operationsstruktur.** Die [Maskenanalyse](COLLATZ_OPERATIONSSTRUKTUR_RUNDE_20.md) verbindet bekannte Paritätskodierung mit einer formal geprüften Zeitangabe. Für positive Exponenten, ungerade n und y und $k>0$ ist $2^Ay=3^kn+B$ äquivalent zur tatsächlichen Maske und zum Treffer $2y$ nach $k+A-1$ Schritten. Die Maske allein bestimmt eine Startklasse modulo $2^{A+1}$.
8. **Abstand.** [Gewöhnliche Zeit](COLLATZ_ABSTAND_ZU_2N_RUNDE_20.md) ergibt $d'=d/2-N$ bei geradem Zustand und $d'=3d+4N+1$ bei ungeradem. Negative Stellen sind im Zyklus isoliert. An geraden Stellen gilt $d=0$ oder $d\ge4$. Der Wert $\delta=M-2N$ gehört zur ungeraden Maximumstelle.
9. **Nullstelle.** Für ungerades N gilt $d_t=0\iff C^{t+1}(N)=N$. Im ersten Umlauf ist nur die letzte Halbierung vor N möglich. Der Block endet mit $4N,2N,N$ und der letzte ungerade Vorgänger erfüllt $3y+1=2^aN$, $a\ge2$.
10. **Zeit und Summe.** Einziger Treffer im ersten Umlauf ist $t=k+A-1$. Vom Maximum über l ungerade Schritte braucht man $H>l\log_2 3+\log_2(M/N)$ Halbierungen bis N. Zum Treffer sind es $l+H-1$ Operationen. Die Längentests verbinden das Gesamtbudget mit der Fensterzahl.
11. **Synergien.** [Katalog und Beweiskette](COLLATZ_SYNERGIEN_RUNDE_20.md) verbinden die 156 Einträge nach Geltungsbereich mit Runde 18 und 19. Fünf weitere erzwungene Schritte an beiden Extrema heben die Zweierklasse. Der Fehlertest von Runde 19 gilt bereits auf geeigneten Präfixen. Der Treffer aus Runde 18 wird im ganzen Umlauf lokalisiert.
12. **Widerspruch.** OFFEN. Eine endliche Ausnahmemenge im engen Gebiet kann nichtleer sein. Im äußeren Gebiet $4M\ge9N+5$ entfällt auch diese Endlichkeitsfolgerung. Keine künstliche Mindestgröße wurde für zusätzliche Zyklen angenommen.
13. **Lean.** [Prüfbericht](COLLATZ_LEAN_PRUEFUNG_RUNDE_20.md) und [21 Signaturen samt Axiomen](formal/lean/AXIOMS20.txt) dokumentieren Abstand und Uhr, Maskenäquivalenz, lokalen Resttest, Abstand vom rationalen Fixpunkt, elf Schritte, inneres Gitter und vier analytische Implikationen. Der Projektbuild und die drei Audits waren erfolgreich.
14. **Fehlender Satz.** Für jedes primitive positive Wort mit $k>1,D>0$ wäre eine Primzahlpotenz $p^e\Vert D$ mit $\sum_{j<k}2^{S_j}3^{-j}\not\equiv0\bmod p^e$ nachzuweisen. Das wäre äquivalent zu $q>1$. Die bisherigen Hebungen bei 2 und 3 liefern diesen Zeugen bei $p\ge5$ nicht.
15. **Forschungspriorität.** Rotiere zum kleinsten Rest $r_i=B_i\bmod D$ und stoppe beim ersten $2^{S_n}>3^n$. Schon vor n muss bei $q>1$ ein positiver Abrundungsfehler auftreten. Zu untersuchen ist, ob Phasen und Bewertungen einen solchen Fehler unabhängig von der Annahme $q>1$ erzwingen. Diese Richtung ist durch die lokale Äquivalenz motiviert. Bei $q=1$ verschwinden alle Reste, weshalb ein Argument mit vorausgesetztem positivem Rest zirkulär wäre.

## Git-Nachweis

Der [Forschungscommit f2afbde2464957510c0b3636b887f8c6fdb50f8c](https://github.com/Clickybunty/Collatz/commit/f2afbde2464957510c0b3636b887f8c6fdb50f8c) umfasst 16 Dateien. Beide Differenzprüfungen waren erfolgreich. Nach dem Push auf `origin/main` ergaben `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` denselben vollständigen Hash. Die drei historischen Forschungsdateien blieben außerhalb des Commits. Dieser Nachweis folgt in einem separaten Dokumentationscommit.
