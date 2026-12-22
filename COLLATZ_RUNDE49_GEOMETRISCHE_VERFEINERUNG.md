# P10 · Eine Schranke für alle oberen Teilintervalle

Sei $N\ge4\,000\,000$ das Minimum einer primitiven Zusatzperiode. Ein Hochlaufanfang ist das erste Ziel $x\ge2N$ nach einer niedrigen Quelle. Es gilt $x<3N$, da die Quelle höchstens $2N-1$ ist. Seine reduzierte Höhe ist $y=x/2$.

**Satz.** Für $2\le t<3$ rational und $w=10001/10000$ liegen in je 665 aufeinanderfolgenden Positionen höchstens
$$n(t)=\min\{n\ge0:(3w/t)^{665}<2^n\}$$
Ziele in $[tN,3N)$. Denn alle reduzierten Werte darin haben Verhältnis höchstens $3/t$. [Phase47.sparse](formal/lean/CollatzFormal/Phase47.lean) gilt nach gemeinsamer Zweier-Skalierung und der Schranke $3+1/x\le3+1/4000000$. [Layers49](formal/lean/CollatzFormal/Layers49.lean) beweist die zyklische Folgerung $665C(t)\le kn(t)$ mit der lokalen Schranke im Beweis. Bei $t=59/20$ ist der verlangte Potenzvergleich per Kernel geprüft. Die Anzahl ist eine Obergrenze, ihre Erreichbarkeit bleibt ungeklärt.

|t|2,5|2,75|2,8|2,9|2,95|2,975|2,99|2,999|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|n|176|84|67|33|17|9|4|1|

[Zertifikate](research/round49/bounds.json) aus [bounds.py](tools49/bounds.py). Für den j-ten Anfang in absteigender Höhe, ab null, gilt für jedes t mit $j\ge n(t)$ der Preis $N/x>1/t$. Man nimmt das Maximum dieser Preise und $1/3$ pro Rang. Eine Addition der einzelnen Listen würde denselben Zustand mehrfach belasten.
