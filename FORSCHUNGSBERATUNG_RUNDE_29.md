# Forschungsberatung vor Runde 29

**Empfehlung zur gemeinsamen Entscheidung · 16. Dezember 2026**

Ich würde E08 zuerst bearbeiten und die Zielsetzung erweitern. Der erste Satz sollte die Zahl der **neutralen** Positionen mit $d_j=1$ über die Länge gleicher Tiefenwörter kontrollieren. Danach würde ich $|J|=2$ für beliebige Größen der beiden Vorsprünge angreifen. Die Variante mit zweimal genau 2 ist ein guter Kontrollfall. Sie als einzige Zielklasse zu wählen, würde einen wesentlichen Teil der verfügbaren Information verschenken.

Dies ist eine Entscheidungsvorlage. Die Rechnungen sind kurze Machbarkeitsprüfungen für den späteren Forschungsauftrag. Es wurde kein neuer Lean-Satz kompiliert, kein Kettenbruchzertifikat erstellt und kein Ausschluss des Zweitrefferfalls als abgeschlossen verbucht.

## 1. Prioritäten und Ausgangslage

Geprüfter Stand ist [dd35b43](https://github.com/Clickybunty/Collatz/commit/dd35b436d2857b23454191f09c148d8f300df495). Maßgeblich sind [Abschluss 28](COLLATZ_RUNDE28_ABSCHLUSS.md), [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_28.md) und die [formalen Prüfgrenzen](COLLATZ_RUNDE28_LEAN_PRUEFUNG.md).

| Rang | Richtung | Erstes Ziel und Risiko |
|---|---|---|
| 1 | E08 | Eine notwendige Beziehung zwischen Trefferzahl, Verluststellen, Länge und Spannweite. Der globale Rest allein vernachlässigt die Positionen mit Beitrag null. |
| 2 | Höhen und diskrete Abstände | Die Spanne nach oben begrenzen und die Länge gleicher Tiefenstücke kontrollieren. Die frühere relative Lücke ist als Zahlenwert sehr klein. |
| 3 | Blockzerlegungen | Gleiche Teilwörter aus E08 ableiten, dann gezielt die Schnittbedingungen prüfen. Zwei gleiche Teilwörter garantieren keine ganze Blockzerlegung. |
| 4 | Nenner und Primfaktoren | Aus einem konkreten Abstand ein Nichtteilbarkeitszeugnis gewinnen. Rotationen allein ändern den gekürzten Nenner nicht. |

Die vorgeschlagene fünfte Methode verbindet die ersten drei Plätze. Sie benutzt die **Verschiebung vom Minimum zum Maximum auf derselben Periode**. Beide gelesenen Folgen sind Permutationen derselben Werte. Dieser Umstand liefert zusätzlich zur gewichteten Extremgleichung eine Produktbedingung. Die Methode braucht keine im Voraus gewählte Blockzerlegung.

## 2. Der erste Lemma-Kandidat

Es sei $x_i$ eine positive ungerade ganzzahlige U-Bahn in kleinster Periode $k>1$ mit Minimum $N=x_u>1$ und Maximum $M=x_v$. Alle Indizes werden periodisch gelesen. Mit den tatsächlichen Tiefen $a_i=v_2(3x_i+1)$ seien
$$
S_i(j)=\sum_{t=0}^{j-1}a_{i+t},\quad d_j=S_v(j)-S_u(j),\quad
h=\#\{0\le j<k:d_j\ge2\},\quad z=\#\{0\le j<k:d_j\le0\}.
$$
Setze $r=M/N$, $A=S_u(k)$, $\rho=2^A/3^k$ und $c=3^{k-1}$. Die aus [Runde 28](COLLATZ_RUNDE28_P2_E08.md) übernommenen Grundlagen sind $N\ge7$, $M\ge2N+3$, $k\ge5$ und $h\ge2$. Insbesondere ist $u\not\equiv v\bmod k$. Beide Randwerte $d_0=d_k=0$ sind bekannt. Nur der erste wird gezählt.

**Ziel L für Runde 29.** Für jede solche Periode soll gelten
$$
\boxed{\quad k\le(h+z)\left(2+\left\lfloor\log_3((M-N)/2)\right\rfloor\right),\qquad
h+z\le h(1+\rho r^2).\quad}
$$
Damit wären insbesondere Muster ausgeschlossen, bei denen die nichtneutralen Indizes zu selten sind, um die beobachtete Periodenlänge bei gegebener Höhe zu tragen. Der erste Teil hat eine rein ganzzahlige Form. Für jedes natürliche $b\ge1$ mit $2\cdot3^b>M-N$ ist $k\le(h+z)(b+1)$ das bevorzugte Lean-Ziel.

### Skizze des ersten Teils

Eine Folge von t aufeinanderfolgenden Einsen in den **Differenzen** d liefert $t-1$ gleiche tatsächliche Tiefen an den beiden verschobenen Positionen, weil $d_{j+1}-d_j=a_{v+j}-a_{u+j}$. Die einzelnen Tiefen brauchen selbst nicht 1 zu sein. Bei gemeinsamem Wort der Länge L und Summe S gilt nach Subtraktion der affinen Wege
$$
2^S(y'-x')=3^L(y-x).
$$
Die Endwerte sind verschieden und ungerade. Ihr Abstand ist mindestens $2\cdot3^L$. Damit ist $t\le1+\lfloor\log_3((M-N)/2)\rfloor$. Das gilt auch bei $t=1$. Es gibt höchstens $h+z$ solche Läufe, da $d_0=0$ die Naht schneidet. Dazu kommen die $h+z$ nichtneutralen Positionen selbst. Der zusätzliche Summand 2 in L ist beabsichtigt.

Das Abstandsprinzip ist bereits im Projekt vorhanden, siehe [Runde 19](COLLATZ_KONSTANTENSTRUKTUR_RUNDE_19.md) und [repeatGap](formal/lean/CollatzFormal/GrowthMasks.lean). Für repeatGap ist die Schedule-Schnittstelle zu prüfen. Am einfachsten dürfte die direkte Subtraktion von openPath sein. Neu zu prüfen ist die Anwendung auf die neutralen Läufe und ihre Zählung.

### Skizze des zweiten Teils

Schreibe $T_i(j)=3^{k-1-j}2^{S_i(j)}$, $G=2^A-3^k$ und $J=\{j<k:d_j\ge2\}$. In der exakten gewichteten Gleichung
$$
G(M-2N)+\sum_{d_j\le0}(2-2^{d_j})T_u(j)
=\sum_{j\in J}(1-2^{1-d_j})T_v(j)
$$
kostet jede der z Stellen mindestens $c/r$, denn $2^{S_u(j)}M\ge3^jN$. Jeder Treffer bringt höchstens $c\rho r$, denn $T_v(j)(3N+1)\le2^A M$ nach dem Suffixvergleich aus Runde 28. Das liefert $z\le h\rho r^2$. Bei zweimal genau 2 verbessert sich die rechte Seite auf $\rho r^2$. Der Index 0 allein kostet sogar c. Für eine erste Formalisierung genügt die grobe Version.

Die beiden Abschätzungen lösen unterschiedliche Probleme. E08 bezahlt die Zahl der Verluste. Gleiche Wörter begrenzen die Länge der Zwischenräume. In der bloßen Vorzeichenbilanz wären beliebig viele neutrale Summanden unsichtbar.

## 3. Wie weit trägt das bei genau zwei Treffern?

### Der zusätzliche Produktvergleich

Setze $P_i(j)=\prod_{t<j}(1+1/(3x_{i+t}))$. Dann $1\le P_i(j)\le\rho$ und
$$
\frac{x_{v+j}}{x_{u+j}}=r\,2^{-d_j}\frac{P_v(j)}{P_u(j)}.
$$
Für $j\notin J$ ist dieses Verhältnis mindestens $r/(2\rho)$, sonst mindestens $1/r$. Sein Produkt über alle j ist 1. Deshalb lautet die zweite vorgeschlagene Prüfgleichung
$$
\boxed{r^{k-2h}\le(2\rho)^{k-h}.}
$$
Das Produkt teleskopiert zwar, die Abschätzung nach Trefferklassen bleibt erhalten. Bei $k\le2h$ folgt daraus keine wirksame obere Grenze für r.

### Kleine symbolische Gegenprüfung

Für $h=2$, $k\ge8$ ist als nächstes Ziel $r<4$ und $\rho<3$ realistisch. Aus der E08-Bilanz nach Weglassen der negativen Terme und der scharfen Einzelgrenze folgt
$$
(1-2/r)(1-1/\rho)\le h/(3N+1).
$$
Wäre $r\ge4$, ergäbe sich bei $N\ge7$ bereits $\rho\le11/9$. Der Produktvergleich liefert dann $r\le(22/9)^{3/2}<4$. Unabhängig davon gilt mit $\delta=M-2N\ge3$
$$
1-1/\rho\le\frac{2M}{(3N+1)\delta}
\le\frac{2(2N+3)}{3(3N+1)}\le\frac{17}{33}.
$$
Damit wäre sogar $\rho\le33/16$. Die groben Grenzen $r<4,\rho<3$ und L würden bereits
$$
k<100\left(2+\log_3(2N)\right)
$$
liefern. Die Konstanten sind absichtlich großzügig. Die Skizze benötigt keine Obergrenze für die beiden $d_j$. Die kleinen Längen $5,6,7$ dürfen bei einem eigenständigen Beweis nicht vergessen werden.

**Warum der Spezialfall dennoch nützlich ist.** Bei zwei Treffern mit $d_j=2$ gilt direkt $M<4N$ durch Summieren von $T_v(j)\le4T_u(j)$ mit striktem Nullindex. Zusammen mit den beiden verschiedenen Höhen und dem Zeitgewicht aus [P2](COLLATZ_RUNDE28_P2_E08.md) ergibt das eine unabhängige Kontrolle. Für $j_1<j_2$ können Beiträge zusätzlich durch $T_v(j)/(3^kM)\le\rho f(M)^{-(k-1-j)}/(3N+1)$ mit $f(x)=1+1/(3x)$ begrenzt werden. Ein direktes Argument über zwei große Beiträge allein müsste erklären, warum die übrigen Positionen den erforderlichen Verlust erzeugen.

### Vorgeschlagener Abschlussweg, noch kein Zertifikat

1. Die Abschätzung $k=O(\log N)$ mit der [vorhandenen Matveev-Schranke](formal/lean/CollatzFormal/Logarithms.lean) kombinieren. Direkt aus matveev23 und $A/k<2$ folgt für $L=\exp[-\kappa(1+\ln(2k))]$ die Schranke $L<\rho-1$. Wegen $\ln\rho\le k/(3N)$ und $\ln(1+L)\ge L/(1+L)$ folgt $N<k(1+L)/(3L)$. Das vermeidet einen ungerechtfertigten Aufruf von [lengthBound](formal/lean/CollatzFormal/Near.lean), dessen Typ eine zusätzliche Voraussetzung an den Überschuss enthält.
2. Daraus eine sichere endliche Obergrenze K für k zertifizieren. Ein erster großzügiger Zielwert ist $10^{13}$ mit der [Konstante aus Runde 19](COLLATZ_KONSTANTENSTRUKTUR_RUNDE_19.md). Dafür den numerischen Vergleich und die Monotonie jenseits der Schwelle separat beweisen.
3. Für $k\le K$ genügt ein einziger gekürzter oberer Bruch $p/Q$ mit $K<Q\le10^{25}$ und $0<p/Q-\log_2 3<1/Q^2$. Denn $A/k>\log_2 3$ kann dann nicht unter $p/Q$ liegen, da der Abstand zweier verschiedener Brüche mindestens $1/(kQ)$ beträgt. Gleichheit ist wegen $k<Q$ unmöglich. Somit $A/k-\log_2 3>1/(kQ)$ und $N<kQ/(3\ln2)$. Das drückt die logarithmische Längenschranke bei den genannten Zielwerten unter 10 000. Die konkrete rationale Approximation und die zugehörigen Logarithmusintervalle sind erst in Runde 29 zu bestimmen und zu prüfen.
4. Eine externe Längenuntergrenze und einen rein projektinternen Lean-Abschluss getrennt ausweisen. [Halbeisen und Hungerbühler, Einleitung (E)](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf#page=1) nennen bereits 17 087 915 Schritte für die Variante mit integrierter erster Halbierung. Deren Periodenlänge ist hier A, also $A<2k$. Diese Literaturgrenze würde für den letzten Vergleich ausreichen. Für einen vollständig internen Lean-Satz braucht es ein eigenes überprüftes Argument für den Restbereich. Ein Literaturverweis ist kein Lean-Beweis.

Damit ist der Engpass klarer als bei einer bloßen Suche nach schärferen Einzelgewichten. Die endlichen Grenzvergleiche und der letzte Ausschluss sind noch nicht durchgeführt. Der Auftrag bleibt Beratung.

## 4. Das stärkere Ziel jenseits der zwei Treffer

**Kandidat für eine wachsende Untergrenze.** Unter denselben Voraussetzungen wie L und mit einer festen Projektkonstanten $\gamma>0$ aus $M>(2+\gamma)N$ lautet mein zweites Ziel
$$
\boxed{h\ge\frac{3\gamma}{13(2+\gamma)}\min(N,k).}
$$
Hierfür kommt [T03](formal/lean/CollatzFormal/RelativeGap.lean) oder [strongerGap](formal/lean/CollatzFormal/Stronger.lean) infrage. Die Konstante ist sehr klein. Das ist ein strukturelles Ziel für beliebige wachsende Familien, kein praktischer Ersatz für cycleTwo bei kleinen Parametern.

**Plausibilitätsrechnung.** Bei $h\ge\min(N,k)/4$ ist die Behauptung unmittelbar. Andernfalls gilt $k>4h$. Wäre $r\ge4$, dann gäbe die E08-Einzelgrenze $1-1/\rho<1/6$, also $\rho<6/5$. Der Produktvergleich erzwingt $r<(12/5)^{3/2}<4$. Bei $r<4$ folgt $\rho\ge(1+1/(3M))^k\ge1+k/(3M)$. Einsetzen liefert
$$
h\ge (3N+1)\frac{\gamma}{2+\gamma}\frac{k}{12N+k}
\ge \frac{3\gamma}{13(2+\gamma)}\min(N,k).
$$
In einer hypothetischen Familie mit $k\to\infty$ muss auch $N\to\infty$ gelten, denn jedes Minimum bestimmt eine einzige Bahn und es gibt nur endlich viele beschränkte Minima. Der Kandidat würde so jede feste Trefferzahl asymptotisch ausschließen. Eine Familie mit wachsendem h bliebe möglich. Ein Beweis, dass h gleichzeitig unter dieser Schwelle liegen muss, fehlt vollständig.

## 5. Rückkopplungen und Alternativen

### Blockzerlegungen

[cycleBlocks](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md) verlangt gleiche Halbierungssummen und lokale Kontraktion. Ein E08-Lauf liefert zwei gleiche Wörter mit gleicher Summe, aber weder vollständige Überdeckung noch zwangsläufig disjunkte Stücke. Die Mindestdistanz der verschobenen Startpositionen auf dem Indexkreis begrenzt die Länge, bis zu der beide Stücke disjunkt gewählt werden können. Für eine ganze Zerlegung mit derselben Summe H ist zusätzlich $H\mid A$ nötig. Bei primem A und $1<k<A$ ist das für mehr als einen Block unmöglich. Deshalb den Abstand der beiden Stücke zuerst direkt verwenden.

Für eine spätere Erweiterung würde ich einen endlichen Schnittgraphen einsetzen. Die Knoten sind tatsächliche ungerade Positionen auf einem entrollten Umlauf. Eine Kante von i nach j trägt das Wort und die Daten $H=S_i(j-i)$, $P=2^H$, $Q=3^{j-i}$ und B. Die erste Suche ist eine Überdeckung mit $Q<P$ und einem wiederholten Wort, dessen beide Vorkommen fest vorgegeben werden. Für variable Summen liefert [P1](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md) schon das Ausschlusskriterium $\sum_{\mathcal D} B(w)/P_w\le2P_{\min}$ für die verschiedenen Typen einer solchen Überdeckung. Die Kosten müssen je Typ gezählt werden. Eine Summe über alle Vorkommen wäre eine gröbere hinreichende Prüfung. Bei Expansion den [gerichteten Test aus P4](COLLATZ_RUNDE28_P4_HOEHENVERTEILUNG.md) einsetzen. Ein unkontrolliertes Maximum kann die obere Schranke unbrauchbar machen.

**Konkrete Kopplung.** Ein gemeinsames Stück der Länge L mit $3^L>2^S$ erzeugt auf beiden Bahnen Wachstum. Es kann trotzdem den Abstandstest erfüllen, während es für cycleBlocks unzulässig ist. Deshalb keine Zeit auf den Versuch verwenden, eine universelle kontrahierende Zerlegung aus der bloßen Wiederholung abzuleiten.

### Nenner und Primfaktoren

Der gemeinsame Nenner sei $q=G/\gcd(G,B_k)$, die Zähler seien Z. Bei einem gemeinsamen Tiefenstück der Länge L und Summe S gilt für die Startzähler $2^{S+1}\mid Z_2-Z_1$. Für einen Verbindungsabschnitt mit Länge t und Summe H zwischen den beiden Startstellen liefert [segmentDiv](COLLATZ_RUNDE28_P3_TEILBARKEIT.md) den weiteren Faktor $F=\gcd(q,|2^H-3^t|)$. Am Ende des gemeinsamen Stücks folgt durch Subtraktion ein Abstand von mindestens $2F3^L$ in den Zählern. Also
$$
\frac qF\ge\frac{2\cdot3^L}{M-N}
$$
für die rationalen Extremwerte. Bei rechter Seite über 1 muss eine Primzahlbewertung von q diejenige des Verbindungsfaktors überschreiten. Dies ist ein gezieltes Nichtteilbarkeitszeugnis ohne Zerlegung des Restwortes. Für $q=1$ erhält man genau das Abstandshindernis von L. Ohne lange gemeinsame Stücke bringt der zusätzliche Faktor im ganzzahligen Fall nichts. Der Ansatz sollte nur bei einem konkret erzwungenen Abstand nach vorne rücken.

### Höhen, Ränge und Zeitlage

Die beiden Maximumsterme lassen sich mit der vollen Ranggrenze aus [P4](COLLATZ_RUNDE28_P4_HOEHENVERTEILUNG.md) und der zeitlichen Dämpfung aus [P2](COLLATZ_RUNDE28_P2_E08.md) koppeln. Für die zwei ausgewählten Höhen gilt sortiert mindestens $L_0,L_1$ aus dem vollen Periodenfenster. Der frühere Index wird stärker gedämpft. Für eine sichere obere Summe muss der größere mögliche Beitrag dem späteren Index zugeordnet werden, sofern die tatsächliche Zuordnung unbekannt ist. Aus $G\mid B_k$ würden für die sortierten Rotationszähler $B_{(s)}^\circ\ge G L_s$ folgen. Der neue Vergleich $M<4N$ im Zweitrefferfall liefert dabei eine obere Grenze für den Aufwand expandierender Blöcke und für die Länge gleicher Tiefenstücke.

## 6. Was ich zurückstellen würde

- **Bloße Fortsetzung der Fallleiter.** Jedes weitere h einzeln auszuschließen lässt die unendliche Folge offen. Die Schätzung mit $\min(N,k)$ ist der geeignete Paralleltest.
- **Eine reine Suche nach einem fehlenden Primfaktor von G.** Rotationen multiplizieren B modulo G mit Einheiten. Ohne zusätzlichen Mechanismus ist die Forderung nach einer fehlenden Bewertung genau [G03](formal/lean/CollatzFormal/IntegerClosure.lean).
- **Weitere reine Dezimal- oder Prozentargumente.** Der rationale Umlauf $19/5,31/5,49/5$ hat $d=(0,2,2)$ und schließt exakt. Er widerlegt den Schluss aus dem Trefferprofil allein. Er erfüllt weder die Ganzzahligkeit noch alle Extremannahmen eines zusätzlichen ganzzahligen Zyklus.
- **Nur die Konstante der reellen Fenstergrenze verbessern.** Die rationale Grenzfamilie aus [Runde 27](COLLATZ_FENSTER_RUNDE_27.md) zeigt die Grenze dieser Strategie. Wertvoll sind Schwellen, die einen konkreten ganzzahligen Abstand erzwingen.

## 7. Vorschlag für die gemeinsame Freigabe

1. **Zuerst L.** Als erste Lean-Aufgabe die ganzzahlige Längenform mit b, danach die gewichtete Abschätzung für z. Aufwand mittel. Hauptfehlerquellen sind die Differenz zwischen t Positionen und t−1 Übergängen, die Naht und die Verschiedenheit beider Endwerte.
2. **Dann der Produktvergleich.** Mit den vorhandenen Produktidentitäten und der Permutation der Zykluswerte die Schranke für r prüfen. Ein Folgelemma soll $h=2,k\ge8\Rightarrow M<4N$ liefern. Die beiden Vorsprünge bleiben frei.
3. **Zwei getrennte Abschlussziele.** Erstens den Zweitrefferfall über die endliche Längenschranke entscheiden. Zweitens die wachsende Untergrenze für h mit T03 formalisieren. Die expliziten logarithmischen und diophantischen Zertifikate sind der aufwendigste Teil. Für den zweiten Weg ist kein neues externes Rechenergebnis nötig.
4. **Rückkopplung nur bei konkretem Gewinn.** Erzwingt ein neutraler Lauf einen großen Abstand oder liefert er disjunkte kontrahierende Stücke, sofort den Nenner- bzw. Blocktest prüfen. Eine verbesserte Höhe fließt zuerst in L und den Test mit zwei Treffern. Wenn keine neue Ungleichung entsteht, endet die jeweilige Schleife.

**Entscheidende Lücke.** Auch ein erfolgreicher Ausschluss von $h=2$ und der Nachweis $h\to\infty$ wären keine universelle Rückkehrsperre. Es fehlt ein Gegenmechanismus für Wörter mit vielen großen Vorsprüngen und kurzen neutralen Läufen. Eine vollständige Collatz-Lösung müsste außerdem unbeschränkte Bahnen behandeln.

Die endgültige Priorisierung bleibt der gemeinsamen Beratung vorbehalten. Diese Datei ist kein Start der Forschungsrunde 29.

## Git-Nachweis

Der [Beratungscommit 8e6762b058bd9b5b863f3b33b57e61f351d5238f](https://github.com/Clickybunty/Collatz/commit/8e6762b058bd9b5b863f3b33b57e61f351d5238f) enthält ausschließlich diesen Bericht. Der Push von main an origin (Clickybunty/Collatz) auf main war erfolgreich. Der lokale Commit und die direkte Abfrage von refs/heads/main ergaben dieselbe vollständige SHA. Der Folgecommit ergänzt allein diesen Nachweis. Die drei bereits vorhandenen unversionierten Dateien blieben unangetastet.
