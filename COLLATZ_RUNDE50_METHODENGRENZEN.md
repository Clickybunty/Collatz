# Innenlücken bei beliebiger fester Prüfpräzision

**Satz, algebraischer Kern in Lean.** Für alle $t\ge2$ und $b,p\ge0$ gibt es eine Summe s und beliebig große ungerade dreierfreie $N\equiv3\bmod4$, für die bei $M=2^b3^p$ zwei Restprobleme mit demselben N,t,s und kongruenten ungeraden dreierfreien Startwerten modulo M existieren. Dieselbe R49-Wortmenge und dieselben gemeinsamen Restextrema lassen beide Ziele zu. Genau eines ist als offener Weg erreichbar. Die Aussage gilt für die definierten Lockerungen, ohne einen vorangehenden Zyklushalbweg zu fordern.

## Konstruktion

Setze $n=t-2$, $d=\max(1,b)$, $c=1+2\cdot3^{p+t}$. Wähle L als positives Vielfaches von $2\cdot3^p$ mit $2^L>c$. Dann $2^L\equiv1\bmod3^p$ per Euler, bei p=0 trivial. Setze $s=2n+d+L+2$. Vergleiche n Anfangstiefen zwei und die beiden Endpaare $(d,L+2)$ und $(d+L,2)$. Ihre Offsets seien A und B, hier lokal nur Wertebezeichnungen. Für
$$g_0(u)=3+2^d u,\quad g_{j+1}(u)=3^{j+2}+4g_j(u)$$
gilt $A=g_n(1)<R=g_n(c)<B=g_n(2^L)$ und alle drei sind modulo M gleich, weil $g_n(u)-g_n(1)=2^{2n+d}(u-1)$.

**Warum die Mitte fehlt.** Der Offset jedes nichtleeren Tiefenwortes ist ungerade. Nach Abzug von $3^{t-1}$ ist die Zweierbewertung genau die erste Tiefe, solange ein nichtleerer Rest bleibt. Wiederhole diese erzwungene Zerlegung n-mal. Für die letzten beiden Schritte wäre $3+2^dc=3+2^a$ nötig. Dies scheitert an ungeradem $c>1$. [Dust50.hole und gapSlope](formal/lean/CollatzFormal/Dust50.lean) prüfen diesen Kern für beliebige positive Tiefen in Word, ohne Primitivitäts- oder Rückkehrannahme. Jedes endliche Wort der Länge mindestens zwei kann periodisch fortgesetzt werden.

**Endpunkte.** Wähle $2^sN\equiv R\bmod3^t$ und $N\equiv3\bmod4$. R ist modulo drei eine Zweierpotenz, also N dreierfrei. Bei Anhebung um $4\cdot3^t$ durchläuft $X=(2^sN-R)/3^t$ alle Dreierreste. Vermeide sowohl null als auch den negierten Rest der nachstehenden Differenz, insbesondere für p=0. $X_0=(2^sN-A)/3^t=X+2^{2n+d+1}3^p$ ist ebenfalls dreierfrei. Beide sind ungerade und für großes N größer als N.

Für jeden nach der zweiten Decke erlaubten inneren Index gilt $2^{d_i}<2^s/3^{t-i}$. Da $X/N,X_0/N\to2^s/3^t$, erfüllt ab einer endlichen Schwelle jede dieser endlich vielen Möglichkeiten auch die erste Decke. Beide Vergleichswörter erfüllen die zweite Decke, da jede Suffixsumme mindestens zweimal die Suffixlänge beträgt. Beim ersten Wort kann d=1 sein, dann liefert L den Ausgleich. Bei $X_0$ erzwingt die Endgleichung den exakten Weg. Alle Zwischenwerte sind für hinreichend große N oberhalb N. Unterschiedliche lineare Steigungen $3^i/2^{d_i}$ schließen innere Gleichheit bis auf endlich viele N aus. Bei X stimmen sogar die ersten t−1 Tiefen, da die Startdifferenz durch $2^{2n+d+1}$ teilbar ist. Am letzten Eingang ist der Rohwert $2^{L+2}N-(c-1)$ mit Bewertung eins. Die Zielhöhe N ist unerreichbar.

[Sechs Größenproben](research/round50/checks.json) einschließlich t=40 bestätigen die Konstruktion. Neu gegenüber dem Beratungstest sind die Innenlücken und die unbeschränkte Aussage. Vergrößern des Moduls bei festem Wort kann selbstverständlich die genaue Bahn rekonstruieren. Der Satz verbietet keinen adaptiven Filter. Die Fälle haben keine nachgewiesene Einbettung in echte erste Periodenhälften. Das unterscheidet sie vom offenen [R49-Lemma](COLLATZ_RUNDE49_FEHLENDES_LEMMA.md).
