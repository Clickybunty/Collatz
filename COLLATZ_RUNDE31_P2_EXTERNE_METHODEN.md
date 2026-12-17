# Runde 31 · Externe Methoden und Lemma B

**MATHEMATISCH BEWIESEN.** Die folgenden Argumente arbeiten im Projektmodell. [Quellen, Commitstände und frühere sechs Axiomprüfungen](COLLATZ_EXTERNE_LEAN_FORSCHUNG.md) dokumentieren die Herkunft. Es wird kein fremdes Lean-Modul importiert.

## Zählung und Rotationen

Ein ungerader Schritt der Tiefe a expandiert unter $T(x)=(3x+1)/2$ für ungerade x, sonst $x/2$, zu einem ungeraden und a−1 geraden Schritten. Beim klassischen Schritt steht davor die ungekürzte Verdreifachung mit Addition und es folgen a Halbierungen. Die Perioden sind A und A+k mit jeweils k ungeraden Eingängen. Die eingeschobenen Werte sind Vielfache des nächsten ungeraden Zustands, das Minimum bleibt N. Eine frühere Rückkehr zum ungeraden Start ergäbe eine kürzere ungerade Periode. Beim klassischen Schritt gibt es k lokale Minima, bei T ist $m_T=\#\{a_i\ge2\}$, beim ungeraden Modell $m_U=\#\{a_{i-1}\ge2,a_i=1\}$, da für $x>1$ genau Einsen ansteigen. Für die Extremrotation v ab Minimum 0 ist $h=\#\{0\le j<k:S_v(j)-S_0(j)\ge2\}$. Dies zählt Fenster, keine lokalen Minima. Die Beispiele in P5 zeigen verschiedene Werte.

## Halbeisen und Hungerbühler

