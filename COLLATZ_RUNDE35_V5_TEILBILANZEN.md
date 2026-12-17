# V5 · Teilmomente, gemeinsame Zustände und diskrete Lücken

**Drei vollständige Vergleichswörter bestehen den lokalen L4-Vorzeichentest und scheitern am ersten Teilmoment.** Die Verbesserung betrifft die angegebene Projektion. Die direkte exakte Fortsetzung erkennt den Konflikt ebenfalls.

## Ableitung mit richtigen Rändern

Mit $e_i=D_ix_{i+1}-3x_i-1$ gilt
$$x_i-1=(4-D_i)x_{i+1}+4(x_i-x_{i+1})+e_i.$$
Auf $[u,v)$ definiere $F_{uv}=\sum(x_i-1)$ und $C^*_{uv}=\sum(4-D_i)x_{i+1}+4(x_u-x_v)$. Dann $C^*_{uv}-F_{uv}=-\sum e_i$. Bei Gewichten $b_i$ ist der vollständige Rand- und Innenterm
$$4\left(b_ux_u-b_{v-1}x_v+\sum_{j=u+1}^{v-1}(b_j-b_{j-1})x_j\right).$$
Das folgt durch Indexverschiebung. Die Fehlerkomponente E erhält Gewicht $\sum_{i\in E}b_i$. Bei mehreren Zeilen bleiben alle Schnittzustände dieselben. Die [Lean-Sätze](formal/lean/CollatzFormal/Capacity.lean) asymm, thread und pathBalance behandeln Einzelzeile, gewichtete Summe und ungewichtete Randformel. zeroTrap beweist die entscheidende Grenze auch auf einem echten Teilweg. Sobald die Summe null und jeder Fehler nichtnegativ ist, sind alle Schritte exakt. Deshalb werden hier die erreichbaren Teilmomente ausdrücklich **vor** der Vorzeichenforderung berechnet.

## Drei getrennte Stufen

Alle folgenden Wörter haben h=14 und dieselben globalen Filter einschließlich V2-D03 wie die stärkeren V7-Wörter. Sie sind ein gesonderter Vergleich ohne alten Nullweg. Die vier inneren Schritte besitzen zwei übergreifende Fehler e,g, je zweimal. Somit ist $D^*=C^*-F=-2(e+g)$. Die beiden exakten Einzelhälften bestehen separat. Die beiden Fehlergleichheiten sind gemeinsam mit Nichtnegativität erfüllbar, sogar innerhalb eines injektiven globalen Weges, der draußen nur Nichtnegativität und die exakten Endstücke verlangt. Die Teilbilanz wird von dieser positiven Belegung unabhängig auf **allen** gekoppelten Wegen ausgewertet.

| Wort | N, Start i, Tiefen | F-Bereich | $C^*$-Bereich | alle erreichbaren $D^*$ |
|---|---|---|---|---|
| [plain](research/round35/cost_plain.json) |33019,171,2121|501116–501284|500900–500996|−336,−312,−288,−264,−240,−216,−192,−168|
| [strictlink](research/round35/cost_strictlink.json) |73855,119,2112|2058488–2058824|2058464–2058776|−96,−72,−48,−24|
| [gaplink](research/round35/cost_gaplink.json) |66943,103,1221|1424276–1424684|1424108–1424924|−312,−192,−144,−24,24,96,144,312|

**Plain.** Schon die getrennten Grenzen liefern ein Defizit von mindestens 120. Gemeinsam steigt es auf 168. Ein positiver Zeuge ist (0,108).

**Strictlink.** Die getrennten diskreten Summenmengen teilen 2058632 und 2058776. Dennoch beträgt die Differenz bei jedem gemeinsamen Lift höchstens −24. Beide Fehler können einzeln sogar null werden, (24,0) und (0,36) sind nichtnegativ. Die gekoppelte Liste ist (48,−36), (−72,120), (24,0), (0,36), (96,−84), (72,−48). Eine beliebige Mischung verschiedener Zeilen als vermeintlich gemeinsamer Weg ist unzulässig.

**Gaplink.** Die getrennten Mengen teilen fünf Werte. Die konvexe Hülle von $D^*$ enthält null, der tatsächliche Abstand zu null ist mindestens 24. Insbesondere (−12,24) und (180,−192) liefern −24 und 24. Der nichtnegative Zeuge (60,96) erfüllt den L4-Test. Die vollständige Enumeration liefert 16 Wege. Die [Lean-Sätze strict35 und gap35](formal/lean/CollatzFormal/Capacity.lean) schließen die Gleichheit direkt auf den parametrisierten Gittern aus, teilweise sogar mit weniger Indexgrenzen.

Bei allen drei Fällen enthält die Projektion ohne Bindung die Null. Reine Listenpackung, Injektivität und die lokalen Vorzeichen überleben. Auch die globale Summenbedingung wurde separat mit demselben gebundenen positiven Fenster realisiert. Der Einsatz der gemeinsamen **Teil**summe bringt somit gegenüber diesen Einzelprüfungen einen zusätzlichen Ausschluss. Eine vollständig exakte Anfangsprüfung über das Prüfbudget hinaus wäre stärker.

## Mehrere gleichzeitig notwendige Bilanzen

Das V7-Wort 20Bplus liefert den ergänzenden Fall. Dort ist $D^*=0$ etwa bei (−72,72). Einzeln erfüllen (0,−12) die Zeile e=0 und (−24,12) die Zeile $e+2g=0$. Auch die Gesamtzeile $e+g=0$ ist separat möglich. Die ersten beiden Zeilen zusammen erfordern (0,0), das in der vollständigen Liste fehlt. Beide Zeilen entstehen durch Gewichte auf der ersten Kante bzw. auf den ersten drei Kanten der Folge e,g,g,e. Sie teilen Variablen. Das zeigt den Verlust durch Summation, aber der Rang zwei stellt hier schon beide Fehler exakt wieder her. Keine zusätzliche Behauptung gegenüber exakter Fortsetzung.

## Kosten, Negativkontrollen und Zertifikate

Die drei Zeilen prüften 15552, 10395 und 26880 Fünfertupel, entsprechend 288, 385 und 480 Anfangstripeln. Der direkte innere Nulltest benötigte nur 11, 10 und 15 Schritte. Die [Daten](research/round35/certificates.json) enthalten unter paths je Zeile die Zustände, e und g, F und $C^*$. Der ältere strict-Treffer mit N=29423 scheitert an einer durchgehenden positiven Kette und hat keine gemeinsamen diskreten Summen. Der erste gap-Treffer wurde wegen fehlender gemeinsamer positiver Einbettung im verwendeten Kettentest durch gaplink ersetzt. Die verschiedenen Durchläufe können dasselbe Wort liefern, insbesondere strictchain und strictlink. Sie zählen nicht doppelt.

[Suche](kapazitaet_runde35.py) und [unabhängiger Prüfer](pruefe_runde35.py). Der verschärfte Lauf endete bei Versuch 6020 nach 1047 passenden Boxgrößen, 147 Projektionen nach Einzeltests und 75 mit einem nichtnegativen gekoppelten Weg. Diese Zahlen sind keine Häufigkeitsschätzung für primitive Wörter.
