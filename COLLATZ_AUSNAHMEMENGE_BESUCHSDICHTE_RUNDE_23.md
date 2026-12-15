# Runde 23 · Wie viele Zustände passen unter dieselbe Höhe?

## Ein einheitlicher Zählsatz

Schreibe $T(x)=x/2$ bei geradem x und $T(x)=(3x+1)/2$ sonst. Sei $V\subseteq\mathbb N_{>0}$ mit $T(V)\subseteq V$ und injektivem $T|_V$. Setze $V(X)=\#(V\cap[1,X])$, $\alpha=\log_2 3$, $p=1/\alpha$, $H(p)=-p\ln p-(1-p)\ln(1-p)$ und $\theta=H(p)/\ln2$. Wegen $1/2<p<1$ gilt $0<\theta<1$.

**MATHEMATISCH BEWIESEN.** Mit absoluter, von V unabhängiger Konstante gilt
$$
\boxed{V(X)\ll X^\theta/(1+\ln X)^{3/2}\quad(X\ge1).} \tag{1}
$$
Damit werden alle Zustände einer einzelnen injektiven Bahn unterhalb X erfasst, unabhängig von der Länge, nach der sie erreicht werden. Jede U-Bahn mit verschiedenen Gliedern ist die ungerade Teilfolge einer injektiven T-Bahn. Eine T-Wiederholung gäbe eine endliche Zukunft und damit U-Wiederholungen. Ebenso ist die Vereinigung aller periodischen T-Punkte ein zulässiges V. Der vollständige Rückwärtsbaum hat im Allgemeinen keine injektiven Vorwärtsschritte.

Der Beweis erweitert [die Barrierenzählung aus Runde 22](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md). Die neue Schwierigkeit sind Starts, deren Werte während des betrachteten Fensters tief fallen. Für sie wird auf kleinere Höhen zurückgegriffen. Die Konstanten sind analytische Beweishilfen. Es wird keine empirische Mindestgröße benutzt.

## 1. Endliche Wortzählung mit gekrümmter Schranke

Auf b Bits verwende das Hilfsgewicht $\prod p^{e_i}(1-p)^{1-e_i}$. Damit sind die Bits für diese endliche kombinatorische Rechnung unabhängig. Über Zeiten einer konkreten Bahn wird keine solche Annahme gemacht. Setze $Z_j=\sum_{i<j}(e_i-p)$. Für feste $u,d\ge0$ zählen wir Wörter mit
$$
Z_j\ge-u-d\ln(1+\min(j,b-j))\quad(0\le j\le b). \tag{2}
$$
Ihre Anzahl ist $O_{p,u,d}(e^{bH(p)}b^{-3/2})$ für $b\ge1$.

### Nachweis der einseitigen Hilfsschranke

Für $Y=Z$ oder $Y=-Z$ und $F_l=\{Y_j\ge-v-d\ln(1+j),\ 1\le j\le l\}$ mit $v\ge0$ gilt
$$
P(F_l)\ll_{p,d}(1+v)l^{-1/2}.
$$
Sei $\tau$ die erste Unterschreitung, bei fehlendem Austritt bis l formal $l+1$. Der Erwartungswert von $Y_{\min(\tau,l)}$ ist null. Jeder zentrierte Zuwachs wird nur mit einem Indikator der vorangehenden Bits multipliziert. Am Austritt ist $Y_\tau\ge-v-d\ln(1+\tau)-1$. Auf $F_l$ ist der negative Teil von $Y_l$ höchstens $v+d\ln(1+l)$. Daher
$$
E[(Y_l)_+\mathbf1_{F_l}]
\le 1+v+d\,E\ln(1+\min(\tau,l)). \tag{3}
$$
Links steht mindestens $P(F_l)E[(Y_l)_+]$. Die beiden Faktoren im Produkt sind gleichgerichtet monoton in allen Bits. Für ein Bit ist die Kovarianz das Produkt der Differenzen mal $p(1-p)$, die Induktion folgt durch Konditionieren. Weiter ist $E[(Y_l)_+]=E|Y_l|/2\gg_p\sqrt l$ wegen $EY_l^2=lp(1-p)$, $EY_l^4=O_p(l^2)$ durch Ausmultiplizieren und $E|Y_l|\ge(EY_l^2)^{3/2}/(EY_l^4)^{1/2}$.

Die grobe Anwendung von (3) mit $\ln(1+l)$ liefert zuerst $P(F_j)\ll_{p,d}(1+v+\ln(1+j))/\sqrt j$ für jede Länge j. Wegen der identischen Anfangsgesetze gilt
$$
E\ln(1+\min(\tau,l))\le\ln2+\sum_{j=1}^{l-1}P(F_j)/(j+1)\ll_{p,d}1+v .
$$
Erneutes Einsetzen in (3) beweist die behauptete Hilfsschranke ohne Logarithmusverlust.

### Drei getrennte Bitblöcke

