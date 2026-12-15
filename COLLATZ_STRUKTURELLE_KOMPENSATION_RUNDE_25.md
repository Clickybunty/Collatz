# Die Zahl verschiedener Tiefenfenster als notwendige Bedingung

**Ergebnis B, endliche Grundlage C.** Sei $p_n(l)$ die Zahl verschiedener zusammenhängender Tiefenwörter der Länge l auf der unendlichen positiven U-Bahn ab n. Ist diese Bahn unbeschränkt, so gilt
$$
\boxed{\liminf_{l\to\infty}\frac{p_n(l)}l\ge\frac1{\log_2 3-1}=1{,}7095\ldots .}
$$
Unbeschränkte Anzahlen werden als unendlich gelesen. Der Test gilt auch nach jedem festen Referenzwechsel. Er setzt keinen zufälligen Mechanismus voraus.

## 1. Endliches Kriterium

Die Verschiebung um 1 liefert $U(x)+1\le3(x+1)/2$. Damit gilt bis Zeit j
$$
x_i+1\le (n+1)(3/2)^j\quad(0\le i\le j).
$$
Gleiche l-Fenster der Summe S erzwingen nach W15 aus [Runde 23](COLLATZ_WACHSTUMSBEDINGUNGEN_RUNDE_23.md) für verschiedene Ausgangswerte mindestens den Abstand $2^{S+1}\ge2^{l+1}$. Das betrifft **jedes Paar** unter den ersten j+1 Fenstern. Unbeschränktheit erzwingt Injektivität, weil eine Wiederholung einen periodischen Schwanz gäbe. Folglich sind unter der Bedingung
$$
3^j(n+1)\le 2^j(2^{l+1}+1)
$$
alle ersten j+1 Fenster verschieden. Denn sämtliche Starts sind dann positive Zahlen höchstens $2^{l+1}$. Lean prüft dies mit `windowDistinct` und `windowCount`. Die gleiche Argumentation gilt auf einem einfachen Abschnitt bis vor der ersten Wiederholung.

Wähle j als ganzzahligen Anteil von $\log_{3/2}((2^{l+1}+1)/(n+1))$ für hinreichend großes l. Dann folgt die angegebene untere Grenze. Im Unterschied zur bloßen Wiederkehr des ersten Präfixes kontrolliert die Aussage die Anzahl aller Muster unabhängig vom Ort des wiederholten Fensters.

## 2. Zwei Verstärkungen

Schreibe $d=\alpha-1$ und $\lambda=\ln2/\ln\alpha$. Die [verbesserte obere Höhe aus Runde 23](COLLATZ_WACHSTUM_KOMPENSATION_RUNDE_23.md) liefert $\max_{i\le j}x_i\le K_n2^{dj}(1+j)^{-\lambda}$. Unter den ersten $p_n(l)+1$ Fenstern gibt es bei endlichem $p_n(l)$ eine Wiederholung. Daher
$$
d\,p_n(l)\ge l+\lambda\log_2(1+l)-O_n(1).
$$
Hier wurde im Logarithmus die bereits bewiesene lineare Untergrenze verwendet. Damit reicht auch $p_n(l)\le l/d+O(1)$ auf einer unbeschränkten Teilfolge nicht aus.

Seien ferner $\mu=\liminf_j A_j/j$ und $\nu=\liminf_l\inf_i(A_{i+l}-A_i)/l$. Nach Runde 23 ist $1\le\nu\le\mu\le\alpha$ bei Flucht. Wegen beschränkter Gesamtkorrektur gilt für jedes $\eta>0$ bis Zeit j die obere Höhe $K_{n,\eta}2^{(\alpha-\mu+\eta)j}$. Die wiederholten Fenster haben für hinreichend großes l Summe mindestens $(\nu-\eta)l$. Dieselbe Abstandsschätzung ergibt
$$
\liminf_l p_n(l)/l\ge \nu/(\alpha-\mu)
$$
für $\mu<\alpha$. Bei $\mu=\alpha$ wächst der Quotient gegen unendlich, da $\eta$ beliebig klein sein darf. Insbesondere verträgt sich asymptotisch verschwindender Hauptgewinn pro Schritt auf der ganzen Fluchtbahn nicht mit linear beschränkter Wortvielfalt.

## 3. Konkreter nichtperiodischer Ausschluss im Modellalphabet

Setze $\rho=\sqrt2-1$ und
$$
a_i=1+\lfloor(i+1)\rho\rfloor-\lfloor i\rho\rfloor.
$$
Alle Tiefen sind 1 oder 2. Da $2\rho<1$, stehen nie zwei Zweien hintereinander. Das Wort beginnt mit 1. Jede 2 wird mit ihrer vorangehenden 1 zu 12 gruppiert, die übrigen Einsen bleiben Einzelblöcke. Der Grenzanteil der Zweien ist irrational, also ist das Wort nicht schließlich periodisch. Es gilt $A_k=k+\lfloor k\rho\rfloor$ und $g_k\ge(\alpha-\sqrt2)k>0$ für k positiv. Insbesondere besteht es den gewichteten Summierbarkeitstest aus [Runde 24](COLLATZ_SYNERGIEN_RUNDE_24.md). Alle endlichen Masken besitzen positive Vertreter.

Für ein Fenster ab i entscheidet allein $t=\{i\rho\}$ über die Differenzen der Funktionen $\lfloor t+j\rho\rfloor$, $0\le j\le l$. Für $j=1,\ldots,l$ gibt es jeweils nur eine Sprungstelle in $[0,1)$, für j=0 keine. Die höchstens l Stellen zerlegen den Bereich in höchstens l+1 halboffene Intervalle konstanter Wörter. Also $p(l)\le l+1$. Das widerspricht der obigen Untergrenze. **Kein einzelner positiver Start kann dieses Wort realisieren.**

Für jedes hypothetische n reicht im Lean-Satz sogar $l=3(n+1)$ und die Betrachtung der ersten $l+2$ Fenster. Die Hilfsungleichung $(l+3)3^l\le3\cdot4^l$ beweist dies ohne reelle Logarithmen. `sparseJump` erzwingt für jedes leichte Wort mit dieser Fensterbeschränkung unendlich viele echte Hebungen. Die Überprüfung der Irrationalitätskonstruktion selbst ist hier handschriftlich ausgeführt.

## 4. Größe der erzwungenen Vertreter

Ein zweiter Test verwendet ausschließlich **Blockgrenzen**. Er benötigt keine Injektivität des ganzen endlichen Präfixes.

Für eine Folge von Modellblöcken mit höchstens $l+1$ verschiedenen l-Block-Fenstern gibt es in den ersten $2l+1$ Blöcken zwei gleiche Fenster mit Startindizes höchstens $l+1$. Jede Blockabbildung erfüllt $y+5\le(3/2)(x+5)$. Die Randwerte steigen strikt. Ihr Abstand ist mindestens $2^{l+1}$, also muss jeder Vertreter n dieser Präfixe
$$
n+5>2^{l+1}(2/3)^{l+1}=(4/3)^{l+1}
$$
erfüllen. Dies ist ein direkter quantitativer Hebungszwang für die **Block**komplexität. Die Tiefenkomplexität in Abschnitt 3 zählt eine andere Länge. Keine dieser Schranken liefert eine obere Grenze für die Vielfalt eines beliebigen positiven Startworts.
