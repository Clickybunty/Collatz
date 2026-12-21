# Fünf Hauptresultate und ihre Grenzen

Für positive ganze x sei C(x)=x/2 bei geradem x und C(x)=3x+1 sonst. S halbiert bei geradem x und setzt bei ungeradem x (3x+1)/2. Für positive ungerade x sei a(x)=v₂(3x+1) die größte Zweierbewertung und U(x)=(3x+1)/2^a(x). Hochgestellte Iterationszahlen an Abbildungen bedeuten Wiederholung, Index null die Identität. Ein Zusatzzyklus ist eine positive Periode außerhalb 1,4,2. Die [Quellenvergleiche](COLLATZ_RUNDE44_LITERATURVERGLEICH.md) verwenden teilweise S als Grundabbildung.

## I. Gesamtziel, Zyklusziel und Flucht (A–C)

Für n ungerade und größer als eins heiße (z,i,b) ein Zeuge, wenn z positiv ungerade, z<n und U^b(z)=U^i(n) mit i,b≥0. K(j,n) besage, dass n ungerade und größer als eins ist und kein solcher Zeuge i,b≤j besitzt. Dann sind äquivalent

1. Jeder positive Start erreicht unter C die Eins.
2. Jeder ungerade Start n>1 besitzt einen Zeugen.
3. Für jedes L≥0 gibt es j, so dass K(j,n) nur für n>L gilt.
4. Es gibt weder einen Zusatzzyklus noch eine unbeschränkte positive Bahn.

Gleichzeitig gilt für jedes feste j und L die Existenz eines n>L mit K(j,n).

**Beweis.** Bei voller Rückkehr wählt man z=1. Umgekehrt erreicht bei starker Induktion über n eine gerade Zahl sofort einen kleineren positiven Wert. Im ungeraden Fall erreicht z die Eins, und ab dem Schnitt folgt n derselben Bahn. Ein vollständiger U-Schritt ist eine Folge klassischer Schritte, und 1 bleibt unter U fest. Für endlich viele n≤L nimmt man das Maximum der benötigten Zeiten, mit 0 als leerem Maximum. Aus 3 folgt 2 mit L=n. Jede beschränkte positive Bahn wiederholt einen Zustand und ist ab da periodisch. Jede wiederholungsfreie Bahn verlässt jeden endlichen Bereich endgültig. Das zeigt 4. Die letzte Behauptung folgt aus R42.unbounded mit I=R=j und Grenze max(L,1).

**Lean.** [joinIff](formal/lean/CollatzFormal/Inverse42.lean), [intersection](formal/lean/CollatzFormal/Elimination43.lean), [splitFull](formal/lean/CollatzFormal/Synthesis42.lean), [Bridge39](formal/lean/CollatzFormal/Bridge39.lean) und [Zusatzprüfung](audit_44/Escape44.lean). Mon06 behandelt Schnittpartner ohne Größenforderung. Dieser Satz isoliert exakt die offene Existenz, die ein Induktionsbeweis benötigen würde.

## II. Erster positiver Schnitt (D)

Für eine Folge positiver Tiefen a₀,a₁,… setze A₀=B₀=0, Aᵢ₊₁=Aᵢ+aᵢ und Bᵢ₊₁=3Bᵢ+2^Aᵢ. Für Start N definiere Dᵢ=2^Aᵢ−3^i und Rᵢ=Bᵢ−NDᵢ. Ist ℓ der erste positive Index mit Dℓ>0, N≥7000 und Rℓ≥0, dann

**ℓ > 10(⌊log₂ N⌋+1).**

Bei einem Zusatzzyklus mit k verschiedenen ungeraden Gliedern in Minimumsrotation gilt N≥7000 und ℓ≤k. Entweder ℓ=k und Rℓ=0 oder ℓ<k und Rℓ≥2^(Aℓ+1).

