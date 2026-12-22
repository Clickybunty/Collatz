# P4 · Vorzeichen, Lücke und Konvexität

Mit natürlichen Logarithmen setze $K=A\ln2-k\ln3$, $f(x)=\ln(1+1/(3x))$. Durch Multiplikation der positiven Kanten folgt exakt
$$F_k=\sum f(x_i)-K=\ln(x_k/N)=\ln(1+\Delta/(2^A N)).$$
Somit $x_k=N\exp F_k$. Vorzeichen von F und Δ stimmen überein. Für ungleiche ungerade Enden gilt $|F_k|\ge\ln(1+2/N)$, beim Abstieg sogar $-\ln(1-2/N)$ als Untergrenze. Das setzt Ungleichheit voraus.

**Keine absolute Konstante über offene Wege.** Wähle obere Kettenbruchkonvergenten A/k zu $\gamma=\log_2 3$. Setze $S_i=\lfloor i\gamma\rfloor$ für i<k und $S_k=A$. Die Differenzen sind positiv. Das Wort bestimmt eine ungerade Klasse modulo $2^{A+1}$, denn $3^kN+B_k\equiv2^A$ bestimmt N eindeutig und Reduktion bei jedem Präfix liefert genau dessen Tiefe. Für beliebig große Vertreter sind alle inneren Zustände größer als N (multiplikativer Teil >1), der Endwert kleiner (Teil <1). Pro Wort lässt sich F beliebig nahe an −K bringen, und K geht gegen null. Das widerlegt eine größenunabhängige Trennung in dieser Klasse. Für einen offenen Weg mit allen Zuständen mindestens N funktioniert die analoge Wahl unterer Konvergenten mit positivem Endgewinn.

**Schranken.** $f'=-1/[x(3x+1)]$, $f''=(6x+1)/[x^2(3x+1)^2]>0$. Integration von $1/(1+t)$ liefert $1/(3x+1)< f(x)<1/(3x)$. Bei k verschiedenen ungeraden Quellen ab N folgt
$$k f(\overline x)\le\sum f(x_i)\le\sum_{j<k} f(N+2j).$$
Eine untere Schranke für K aus linearen Logarithmenformen kann die rechte Seite übertreffen und dann den Schluss ausschließen. Die bloße Irrationalität schließt nur K=0 aus. Die Korrektursumme ist positiv. [Gemeinsame Kosten](COLLATZ_RUNDE50_KOMPENSATION.md) nutzen die andere Krümmung in der Kehrwertvariablen.
