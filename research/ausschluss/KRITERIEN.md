# Kriterien, Beweisstatus und Gegenproben

Notation und neue Herleitungen im [Prüfbericht](README.md). BEWIESEN bezeichnet eine mathematische Folgerung mit den genannten Voraussetzungen. NUMERISCH BESTÄTIGT bezeichnet einen begrenzten Test. VERMUTET und OFFEN berechtigen zu keiner Streichung. Die Übersicht fasst gleichartige Varianten zusammen. Die verlinkten Originale enthalten die jeweiligen Detailhypothesen.

| Nr. | Voraussetzung und notwendige Bedingung | Status | Konsequenz oder Grenze |
|---|---|---|---|
| 1 | Erste Rückkehr am Minimum, $k>1$, alle $x_i>1$ ungerade, verschieden, dreierfrei, $N\equiv3\bmod4$ | BEWIESEN | [S01](../../COLLATZ_S01_AEQUIVALENZBEWEIS.md). Wiederholte Darstellung auf Grundperiode kürzen |
| 2 | Exakte Kante $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$ | BEWIESEN | Falsche Bewertung oder Parität streichen |
| 3 | $D>0$, $C_i>D$, $C_0=\min C_i$, $D\mid C_0$ | BEWIESEN | [Grain](../../s01/Grain.lean). Für ein volles Wort genügt eine Markierung |
| 4 | $p^e\parallel D\Rightarrow p^e\mid C_i$ für alle $i$ | BEWIESEN | Schon ein bekannter verletzter Teiler genügt. Vollständige Erfüllung ist genau die Teilbarkeit |
| 5 | $D/\gcd(C,D)=1$ | BEWIESEN | Jeder größere gekürzte Nenner ist mindestens 5. Kein abc-Test |
| 6 | $M+1\le(3/2)^{k-1}(N+1)$ und $k/(3M+1)<K<k/(3N)$ | BEWIESEN | Höhen- und Exponentenintervalle schneiden, bei festem $k$ endlich |
| 7 | $N\ge4000000$, $E\ge35$ | BEWIESEN | [fourMillion, thirtyFive](../../formal/lean/CollatzFormal/ThirtyFive47.lean). Ältere stärkere Gesamtansprüche nicht pauschal als Lean-Ergebnisse übernommen |
| 8 | Abstieg für jeden zulässigen Start unter $2^{33}$ | NUMERISCH BESTÄTIGT | Vollständiger endlicher Bereich mit dem Anhebungsbeweis aus Abschnitt 2 |
| 9 | $N>2^{33}$, Nachbarbruchintervall und strikte Richtungsregel für $t<190537$ | BEWIESEN | Längenlücke und Präfixausschlüsse in Abschnitt 3 |
| 10 | $N\ge4000000$, lokale normierte Phasen mit $w=1{,}0001$ | BEWIESEN | [665er-Raster](../../COLLATZ_RUNDE47_PHASEN665.md), $46k\le665v\le47k$ |
| 11 | Virtuelle Ersttreffer im Band bis $21N/20$ | BEWIESEN | [Nur drei Typen](../../COLLATZ_RUNDE47_12_17_29_STRUKTUREN.md). Nicht auf echte Lücken übertragen |
| 12 | $E=c_{29}+v-m$, bei $J$ echten Lücken mit $8d-5S\ge2$ gilt $m\le22J,\ J\le E,\ J\ge c_{29}-\lfloor(v-m)/3\rfloor$ | BEWIESEN | [Anschlüsse](../../COLLATZ_RUNDE47_ERZWUNGENE_ERWEITERUNG.md). Unmögliche Typenzahlen streichen |
| 13 | $3NK+L<kD_0$ für gemeinsame Untergrenze $L\le Q$ | BEWIESEN | [R49](../../COLLATZ_RUNDE49_ZENTRALE_AUSSCHLUSSFORMEL.md). Gleichheit reicht zum Ausschluss |
| 14 | $Q\ge\max(5u/16,u/4+19(v-m)/84,g/3+(u-g)/4)$ | BEWIESEN | [Paar- und Laufkosten](../../COLLATZ_RUNDE47_KOMPENSATIONSKAPAZITAET.md), gemeinsame Quellen nur einmal bezahlen |
| 15 | Niedrige Fenster von $b$ Kanten, $P_b=b+1+\lfloor(N-1)/(2\cdot3^b)\rfloor$, $k-P_b\le u+bg$ | BEWIESEN | [Rang](../../formal/lean/CollatzFormal/Rank47.lean), [Deckung](../../COLLATZ_RUNDE48_KOMPENSATIONSVERLUST.md). Gleiche Wörter erzwingen Endabstand mindestens $2\cdot3^b$ |
| 16 | $\gcd(k,s)=1,\ kK<\ln2$ | BEWIESEN | [R49](../../COLLATZ_RUNDE49_KONTINUIERLICHE_OPTIMIERUNG.md). Exakte Stufenregel und Ränge in Abschnitt 5. Sonst diesen Test überspringen |
| 17 | $\mu=\operatorname{avg}(1/x_i)$, $V=\sum(1/x_i-\mu)^2$ | BEWIESEN | [Kantenstreuung](../../COLLATZ_RUNDE51_MINDESTSTREUUNG.md) $V\ge k\mu^2(N-1)/(5(7N+1))$ |
| 18 | $N\ge4000000$, 665 Verschiebungen | NUMERISCH BESTÄTIGT | R51-Zertifikat reproduziert $V\ge(1111388741901/27982361258099)k\mu^2$ mit dem dortigen Papierbeweis. Größere Untergrenze wählen |
| 19 | $c_N=1/(2(3+1/N)^2)$ | BEWIESEN | [Jensen](../../COLLATZ_RUNDE51_KOMPENSATION.md) verlangt $3Nk(\exp((K+c_NV)/k)-1)+L<kD_0$. Bei Untergrenzen für $V,L$ bleibt der Test sicher |
| 20 | Ab Minimum $S_i+h_i\le e_i=\lfloor i\log_2(3+1/N)\rfloor$ | BEWIESEN | [Offsetverlust](../../COLLATZ_RUNDE49_ZENTRALE_AUSSCHLUSSFORMEL.md). $DN+\sum3^{k-1-i}(2^{e_i}-2^{S_i})=\sum3^{k-1-i}2^{e_i}$, nur unabhängiger Mehrverlust schließt aus |
| 21 | Präfix bis $j$, $t=k-j$, $d=s-S_j$ | BEWIESEN | [R50](../../COLLATZ_RUNDE50_ZENTRALE_FORMEL.md). $R=2^dN-3^tx_j$ muss exakt Restoffset sein. Intervalle nur Vorprüfung |
| 22 | Letzte Tiefen $a,b$ und Quellen $z',y'$ vor $N$ | BEWIESEN | [Endpaar](../../COLLATZ_RUNDE51_RUECKKEHRTIEFEN.md). $3y'=2^bN-1,\ 9z'=2^{a+b}N-2^a-3$. Zweiter Zähler durch 9, nicht 27 teilbar |
| 23 | Vollständige Kandidatenoberlisten pro Position und gemeinsame Zeitindizes | BEWIESEN | [Hall](../../COLLATZ_RUNDE48_HALL_VERFAHREN.md). Weniger Nachbarn als Positionen schließt aus. Bei Gleichheit Werte reservieren |
| 24 | $d_i(x)=1+(3-2^{a_{i-1}})x$, $r(x)=1+1/(3x)$ | BEWIESEN | [Produktdualität](../../COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md). $\sum d_i=0,\ \prod r=2^s/3^k$. Eine zertifizierte kleinere obere Produktschranke schließt aus |
| 25 | Quell- und Zielliste müssen als Multimengen übereinstimmen | BEWIESEN | [Transport](../../COLLATZ_RUNDE51_ABSCHLUSS.md). Positiver sortierter Abstand schließt aus. Eine Mindestgröße im positiven Fall beweist keine Positivität |
| 26 | Vollständig kontrahierende Zerlegung, verschiedene Blockfixpunkte mit Spannweite $R$, Lauf von $h$ gleichen Blöcken der Summe $A_0$, Fixpunktnenner $b$ | BEWIESEN | [S01](../../COLLATZ_S01_FEHLENDES_LEMMA.md). Bei primitivem ganzzahligem Umlauf $bR\ge2\cdot2^{hA_0}$ |
| 27 | Vollständige Zerlegung in strikt kontrahierende Blöcke von Länge höchstens 10 | BEWIESEN | [S03](../../COLLATZ_S03_BLOCKKLASSIFIKATION.md). Für Zusatzzyklen hier bereits durch Nr. 9 ausgeschlossen, ohne Übernahme der externen Graphzählung |
| 28 | Wort $(1,1,3)^m(2)$ mit $m\ge1$ | BEWIESEN | [S02](../../COLLATZ_S02_ABSCHLUSS.md). Auch durch Nr. 9, da beide Blocktypen kontrahieren |
| 29 | Zulässige Schnitthülle $[l,h]$, gemeinsame Vorwärts- und Rückwärtsklasse $R\bmod V$ | BEWIESEN | [CRT](../../COLLATZ_S03_FEHLENDES_LEMMA.md). $\lceil(l-R)/V\rceil>\lfloor(h-R)/V\rfloor$ schließt für Nenner 1 aus |
| 30 | $n$ verschiedene Paarsummen der Rotationszähler in einer Klasse modulo $U$, $\gcd(U,D)=1$ | BEWIESEN | [S03](../../COLLATZ_S03_PAARSUMMENKAPAZITAET.md). Spannweite mindestens $(n-1)UD$. Gleiche Summen vorher zusammenfassen |
| 31 | $3^k+D=2^s$, $\operatorname{rad}(n)$ Produkt verschiedener Primteiler | BEWIESEN | $q=s\ln2/\ln(6\operatorname{rad}(D))$. Identität, keine Streichregel |
| 32 | $q>10001/10000$ für alle Zusatzzyklen | OFFEN | Nur Diagnose. Eine unterschrittene Qualität darf keinen Zyklus streichen |
| 33 | Globale Überdeckung aller verbleibenden Zweige durch lokale Konflikte | VERMUTET | Forschungsziel ohne Ausschlusswirkung. Die [lokale Gegenfamilie](../../COLLATZ_RUNDE48_LOKALE_GRENZE.md) begrenzt feste Radien |