**Beweiskette.** Iteration ergibt 2^Aᵢ xᵢ=3^i N+Bᵢ und Bℓ/3^ℓ=Σᵢ<ℓ 2^Aᵢ/3^(i+1)≤ℓ/3, da 2^Aᵢ≤3^i vor dem Schnitt. Mit Rℓ≥0 folgt 3N·2^Aℓ ≤ 3N·3^ℓ+ℓ·3^ℓ. Genau diese Hypothesen verarbeitet [bitCut und firstLength](formal/lean/CollatzFormal/Cut41.lean). Der quantitative Kern verwendet [matveev23](formal/lean/CollatzFormal/Logarithms.lean), [binaryCut](formal/lean/CollatzFormal/Length39.lean) und die rationalen Vergleiche der [dokumentierten Beweiskette](COLLATZ_RUNDE41_KOEFFIZIENTENSCHNITT.md). Bei einer Periode ist DₖN=Bₖ>0. Die Mindesthöhe folgt aus min7000, die innere Alternative aus Verschiedenheit und Ungeradheit. Lean prüft dichotomy und cycleFirst.

Weder ein positiver Rest noch ein Schnitt wird bei beliebigen Bahnen voraussetzungslos bewiesen. Die echte Zyklusfolge ist mit SdW und der echte innere Schnitt mit RT zu vergleichen. Der allgemeine Wortfall benötigt keine ganzzahligen Zwischenwerte.

## III. Längenunabhängige Kompensation (C, D)

Seien xᵢ=U^i(n), 0≤i<k, paarweise verschiedene ungerade Quellen mit xᵢ≥32^J, J ganz und nichtnegativ. Schreibe W=Σ1/xᵢ und P=∏(1+1/(3xᵢ)). Mit G(r,J)=r^J/(1−r) setze

    H(J) = 32 G(27/32,J) + G(243/1024,J) + 31 G(3125/3456,J)
    E(J) = (160J/31 + 160/961) / 32^J.

Dann W≤H(J)+E(J) und P=1+Bₖ/(3^k n)≤exp((H(J)+E(J))/3). Sind alle gleichzeitigen S-Bilder der Quellen injektiv, entfällt E. Dies gilt für einen vollständigen ersten Umlauf und für eine injektive unendliche Bahn. Beide Terme gehen für J→∞ gegen null.

**Beweis.** In der Schale [32^t,32^(t+1)) betrachte m=5t Kurzschritte und s ungerade Eingaben. Die affine Formel hat Hauptterm 3^s x/2^m und Zusatz höchstens (3/2)^m−1 per Induktion. Für s≤3t zählt man injektive Endbilder und erhält höchstens 32·27^t+(3/2)^m Möglichkeiten. Für s>3t gibt es je Paritätswort höchstens 31 Starts, denn dasselbe Wort erzwingt Gleichheit modulo 2^m. Die Summe der Gewichte (3/2)^s beträgt über alle Wörter (5/2)^m. Division durch (3/2)^(3t) und anschließend durch 32^t gibt den letzten geometrischen Term. Die niedrige Gruppe liefert die ersten beiden. Summation über t≥J ergibt H.

Auf dem periodischen Weg sind gleiche Verschiebungen injektiv. Auf einem endlichen Abschnitt lässt man in jeder Schale die letzten höchstens 5t Quellen des ganzen Abschnitts weg. Eine Kollision der übrigen Bilder könnte man bis zum nächsten ungeraden Zeitpunkt der später gestarteten Bahn fortführen. Die frühere Bahn erreichte denselben ungeraden Wert zu einem früheren Zeitpunkt im Abschnitt. Dies widerspricht der Injektivität, präzisiert in distinctImage und oddSlot. Die Randkosten summieren sich zu Σ 5t/32^t=E(J). Das Produkt teleskopiert über die Schrittgleichungen. ln(1+y)≤y liefert die Exponentialschranke.

