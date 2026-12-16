# Externe Lean-Forschung zu Collatz-Zyklen

17. Dezember 2026 · Quellenprüfung vor Runde 31 · [Strategische Auswertung](FORSCHUNGSBERATUNG_RUNDE_31.md)

**Am unmittelbarsten nutzbar sind zwei Werkzeuge.** Die Präfixordnung nach Halbeisen und Hungerbühler legt Vorzeichen von Abständen fest. Alicks Rotationsabschätzung begrenzt das Zyklusminimum aus zwei Periodenzahlen. Beide lassen sich einsetzen, bevor man den exakten Rückkehrzähler auswertet. Von den untersuchten großen Aussagen über lokale Minima übernehmen wir keine als voraussetzungsfreie Lean-Untergrenze.

## Prüfmaßstab

A bezeichnet einen publizierten mathematischen Satz mit formaler Umsetzung, B eine formale Arbeit ohne nachgewiesene Begutachtung, C eine Publikation ohne hier gesicherte vollständige Formalisierung und D eine unbestätigte Behauptung. Bei A bezieht sich die Begutachtung auf die Mathematik. Eine eigene Begutachtung der Lean-Portierungen ist unbekannt. Die Zuordnung gilt pro Aussage. Ein Quelltextbefund allein erhält hier kein unabhängiges Prüfsiegel.

**EXTERN FORMAL VERIFIZIERT und UNABHÄNGIG NACHGEPRÜFT** sind die vier unten genannten HH-Sätze und zwei analytische Sätze Alicks. In einem separaten temporären Verzeichnis wurden die ausgewählten Module aus den verlinkten Git-Ständen unverändert mit Lean 4.36.0 und Projekt-Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 neu übersetzt. Für jeden der sechs Namen ergab die transitive Axiomabfrage ausschließlich propext, Classical.choice und Quot.sound. Kein sorryAx. Dies prüft die ausgewählten Beweise in dieser Umgebung. Ein Gesamtbuild in den jeweiligen Originalversionen und eine zweite Kernelimplementierung wurden nicht geprüft.

### Reproduktion der Teilprüfung

Jeweils den unten verlinkten Stand separat auschecken. Als Modulwurzel HH1997 das Verzeichnis hh1997 wählen, für Alick die Projektwurzel. In der Mathlib-Umgebung die jeweilige Wurzel dem LEAN_PATH voranstellen, die Projekte getrennt halten. Für jeden Modulpfad in Reihenfolge lean -R ROOT -o ROOT/PFAD.olean ROOT/PFAD.lean aufrufen. Beim letzten Alick-Modul reichte die Standardrekursionstiefe lokal an Zeile 248 nicht aus. Mit -DmaxRecDepth=12000 gelang die Prüfung. Keine Änderung der Beweise.

~~~text
HH
OneObstruction/ContentDescent OneObstruction/TransportRecurrence Labo/Blueprint Labo/S2_Pont Labo/HH1997_Enonces Labo/HH1997_Preuves

Alick
Collatz/RotationBound Collatz/Defs Collatz/Checker Collatz/Records Collatz/ParityVector Collatz/InverseTree Collatz/Cycles Collatz/Reductions Collatz/SharpCycleBound
~~~

Danach je einen separaten Lean-Eingabetext prüfen.

~~~lean
import Labo.HH1997_Preuves
#print axioms LaboHH.lemma4_thm
#print axioms LaboHH.lemma5_thm
#print axioms LaboHH.lemma9_15_gen_thm
#print axioms LaboHH.lemma2_cycle_thm
~~~

~~~lean
import Collatz.SharpCycleBound
#print axioms Collatz.orbit_sum_le
#print axioms Collatz.sharp_cycle_bound_665
#check Collatz.sharp_cycle_bound_665
~~~

## Welche Periode wird gezählt?

Sei $T(x)=x/2$ für gerade und $(3x+1)/2$ für ungerade Zahlen. Ein beschleunigter Schritt der Tiefe $a_i$ hat im T-Wort die Gestalt $1\,0^{a_i-1}$. Die erste Division ist im ungeraden T-Schritt enthalten. In einer primitiven Zusatzperiode gilt daher

| Größe | Umrechnung |
|---|---|
| Ungerade Zustände | $k$ |
| T-Schritte | $A=\sum a_i$ |
| Schritte mit separatem $3x+1$ | $A+k$ |
| Lokale Minima von T | $m=\#\{i:a_i\ge2\}$ |
| Extremtreffer | $h=\#\{j:S_v(j)-S_u(j)\ge2\}$ |