In [HH 1997](https://matwbn.icm.edu.pl/ksiazki/aa/aa78/aa7833.pdf) entspricht die Position der j-ten Eins ab null genau $S_i(j)$. Der Rotationszähler ist
$$B_i=\sum_{j<k}3^{k-1-j}2^{S_i(j)},\quad x_i=B_i/G.$$
Mehr Einsen in jedem binären Präfix bedeutet frühere oder gleiche Positionen. Eine strikte Stelle macht den Zähler kleiner. Bei kreuzenden Profilen entscheidet diese Ordnung nichts. Für ungerade Schnitte ist dies [dominance](formal/lean/CollatzFormal/Potentials.lean). Die Ordnung zwischen zwei Starts transportiert sich entlang gleicher Tiefen. Bei direkter Zählerordnung bleibt kein zusätzlicher Vorzeichengewinn.

Setze $w_j=\lceil(j+1)k/A\rceil-\lceil jk/A\rceil$. Subadditivität der Aufrundung macht das Anfangspräfix von w mindestens so einsreich wie jedes Rotationspräfix derselben Länge. Es realisiert also sein Minimum. Für jedes andere binäre Wort schneide am Minimum der periodischen Differenz zwischen bisheriger Einsenzahl und $jk/A$. Jedes neue Präfix hat mindestens die aufgerundete Sollzahl. Das liefert die Gegenrichtung der Maximin-Aussage. Somit $N\le H_{HH}=\phi(w)/G$ mit Einsenpositionen $\lfloor jA/k\rfloor$. Auch bei nicht teilerfremden Parametern ist das Maximum in der Klasse mit Wiederholungen erreicht. Aus $2^{a_i}B_{i+1}=3B_i+G$ und $\gcd(6,G)=1$ folgt die Invarianz von $\gcd(B_i,G)$. Jeder gemeinsame Teiler der Zähler teilt G und umgekehrt teilt dieser ggT alle Zähler. Die gleiche Aussage gilt nach Einfügen der geraden Schritte. Damit gibt es nur einen gekürzten Nenner q.

## Alick und die Dominanzfrage

Nach [RotationBound](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/RotationBound.lean) gilt für $\gcd(p,Q)=1$, $Q>0$, $|Q\theta-p|\le1/Q$ und jede Phase s
$$\sum_{j<k}2^{-\{s+j\theta\}}\le k/(2\ln2)+3k/(2Q)+Q.$$
Direkter Beweis von orbit_sum_le. Durchlaufe jeden vollen Q-Block so, dass die Abweichung vom rationalen Schritt nichtnegativ ist, bei Bedarf rückwärts mit neuem Start und −p. Die rationale Folge besetzt jede Gitterzelle einmal. Jeder Fehler liegt in $[0,1/Q)$, höchstens ein Punkt läuft über 1. Für die fallende Funktion $2^{-t}$ kostet dieser Punkt höchstens eins zusätzlich, die linke Gittersumme übersteigt Q mal das Integral höchstens um die Differenz der Randwerte 1/2. Der Rest kostet weniger als Q. Bei $\theta=\log_2 3,p=1054,Q=665$ genügen Teilerfremdheit und $2^{665p-1}<3^{665^2}<2^{665p+1}$.

Schreibe $\rho=2^A/3^k$, $\Lambda=\ln\rho=\sum_{j<k}\ln(1+1/(3x_j))$. Der bisherige Korrekturterm in Basis zwei sei $E_j$, also $E_k=\Lambda/\ln2$. Bei Start N gilt
$$\log_2(x_j/N)=j\theta-S_0(j)+E_j.$$
Der gebrochene Anteil von $E_k+j\theta$ ist höchstens $\log_2(x_j/N)+E_k-E_j$, da dies ein nichtnegativer Repräsentant ist. Deshalb $N/x_j\le\rho\,2^{-\{E_k+j\theta\}}$. Mit $\ln(1+t)\le t$ folgt wie in [sharp_cycle_bound_665](https://github.com/justinalick/collatz-m-cycles-101-lean/blob/d18959450f9acb5c0fa8c54310bc799a636d7db4/Collatz/SharpCycleBound.lean)
$$N\le H_A=\rho(k/(2\ln2)+3k/1330+665)/(3\Lambda),\qquad N\le H_0=k/(3\Lambda).$$

**REDUNDANT nach HH.** Der eigene Beweis braucht nur positive reelle Zustände mit den vorgegebenen ganzzahligen Tiefen und periodischer Rekursion. Insbesondere gilt er für den positiven rationalen HH-Maximierer, auch bei kleinerer Grundperiode. Also $H_{HH}\le\min(H_A,H_0)$. Damit kann Alick nach HH auch bei beliebig großen k keinen weiteren Faktor entfernen. Das ist eine Erweiterung des Arguments, keine Anwendung eines natürlichen Lean-Typs auf rationale Zahlen.

## Lemma B

Setze $T_j=3^j/2^{S_0(j)}$ mit vorab reduzierten Indizes. Das Präfixprodukt der Korrekturen liegt in $[1,\rho]$. Folglich $L_iN\le x_i\le U_iN$ mit $L_i=\max(1,T_i)$ und $U_i=\rho T_i$. Für die Orientierung $x_j>x_i$ ist $0<x_j-x_i\le (U_j-L_i)N$. Erst diese Positivität erlaubt Ersetzung durch jede Obergrenze H. Für den positiven Betrag des gemeinsamen Laufparameters folgt
$$|n_R|\le\min_{p\le L}\left\lfloor H(U_{j_p}-L_{i_p})/C_{R,p}\right\rfloor.$$
Die Orientierung wird je Lauf einheitlich gewählt. Nichtpositive Klammern verbieten sie. Unter 1 entfällt der Lauf, gerade positive Obergrenzen sinken um eins. Zusätzlich gilt die Breitenkappe. Die schärfere direkte erste Gleichung $d_0^1=(N+1)/2$ bleibt als eigene Kontrolle erhalten.

## Messung

[Exakte Intervallrechnung](pruefe_runde31.py) am HH-Wort, erster Lauf s=1 mit Anfang 12, C=2. Angegeben ist der größte positive ungerade Faktor vor weiteren Tests. Alt bezeichnet hier H₀ in derselben Hülle. Die letzte Spalte verwendet die erste Schrittgleichung mit HH. Bei k=10 ist das Klassenwort periodisch.

| k,A | Alt | +HH | +Alick | beide | direkt |
|---|---:|---:|---:|---:|---:|
|3,5|1|1|1|1|1|
|10,16|9|7|9|7|5|
|17,27|41|29|41|29|27|
|41,65|307|223|307|223|217|
|5055,8012|43013|31029|37155|31029|30113|

Für $z=(x-1)/(x+1)$ wird $\ln x$ durch die positive Reihe $2\sum z^{2j+1}/(2j+1)$ und den geometrisch majorisierten Rest eingeschlossen. Beide Intervallenden ergeben dieselbe Rundung. Das entfernt tatsächlich ungerade Werte aus der Relaxation. Bei k=3 bleibt allein ein reeller Gewinn. Gegen die individuelle rationale Höhe $B_0/G$ kann keine der beiden Klassenobergrenzen gewinnen.

Auf den vier festen Wörtern aus P5 sinken die Summen der Domänengrößen aller Läufe für s=1,2 von 33 auf 29, 503 auf 442, 1961 auf 1547 und 6834 auf 5253. Alick allein ändert dort nichts, schon $665>k$. Nach HH bleibt alles gleich. Bei k=29 findet die lokale Dreiecksprojektion erst mit HH einen Widerspruch. Das beweist keinen zulässigen gemeinsamen Vektor vor HH. [Nachprüfung](zertifikate_runde31.py) mit identischen übrigen Grenzen.