[Shell42](formal/lean/CollatzFormal/Shell42.lean) und [Synthesis42](formal/lean/CollatzFormal/Synthesis42.lean) formalisieren die Hauptabschätzungen. Bei 3^k<2^Aₖ und xₖ≥n erzwingt W≤2 wegen exp(2/3)<2 schon Aₖ=⌊log₂(3^k)⌋+1. Die [gekoppelte Optimierung](COLLATZ_RUNDE42_KOMPENSATION.md) liefert W≤1,987688174 für Zyklen ab 2^62 durch Papierargument und exakte Rechnung. Sie ist nicht als vollständiger Lean-Beweis der konkreten Schwelle erfasst. GT99 und NFB relativieren den Neuheitswert des qualitativen Ergebnisses.

### Zusatz der Runde 44 · eine andere explizite Geometrie

Ersetze 3t in beiden Gruppen durch 61t/20. Ein reeller Schwellenwert ist zulässig, da für die obere Gruppe nur eine untere Schranke für das Gewicht gebraucht wird. Die beiden veränderten Basen sind (27/32)·3^(1/20) und (3125/3456)·(2/3)^(1/20). Durch Potenzieren mit 20 sind sie strikt kleiner als 892/1000 und 887/1000. Also darf H durch das Minimum aus H und

    H*(J) = 32 G(892/1000,J) + G(243/1024,J) + 31 G(887/1000,J)

ersetzt werden. Der Randterm bleibt gleich. Bei J=50 gilt H*<1,661<2<H. Die größte Basis fällt von 3125/3456 auf 0,892. Das Verhältnis H*/H geht folglich gegen null. Bei J=0 ist H* größer. [Rationale Tests](audit_44/checks.py) prüfen Potenzvergleiche und Beispiele. Das ist eine Papierverbesserung der expliziten geometrischen Formel, keine Verbesserung sämtlicher Vorarbeiten, insbesondere der asymptotischen [Runde 23](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md) oder der optimierten Rechnung.

### Rangvergleich ohne Schalenvoraussetzung

Für k verschiedene ungerade dreierfreie Werte ab N>3 und b=⌈k/2⌉ gilt P^9≤(N+6b−3)/(N−3). Sortiert sind die beiden Einträge des j-ten Paares mindestens s=N+6j, beginnend bei j=0, da sechs konsekutive Zahlen genau zwei erlaubte enthalten. Ein fehlender Partner darf für eine obere Grenze ergänzt werden. Es gilt 18 ln(1+1/(3s))<6/s≤ln((s+3)/(s−3)), letzteres durch Integration von 1/(s−t)+1/(s+t) auf [0,3]. Die Produkte teleskopieren. Die dichteste Auswahl liefert pro Paar 2/(3s)+O(s^−2) im Logarithmus und damit (ln b)/9+O_N(1). Das zeigt die Schärfe allein im Rangmodell. Injektive U-Bilder schließen zusätzliche Doppelbelegungen aus. Der nächste erlaubte Vertreter derselben Faser liegt bei 4p+1 für p≡1 modulo 6 und bei 16p+5 für p≡5, weil dann 4p+1 dreierteilbar ist. Abzug aller Nachfolger ergibt Dichte 1/3−1/24−1/96=9/32 und Koeffizient 3/32 durch partielle Summation. Papierbeweise, keine globale Optimalität für Bahnen.

## IV. Unendliche Familien und Sperren (E, F)

Für jedes ganze t≥0 liefern die folgenden Paare (n,z) einen kleineren Zeugen.

| n | z | Tiefen von n | Tiefen von z |
|---|---|---|---|
| 79+128t | 67+108t | 1,1,1,3 | 1 |
| 1731+2916t | 1215+2048t | 1 | 1,1,1,1,1,2,3 |
| 7+4096t | 3+4096t | 1,1,2,3,4 | 1,4,2,2,2 |