Ein T-Schritt steigt genau am ungeraden Zustand. Daher sind Minima die Übergänge gerade–ungerade. Zyklisch gibt es genauso viele Übergänge ungerade–gerade, genau die Tiefen ab zwei. Jede gerade Zwischenzahl übertrifft den nächsten ungeraden Zustand, also ist das T-Minimum $N$. Das T-Maximum kann größer als $M$ sein. Beim mehrfachen Durchlauf vervielfachen sich die Zählungen der Schritte und Minima. Für $h$ braucht man zusätzlich die Extremverschiebung. Eine Schranke für $m$ lässt sich nicht durch Umbenennung auf $h$ übertragen.

## 1 · Collatz-Lab und die rationale Zyklusgeometrie

**A, publizierter Kern.** Lorenz Halbeisen und Norbert Hungerbühler, [Optimal bounds for the length of rational Collatz cycles](https://matwbn.icm.edu.pl/ksiazki/aa/aa78/aa7833.pdf), Acta Arithmetica 78 (1997). Eric Merle, [Collatz-Lab](https://collatz-lab.org/), [Forschungsverzeichnis](https://collatz-lab.org/research-ledger/), 2026. Geprüfter Stand [cd92689908fabd161d06ffdb04b43bb83a5894e0](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/Labo/HH1997_Enonces.lean). Maßgeblich sind [Teilprojekt-Toolchain](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/lean-toolchain) 4.34.0 und [Mathlib](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/lake-manifest.json) v4.34.0, 5ed2965256430c3649e86755f9576b54eca72435. Die Wurzel des Gesamtprojekts hat eine andere Toolchain.

### Präfixordnung und bestmöglicher kleinster Rotationszähler

In Worten drückt eine frühere Platzierung der Einsen bei durchgängiger Präfixdominanz den Zähler nach unten. Das möglichst gleichmäßig verteilte, nach oben gerundete Wort maximiert den kleinsten Zähler seiner Rotationen.

Für eine Bool-Liste $s$ der Länge $\ell$ mit $n$ Einsen an den nullbasierten Stellen $i_j$ schreibe
$$P_s(t)=\#\{j:i_j<t\},\quad \phi(s)=\sum_{j=0}^{n-1}3^{n-1-j}2^{i_j},\quad D=2^\ell-3^n.$$

* [LaboHH.lemma4_thm](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/Labo/HH1997_Preuves.lean#L349) gilt für verschiedene Wörter $s,t$ gleicher Länge und Einsenzahl. Aus $P_s(i)\le P_t(i)$ für alle $1\le i\le\ell$ folgt $\phi(t)<\phi(s)$.
* [LaboHH.lemma5_thm](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/Labo/HH1997_Preuves.lean#L549) gilt für natürliche $0\le n\le\ell$, $\ell>0$. Setze $w_j=\lceil(j+1)n/\ell\rceil-\lceil jn/\ell\rceil$ für $0\le j<\ell$. Mit allen zyklischen Rotationen einschließlich der Identität gilt
$$\phi(w)=\min_{r\in\mathrm{Rot}(w)}\phi(r)=
\max_{s\in S_{\ell,n}}\min_{r\in\mathrm{Rot}(s)}\phi(r).$$
Hier enthält $S_{\ell,n}$ alle solchen Wörter. Lean sichert auch Länge, Bits und Mitgliedschaft sowie die Extremwerte mit IsLeast und IsGreatest ab.

**Tragendes Argument.** Die diskrete Summation in abel ergibt
$$2\phi(s)+2^\ell=3^n+\sum_{j=0}^{\ell-1}2^j3^{n-P_s(j+1)}.$$
Damit zählt jedes Präfix in derselben Richtung, mindestens eines strikt. Die Subadditivität der Aufrundung begrenzt jedes Rotationspräfix von $w$ durch das entsprechende Anfangspräfix von $w$. Bei beliebigem $s$ schneidet man am Minimum von $P_s(j)-jn/\ell$. Durch die zyklische Fortsetzung hat die geschnittene Folge in jedem Präfix mindestens $\lceil jn/\ell\rceil$ Einsen. Das liefert die Gegenrichtung. Im [Beweis](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/Labo/HH1997_Preuves.lean) sind stilde_rot_prefix, exists_good_rotation und lemma4_weak die wesentlichen Übergänge.

**Übertragung.** Für unser expandiertes T-Wort sind $i_j=A_j$, $\ell=A$, $n=k$, $\phi=B_k$ und $D=G$. Bei $G>0$ gilt $N\le\phi(w)/G$. Die Maximin-Idee ist [im Projekt bekannt](BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md). Besonders brauchbar ist die lokale Anwendung auf zwei ungerade Schnitte. Dominiert deren zweiter den ersten strikt in der Präfixordnung, ist die zugehörige Differenz negativ. Kreuzende Präfixe erlauben diesen Schluss nicht. Der Satz braucht weder Ganzzahligkeit noch Primitivität.

### Rationale Schließung und gemeinsamer Teiler

[LaboHH.lemma2_cycle_thm](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/Labo/HH1997_Preuves.lean) realisiert für jedes nichtleere Wort den Fixpunkt $\phi/D$ in den Rationalen mit ungeradem Nenner, samt affinen Präfixiteraten unter collatzQ und Rückkehr nach $\ell$ Schritten. Die Parität kommt vom gekürzten Zähler. Weder Positivität noch minimale Periode folgen daraus. [LaboHH.lemma9_15_gen_thm](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/Labo/HH1997_Preuves.lean) liefert bei mindestens einer Eins
$$\gcd_{r\in\mathrm{Rot}(s)}\phi(r)=\gcd(\phi(s),D).$$
Bei einer Rotation wird der Zähler nach der affinen Schrittregel transportiert. Eine ungerade Stelle bringt $D$ in die Differenz der entsprechenden Vielfachen zweier Nachbarzähler ein. Das erklärt den gemeinsamen Teiler. Die Erweiterung auf beide Vorzeichen von $D$ gehört zur Formalisierung. Weitere Rotationen liefern somit keine unabhängige Serie von G03-Tests.

**Kontrollbefund.** In [Blueprint](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/hh1997/Labo/Blueprint.lean) steht LaboBP.Tstar_open mit sorry für ein offenes globales Kriterium. Es liegt im Importbaum über S2_Pont. Keine der vier obigen Axiomlisten nutzt es. Ein pauschales Urteil über das Repository aus einem einzigen Fund wäre falsch.

## 2 · Justin Alick und die logarithmische Rotation

**B.** Justin Alick laut Projektangabe, [collatz-m-cycles-101-lean](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/README.md), 2026, d18959450f9acb5c0fa8c54310bc799a636d7db4. [Lean](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/lean-toolchain) 4.35.0-rc3, [Mathlib](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/lake-manifest.json) v4.35.0-rc3, c55e6e786f49471c72fbddbec5415808896aec1e. Begutachtung unbekannt.

### Aus einer fast rationalen Drehung folgt eine obere Grenze für das Minimum

Die logarithmischen Höhen der ungeraden Zustände können nicht durchweg nahe dem Minimalwert liegen, wenn die Drehung ausreichend viele Gitterzellen erfasst. Der Beweis kontrolliert eine gewichtete Summe, ohne Unabhängigkeit aufeinanderfolgender Zustände zu unterstellen.

[Collatz.orbit_sum_le](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/RotationBound.lean#L234) gilt für $\theta,s\in\mathbb R$, $Q\in\mathbb N_{>0}$, $p'\in\mathbb Z$, $\gcd(Q,p')=1$, $|Q\theta-p'|\le1/Q$, $K\in\mathbb N$. Mit dem gebrochenen Anteil $\{\cdot\}$ gilt
$$\sum_{j<K}2^{-\{s+j\theta\}}\le\frac K{2\ln2}+\frac{3K}{2Q}+Q.$$
In einem vollen Block permutiert die rationale Drehung die Restklassen. Die Abweichung bleibt unter einer Zellbreite. Durch Wahl der Laufrichtung lässt sich der Fehler einseitig behandeln. Die linke geometrische Gittersumme kostet höchstens $Q/(2\ln2)+1/2$, der mögliche Umlauf über die Sprungstelle zusätzlich höchstens eins. Volle Blöcke und ein Rest von weniger als $Q$ Termen ergeben die Formel. Lean nutzt cellIdx, endliche Summen, Int.fract und reelle Potenzen.

[Collatz.sharp_cycle_bound_665](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/SharpCycleBound.lean#L271) setzt $x,p\in\mathbb N$, $x>0$, $T^p x=x$, $X_0>0$ reell und $X_0\le T^i x$ für alle $i<p$ voraus. Sei $K$ die Anzahl ungerader Schritte in diesem Durchlauf und $\Lambda=p\ln2-K\ln3$. Dann
$$\Lambda\le\frac{e^\Lambda}{3X_0}\left(\frac K{2\ln2}+\frac{3K}{1330}+665\right).$$
Primitivität und $p>0$ sind im Typ entbehrlich. Erst für die Division durch $\Lambda$ benötigen wir $\Lambda>0$.

**Beweisweg.** Am Zeitpunkt $i$ mit $j$ vorangegangenen ungeraden Schritten gilt
$$\log_2(T^i x/X_0)=\log_2(x/X_0)+j\log_2 3-i+E_i.$$
$E_i$ summiert die bisherigen Korrekturen $\log_2(1+1/(3y))$ an ungeraden $y$. Damit $0\le E_i\le E_p=\Lambda/\ln2$. Für $s=\log_2(x/X_0)+E_p$ ist der gebrochene Anteil von $s+j\log_2 3$ höchstens die nichtnegative logarithmische Höhe plus $E_p-E_i$. Also $X_0/y\le e^\Lambda 2^{-\{s+j\log_2 3\}}$. Summiere $\ln(1+1/(3y))\le1/(3y)$ und wende die Rotationsgrenze mit $1054/665$ an. Die [Lean-Kette](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/SharpCycleBound.lean) benutzt logb_iterate, Esum_cycle, odd_term_le, sum_odd_reindex, sharp_cycle_bound und approx_665.

**Grenze des Vorteils.** Mit $p=A,K=k,X_0=N$ ist diese Schranke gegenüber $N\le k/(3\Lambda)$ genau dann schärfer, wenn $\rho(1/(2\ln2)+3/1330+665/k)<1$, $\rho=e^\Lambda$. Bei kleinen $k$ ist der Restterm teuer. Auch gegenüber dem projektinternen Fenstersatz ist kein genereller Vorteil belegt. Der Gewinn muss sich an einer gestrichenen ganzzahligen Belegung zeigen.

### Warum die Überschrift des Projekts nicht als Voraussetzung genügt

[Collatz.no_101_cycle_2_71](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/MCycle101.lean) verlangt ausdrücklich die Konvergenz aller positiven Zahlen bis einschließlich $2^{71}$ unter T und [RhinBound](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/HercherRhin.lean). Letzteres fordert für positive $x,p$ mit $T^px=x$, $x\notin\{1,2\}$ und $K\ge1$ die strikte Untergrenze
$$\exp(-(133/10)(46057/100000+\ln K))<\Lambda.$$
Unter diesen Eingaben folgt für positive nichttriviale geschlossene Durchläufe mit $p>0$ die Schranke $102\le\mathrm{numLocalMin}(x,p)$, siehe [Definitionen](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/Statements.lean). Die [Datentabelle](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/MCycle101Data.lean) arbeitet mit data101_ok und decide +kernel. Eine verifizierte Tabelle liefert keine der beiden Eingaben. **BEDINGT**, Hauptsatz nur im Quelltext geprüft, transitive Axiome unbekannt.

## 3 · Brox und die Zahl der Abstiege

**A für den publizierten Kern, B für die explizite Variante.** T. Brox, [Collatz cycles with few descents](https://matwbn.icm.edu.pl/ksiazki/aa/aa92/aa9229.pdf), Acta Arithmetica 92 (2000), Satz 1.1 und Korollar 1.2. Merles [positive Formalisierung](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/brox2000/Brox2000/Brox_Enonces.lean) im obigen Git-Stand verwendet laut [Umgebung](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/brox2000/env.sh) das steiner1978-Projekt mit Lean und Mathlib 4.34.0 wie bei HH. Das [externe Axiomprotokoll](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/brox2000/axioms/Brox2000_Axiomes.txt) weist für Brox2000.thm11_pos_explicit_thm, Brox2000.thm11_pos_thm und Brox2000.cor12_pos_thm die drei Standardaxiome aus. Quellen und Protokoll eingesehen, kein eigener Neubau.

Für $n>0$ mit positiver kleinster T-Periode seien $\Gamma$ die ungeraden Bahnwerte und descSet diejenigen darunter mit geradem T-Nachfolger. Setze $k=|\Gamma|$, $m=|\mathrm{descSet}|$. Für $m<2\ln k$ gibt es nur endlich viele solche positiven periodischen Zahlen. Dasselbe gilt für festes $m$. Die explizite Lean-Fassung liefert $k<2^{1500}$ im ersten Fall. Das ist eine Endlichkeitsaussage. Für große $k$ folgt eine Untergrenze für die Zahl der Abstiege, keine für die Länge eines gemeinsamen Tiefenstücks.

[Combinatoire](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/brox2000/Brox2000/Combinatoire.lean) und [Analyse](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/brox2000/Brox2000/Analyse.lean) ordnen Minima und Anstiege zu einer Kette. Mit $\alpha=\log_2 3$ tritt die obere Schranke $2m\,2^{-E}$ mit $E=(\alpha-1)k/(\alpha^m-1)$ für die logarithmische Lücke auf. Bei $m<2\ln k$ wächst $E$ mindestens wie eine positive Potenz von $k$, da $2\ln\alpha<1$. Dem steht die [Zwei-Logarithmen-Schranke](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/logs23/Logs23/TwoLog.lean) Logs23.two_log_lower_thm mit $\exp(-10^{12}(\lfloor\log_2 k\rfloor+1)^5)$ für den einschlägigen Bereich $k\ge2^{334}$ gegenüber. [Brox](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/brox2000/Brox2000/Brox.lean) schließt den großen Bereich. Vor einer Übertragung sind die Konstanten und Voraussetzungen gegen das eigene matveev23 zu vergleichen. Attraktiv ist vor allem die Kettenkonstruktion.

## 4 · Lokale Minima nach Hercher

**C für die hier nicht vollständig formal nachgeprüfte Veröffentlichung.** Christian Hercher, [JIS 26 (2023), Art. 23.3.5](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html), Ausschluss bis 91 lokale Minima. Bei Satz 21 ist das [Corrigendum](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf) mitzulesen. Eine abweichende Grenze eines Repositories widerlegt den korrigierten Artikel nicht.

**B, bedingter Quelltextbefund.** [PhilNorfleet, Hercher2023_lean](https://github.com/PhilNorfleet/Hercher2023_lean/blob/2f9d1a2633cdc0c7f9238c0fc81eca054fd6afec/Collatz/MainTheorem.lean#L36), 2026, 2f9d1a2633cdc0c7f9238c0fc81eca054fd6afec, [Lean](https://github.com/PhilNorfleet/Hercher2023_lean/blob/2f9d1a2633cdc0c7f9238c0fc81eca054fd6afec/lean-toolchain) 4.32.0 und [Mathlib](https://github.com/PhilNorfleet/Hercher2023_lean/blob/2f9d1a2633cdc0c7f9238c0fc81eca054fd6afec/lake-manifest.json) 81a5d257c8e410db227a6665ed08f64fea08e997. Weitere Autorschaft und Begutachtung der Portierung unbekannt. no_m_cycle_le_82 verlangt gleichzeitig

* jede positive Zahl, die 1 nie erreicht, übersteigt $704\cdot2^{60}$,
* $n_1$ positiv ungerade, erreicht 1 nie, kleinste nextMin-Periode $0<m\le82$,
* die Zahl $K$ der verschiedenen ungeraden Werte von cycleOrbit mit Länge blockStart $n_1\,m$ erfüllt $0<K<1.4784\,m(\log_2 3)^m$.

Dann folgt False. Die letzte obere Schranke ist eine Hypothese. In [Hercher.lean](https://github.com/PhilNorfleet/Hercher2023_lean/blob/2f9d1a2633cdc0c7f9238c0fc81eca054fd6afec/Collatz/Hercher.lean) heißt der Kurzschritt C, T bezeichnet dort eine Kehrwertsumme. nextMin läuft bis zum ersten geraden Wert und entfernt dann Zweierfaktoren. [CFBestApprox](https://github.com/PhilNorfleet/Hercher2023_lean/blob/2f9d1a2633cdc0c7f9238c0fc81eca054fd6afec/Collatz/CFBestApprox.lean) und [LegendreContradiction](https://github.com/PhilNorfleet/Hercher2023_lean/blob/2f9d1a2633cdc0c7f9238c0fc81eca054fd6afec/Collatz/LegendreContradiction.lean) sind für die spätere Zertifizierung enger rationaler Intervalle relevant. Kein eigener Build, transitive Axiome unbekannt.

## 5 · Google Research und die Grenze von 100

[Google Research, collatz_mcycles](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/README.md), 2026, 70cd6b999d08b56034854e5db1a6fbc1b4853c05, [Lean](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/lean-toolchain) 4.35.0 und [Mathlib](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/lake-manifest.json) 56a005855ea17e0b0958f73ec801ae140b0a1679. Das [Manuskript über Padé-Schranken und 2-adische Zertifikate](https://hexagonmath.org/pdf/2612.00599v1#page=1) nennt Hamed Sadeghi, Evelyn Walker und Rama Kumar Pasumarthi. Im README steht Evelyn Ma. Die Namensabweichung bleibt ungeklärt, Peer Review unbekannt.

**B für die bedingte Entwicklung, nur Quelltextprüfung.** [SpecDefs](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/CollatzMCycles/SpecDefs.lean) verlangt für IsMCycle $m,n$ einen positiven Start, positive Rückkehrzeit unter collatzShortcut, paarweise verschiedene Werte vor Rückkehr und genau $m$ strikte lokale Minima. [CollatzMCycles.not_isMCycle_of_le_91_of_barina](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/CollatzMCycles/Le91.lean#L125) leitet für $m\le91,n>2$ die Negation daraus ab, dass jede positive Zahl bis $2^{71}$ unter dem ungekürzten Schritt 1 erreicht. Diese Eingabe steht im Typ.

[Main](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/CollatzMCycles/Main.lean#L62) setzt dafür collatz_conjecture_of_le_two_pow_71 aus [Spec](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/CollatzMCycles/Spec.lean#L23) ein. Dort steht **sorry**. Auch [not_isMCycle_of_le_100](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/CollatzMCycles/Main.lean#L1021) nutzt im unteren Fallzweig die Kette über kleinere Grenzen. Der Typ des Endsatzes allein macht diese Abhängigkeit unsichtbar. Dazu kommen beispielsweise native_decide-Zertifikate in [Cascade/Run92](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/CollatzMCycles/Cascade/Run92.lean), die eine andere Vertrauensbasis als reine Kernelreduktion besitzen. Keine unabhängige Kompilierung, vollständige Axiomliste unbekannt. **D** wäre die weitergehende Aussage, hier liege ein unabhängig abgesicherter voraussetzungsfreier Lean-Beweis bis 100 vor. Die Quellen selbst weisen auf den externen Bařina-Eingang hin.

**Für die Wiederverwendung** ist [CollatzMCycles.Diophantine.terminal](https://github.com/google-research/google-research/blob/70cd6b999d08b56034854e5db1a6fbc1b4853c05/collatz_mcycles/lean4/CollatzMCycles/Diophantine/Terminal.lean#L63) präziser. Für natürliche $K,L$ mit $K\ge2438425051595107335801557824$ schließt es
$$0<(K+L)\ln2-K\ln3<100\,2^{1-K/2^{68}}$$
aus. Mit $K=k,L=A-k$ passt der Ausdruck exakt. Eine entsprechend kleine obere Schranke für beliebig viele Minima fehlt. Dieser Zieltyp eignet sich zum Vergleich mit der Brox-Kette, falls man eine solche Schranke für eine Teilklasse herleitet. Die Axiome dieses Teils wären separat zu prüfen.

## Konsequenzen für das Projekt

| Projektresultat | Übertragbare Information | Offene Grenze |
|---|---|---|
| cycleThree | Minima und Extremtreffer getrennt zählen | Kein Schluss von 102 auf 102 Treffer |
| cycleBlocks | Abstiege markieren Enden von Folgen ungerader T-Schritte | Gleiche Budgets und Kontraktion folgen daraus nicht |
| cycleRun, segmentWidth | HH-Präfixordnung orientiert einen Lauf, Rotationsgrenzen begrenzen seine mögliche Amplitude | Keine erzwungene Wiederholung |
| coupled, widthTen | Richtungsabhängige ganzzahlige Intervalle in gemeinsame Zeilen einsetzen | Kein neuer Trennungsbeleg allein durch eine reelle Verbesserung |
| G03 | HH-Rotations-ggT erklärt die gemeinsame Kürzung | Keine zusätzlichen unabhängigen Teilbarkeiten |

Die [Beratung](FORSCHUNGSBERATUNG_RUNDE_31.md) formuliert den Anschluss als Lemma B. Der nächste formale Prüfpunkt wäre die Umrechnung von T-Zeit und oddCount aus dem vorhandenen Zyklusmodell. Erst danach lohnt sich ein Vergleich der ganzzahligen Schranken. Diese Bestandsaufnahme ist eine gezielte Auswahl, kein Vollständigkeitsanspruch für sämtliche öffentlichen Lean-Projekte.