Fixiere $z=Z_b\ge-u$. Teile die b Bits in drei möglichst gleich lange Blöcke. Der erste muss die einseitige Schranke mit $v=u$ einhalten. Auf dem letzten, rückwärts gelesenen Block ist $-(Z_b-Z_{b-j})\ge-(z+u)-d\ln(1+j)$. Das kostet zusammen höchstens $O_{p,u,d}((1+z+u)/b)$ im Hilfsgewicht, weil die beiden Blöcke disjunkt sind. Sind die äußeren Bits fest, ist die Anzahl der Einsen im mittleren Block bestimmt. Jede einzelne Binomialmasse auf diesem Block ist $O_p(b^{-1/2})$. Das folgt durch Einsetzen des Modus $\lfloor(l+1)p\rfloor$ eines Blocks der Länge l in die Stirling-Formel. Endlich viele kleine Längen werden von der Konstante erfasst.

Jedes Wort mit diesem z wiegt $e^{-bH(p)}(p/(1-p))^z$. Dividieren und Summieren über die möglichen Endwerte im Abstand 1 ergibt die Zählung, da $(1+z+u)((1-p)/p)^z$ ab $-u$ eine gleichmäßig summierbare Folge liefert. Das Endwertgitter darf mit b verschoben sein.

## 2. Die Größenbereiche so wählen, dass die Rekursion schließt

Wähle fest $a>1/\theta$ und dann $C>1$ so groß, dass
$$
2^{5/2} C^{-\theta}\sum_{l\ge1}l^{-a\theta}<1/2.
$$
Für ganzzahliges X, $b=\lfloor\log_2 X\rfloor$, $r_j=1+\min(j,b-j)$ und $Y_j=X/(Cr_j^a)$ zerlege die Starts $x\in V$, $x\le X$, nach dem Kriterium $T^j x>Y_j$ für alle $0\le j\le b$. Die Anzahl der Verletzer ist höchstens $\sum_{j=0}^b V(Y_j)$, weil der jeweilige feste Schritt $T^j$ auf V injektiv ist. Überlappungen vergrößern nur die obere Schranke. Genau das ist die Rolle von [`visitCover`](formal/lean/CollatzFormal/VisitCover.lean).

Bei einem Start ohne Verletzung sind die Werte im ganzen Fenster mindestens $X/(C(1+b)^a)$. Für die ersten j Eingangsparitäten mit Einsenzahl $s_j$ gilt
$$
\log_2(T^j x/x)=\alpha s_j-j+R'_j,
\qquad 0\le R'_j\le bC(1+b)^a/(3X\ln2).
$$
Die Korrektur tritt nur an ungeraden Stellen auf. Die obere Schranke ist für hinreichend großes X höchstens 1. Zugleich $T^j x/x>1/(Cr_j^a)$. Also erfüllen die Bits (2) mit $u=(1+\log_2 C)/\alpha$ und $d=a/(\alpha\ln2)$. Gleiche b Bits implizieren nach `shortClass` dieselbe Klasse modulo $2^b$. Bis X gibt es höchstens zwei positive Vertreter je Wort. Es folgt
$$
V(X)\le K F(X)+\sum_{j=0}^b V(Y_j),\qquad
F(X)=X^\theta/(1+\ln X)^{3/2}
$$
mit festem K für alle hinreichend großen X.

Für große X liegen alle $\lfloor Y_j\rfloor$ zwischen $\sqrt X$ und $X-1$, denn $r_j\le1+\log_2 X$. Folglich
$$
\sum_j F(\lfloor Y_j\rfloor)\le 2^{3/2} F(X) C^{-\theta}\sum_j r_j^{-a\theta}<F(X)/2 .
$$
Jeder Wert von $r_j$ kommt höchstens zweimal vor. Starke Induktion über ganzzahliges X mit Konstante mindestens $2K$ schließt die Rekursion. Die endlichen Anfangsfälle sind durch $V(X)\le X$ einheitlich abgedeckt. Für reelle X folgt (1) durch Abrunden mit Anpassung der Konstante.

## 3. Konsequenzen für E und sämtliche Besuche

Für $E=\{x>1\text{ ungerade}:\forall k,\ A_k(x)\le\beta k\}$, $\beta=\log_2(10/3)$, gilt auf einer injektiven U-Bahn mit festem Start n
$$
\#\{i<L:x_i\in E\}\ge
\frac{(\beta-\alpha)L-O_n(1)}{\beta-1}. \tag{4}
$$
Denn aus (1) folgt [die endliche Korrektursumme](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md) $R_\infty$. Damit liegt $F_i=\beta i-A_i$ mindestens bei $(\beta-\alpha)i-\log_2 n-R_\infty$. Die Schwanzminima $H_i=\min_{j\ge i}F_j$ existieren. Ein Sprung verlangt $F_i=H_i$, also $x_i\in E$, und ist höchstens $\beta-1$. Nun $H_0\le0$ und $H_L\ge(\beta-\alpha)L-O_n(1)$. Dies verschärft den Limes-inferior-Satz aus Runde 22 um einen konstanten Fehler. Injektivität macht alle Treffer verschieden.

Von den ersten L Stellen liegen zugleich **sämtliche** unter $X_L$. Damit gilt $L\le V(X_L)$ und nicht nur die entsprechende Forderung für die E-Treffer. Die Zählung von E als Menge aller Starts bleibt von (1) getrennt. Ihre globale Vorwärtsinvarianz wurde nicht angenommen.

**Prüfstatus.** Der analytische Satz (1), die gekrümmte Schranke und (4) sind mathematische Herleitungen. Lean prüft die endlichen Übergangs-, Klassen-, Injektivitäts- und Überdeckungslemmata, nicht den gesamten asymptotischen Induktionsbeweis.