## Warum einzelne Abkürzungen scheitern

**BEWIESEN, Gegenbeispiele im jeweiligen gelockerten Raum.**

* Positivität aller rationalen Umlaufwerte über eins reicht nicht. Beim Wort (1,1,1,4) sind $D=47$ und die Zähler $65,121,205,331$. Keiner ist durch 47 teilbar. $81+47=128$ hat Radikal 282 und Qualität unter eins.
* Hohe Qualität reicht ebenfalls nicht. Beim [S03-Wort](../../s03/candidate.json) mit $(306,485)$ ist $\gcd(C,D)=1$, alle Zähler übersteigen $1375D$, aber $6D<2^{478}$ garantiert bereits $q>1{,}0001$. Die [S03-Gegenprüfung](../../COLLATZ_S03_GEGENMODELLE.md) dokumentiert außerdem das Scheitern der erweiterten Paar- und Dreierüberdeckung. Die große Suchzählung wurde hier nicht neu ausgeführt.
* Bei $1+3^mA=2^jB$ gilt $q=\ln(2^jB)/\ln\operatorname{rad}(6AB)$. Der echte Abschnitt $91\to137\to103$ liefert $1+9\cdot23=16\cdot13$, Radikal $1794>208$. Allgemeine Abschnitte haben einen eigenen Offset. Beim Abschnitt $7\to11\to17$ ist $4\cdot17=9\cdot7+5$.
* Eine feste Qualitätslücke bleibt beim Potenzieren nicht erhalten. $27+5=32$ hat Radikal 30 und überschreitet die Schwelle. $729+295=1024$ hat Radikal 1770. Die Kante $3125\to293$ liefert sogar $1+9375=9376$ mit Radikal 8790 und Qualität über der Schwelle. Einzelne hohe Qualitäten widersprechen abc also nicht.
* Freie Injektivität garantiert keinen Weg. Die Listen $\{7\},\{13\}$ erfüllen Hall, aber $U(7)=11$. Beim Wort (1,1,1,4) ist ferner die Summe der beiden niedrigen Zähler kleiner als die der beiden hohen, ohne dass daraus ein ganzzahliger Zyklus folgt. Zur Zählung verschiedener Summen genügen bereits $1+7=3+5$ als Gegenbeispiel zur Gleichsetzung von Paar- und Summenzahl.
* Ein Ziel im Offsetintervall muss nicht erreichbar sein. Bei zwei Tiefen mit Summe 4 sind die Offsets $3+2^a$ für $a=1,2,3$ genau $5,7,11$. Der ungerade Innenwert 9 fehlt.
* Für die Erweiterung von „virtuell“ auf „echt“ genügt als lokale Gegenprobe $N=7,\ x=29,\ y=29/4$. Hier ist $y\le21N/20$, aber $x>2N$. Für eine unzulässige Summierung zweier identischer Lasten genügt ein einziger Preis $1/3$, der zwei Untergrenzen $1/3$ erfüllt und deren Summe unterschreitet.
* Die erste Exponentenprojektion und passende Zählgrößen genügen nicht. Der in Abschnitt 5 untersuchte R49-Wert fällt unter sich selbst. Auch primitive Wörter erzwingen keinen teilerfremden Exponentenbruch, etwa (1,3) mit $(k,s)=(2,4)$.

Diese Beispiele widerlegen die jeweiligen verallgemeinerten Hilfsaussagen. Ein Gegenbeispiel zur Qualitätsannahme **auf echten Zusatzzyklen** würde selbst einen solchen Zyklus erfordern. Es liegt keines vor.
