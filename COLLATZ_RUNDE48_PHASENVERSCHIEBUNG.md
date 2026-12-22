# P9 · Geometrisch vorgesehen, arithmetisch unbesetzt

Für $N=\min x$ gilt $\theta_i=\{\log_2(x_i/N)\}=\log_2(y_i/N)$ und
$$\theta_{i+1}=\{\theta_i+\log_2 3+\delta_i\},\quad
\delta_i=\log_2(1+1/(3x_i))>0.$$
Die Korrekturen sind streng gegenläufig zur Höhe und bei verschiedenen x verschieden. Bei $L\le x\le H$ liegen sie zwischen $\delta(H)$ und $\delta(L)$. Für endliche positive x ist die Untergrenze positiv, bei unbeschränktem H geht sie gegen null. Im Lift summieren sie sich auf $K/\ln2$. Für einen Präfix der Länge j ist ihre Summe höchstens das Minimum von $j\delta(N)$ und $K/\ln2-(k-j)\delta(M)$ bei einer gesicherten oberen Höhe M. Analog von unten. Der Lift wächst gegenüber der unkorrigierten Bewegung, der Kreiskoordinatenrest kann an der Naht sinken.

**Arithmetische Projektion.** Ein Winkelintervall $[a,b]$ schneidet auf Stufe h die ganzen Werte in $[2^{h+a}N,2^{h+b}N]$ unter Beachtung der offenen Oktavgrenze. Bei Naht teilen. Rationale Potenzvergleiche oder gerichtete Schranken benutzen. Zusätzlich Ungeradheit, Dreierfreiheit und P5-Gitter verlangen. Bei exakt gleicher Phase zweier ungerader ganzer Werte wäre ihr Quotient eine Zweierpotenz, also eins. Es gibt damit für festes N höchstens **einen** ungeraden ganzzahligen Repräsentanten einer exakten Phase über alle Stufen. Die vermeintliche Wahl zwischen Höhenstufen betrifft Intervalle und gelockerte Phasen. Benachbarte Intervalle nur mit demselben x und der daraus errechneten Korrektur weitertransportieren.

## Unendliche bedingte Ausschlussklasse

**Bewiesen.** Sei $N\ge4\,000\,000$ ein mögliches Minimum mit $2^{13}\mid N+1$. Dann gelten in den ersten zwölf Schritten $x_j+1=(3/2)^j(N+1)$. Induktion über die verbleibenden Zweierfaktoren zeigt, dass jedes berechnete Ziel ungerade ist. Folglich
$$128N\le x_{12}\le(21/20)128N.$$
Der untere Vergleich folgt aus $3^{12}>2^{19}$, der obere mit dem konstanten Zusatz aus $N\ge4\,000\,000$. [Gaps48.anchor](formal/lean/CollatzFormal/Gaps48.lean) prüft den Übergang von der ganzzahligen Zwölfschrittgleichung zu missed. Daher liegt bei Position 12 zwingend ein virtueller Treffer auf Stufe sieben. Die niedrige Liste ist leer, wenn die tatsächlichen zwölf Schritte vom festen Minimum mitgeführt werden. Für jedes der 665 Fenster mit dieser Position gilt $d_s\ge1$ bei Zulassung der externen Ankerinformation und d=0. Das ergibt $r\ge1$, genau einmal abgerechnet. Der Zweig r=0 ist damit für diese ganze Klasse ausgeschlossen.

Die möglichen Anfangszahlen $2^m-1$ für ungerade $m\ge23$ sind dreierfrei und demonstrieren die lokalen Voraussetzungen unbeschränkt. Es wird keine Zyklusexistenz behauptet. Der Schluss folgt auch direkt aus dem alten Einsenlauf und der R47-Normierung. Sein Gewinn besteht in der expliziten Defizitform und dem Ausschluss einer Parameterkombination. Eine erstmals international ausgeschlossene Klasse ist damit nicht belegt.

Für jeden echten Treffer x mit $2^{13}\mid x+1$ und $20(3^{12}(x+1)-2^{12})\le21\cdot2^{19}N$ gilt derselbe Schluss, da $x\ge N$. Verschiedene solche Startzeiten haben verschiedene Endzeiten nach zwölf Schritten. Ihre Anzahl ist eine weitere Untergrenze für r. Dass stets eine solche Zeit vorkommt, bleibt offen.