Für jede Zeile wird ein Paar (a,b) für a+bt bei Tiefe d durch ((3a+1)/2^d,3b/2^d) ersetzt. Der erste Quotient ist jeweils ungerade und der zweite gerade. Beide Seiten liefern dasselbe Endpaar. Das ist ein Identitätsbeweis für alle t, in [checks.py](audit_44/checks.py) exakt geprüft. Die Familien schließen Komponentenminima aus. Sie lösen die Rückkehr ihrer kleineren Partner nicht.

**Adaptive Sperre.** Für u≥2, I≥u, R≥1 gibt es unendlich viele n mit v₂(n+1)=u und v₃(n)=0, für die kein Zeuge i≤I und b≤i+R erfüllt.

**Beweiskette nach [Runde 43](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md).** Man fordert I Tiefen eins bis auf eine Zwei an Position u sowie n≡1 modulo 3^R. Maske und chinesischer Restsatz geben eine Progression. Für q=3/2 und die affine Präfixauswertung Y gilt Y(t)+1=q^i(t+1) vor der Sonderstelle und danach Y(t)+1=(q^i(t+1)+q^(i−u))/2. Also Y(1)+1>q^i und 2^A Y(1)/3^i<3 mit A der Präfixsumme. Jede Fremdbahn hat normierten Offset höchstens q^b−1 durch die rekursive Maximierung mit lauter Einsen. Rückwärts sind die letzten i−u Einser eindeutig. Wer die Zweierstelle überschreitet, benötigt eine zusätzliche Halbierung, da ihr Bild Rest 1 modulo 3 hat. Für b<i folgt entlang der Einserstrecke z≥U^(i−b)(n)≥n, sonst z≥q^(i−b)(n+1)−2≥n.

Für b=i+c mit 0≤c≤R haben die letzten i Fremdschritte Summe S≥A und Offset B. Schreibe m=2^(S−A). Dann U^c(z)=m(n−1)+x₀ mit x₀=(2^S Y(1)−B)/3^i positiv, ganz, ungerade und kleiner als 3m. Die übrigen c inversen Schritte sind ab x₀ ebenfalls ausführbar, weil nach j<c Rückschritten mit Tiefensumme Hⱼ die Differenz m·2^Hⱼ(n−1)/3^j durch drei teilbar bleibt. Positive ungerade Kopien folgen bei jedem Schritt aus der inversen Formel. Am Ende gilt z=z₀+λ(n−1) mit λ=m·2^Hc/3^c und 0<z₀<3λ. Für z₀≥3 folgt λ>1, für z₀=1 hat die kopierte echte Bahn nur Tiefe zwei und λ=m(4/3)^c≥1. Also stets z≥n. Der Papierbeweis ist stärker als die [formale feste Sperre](formal/lean/CollatzFormal/Barrier42.lean). Kein Widerspruch zu Mon12, da dort ein größerer Partner erlaubt ist.

## V. Potentialgrenze (F)

Sei m≥1, M≥0 und f von den natürlichen Zahlen in die reellen Zahlen. Für jede ungerade Quelle x mit x>M und U(x)>M gelte f(U(x))<f(x). Dann ist f auf den ungeraden x>M mit m als Teiler von x+1 weder monoton steigend noch monoton fallend, jeweils auch im nichtstrikten Sinn.

[Potential41](formal/lean/CollatzFormal/Potential41.lean) beweist mittels riseChain und downReturn Vergleiche in beiden Richtungen. Ein wachsendes Paar mit fallendem Funktionswert widerlegt Monotonie, ein absteigendes Paar mit fallendem Funktionswert widerlegt Antitonie. noMono kombiniert beide. Ein höherer Anfangsschwellenwert ist durch Vergrößern von M erfasst. Der Satz erfasst keine beliebigen unstetigen Funktionen, Blockabnahmen oder Umschreibesysteme wie YAH. Er liefert eine echte Grenze für eine präzise definierte Beweismethode.
