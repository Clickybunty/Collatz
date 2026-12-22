# P3 · Was sich genau kürzt

Für positives ungerades x gilt $4x-(3x+1)=x-1$. Damit ist $d=(x-1)/(4x)$ für x>1 strikt zwischen null und 1/4, wächst gegen 1/4 und wird bei Normierung auf 3x zu $4d/3=1/3-1/(3x)$. Ein positiver U-Fixpunkt verlangt $(2^a-3)x=1$, also x=1 und a=2. Für den veränderten Summanden x reproduziert die klassische Folge jedes ungerade x nach zwei Teilungen. Ein Wechsel des Summanden ändert das Problem.

**Herleitung auf offenen Wegen.** Jede Kante liefert den Faktor $2^{a_i-2}x_{i+1}/x_i$. Daher
$$P_k=2^{A-2k}x_k/N,\qquad v_q(P_k)=(A-2k)[q=2]+v_q(x_k)-v_q(N).$$
Die zweite Gleichung gilt für jede Primzahl q. Die Nachbarn sind teilerfremd, da jeder gemeinsame Teiler die Eins teilt. Global kürzen sich alle inneren Zustände, auch nach Rotation einer Periode. Beim Schluss bleibt genau die Zweierpotenz übrig. Für einen Zusatzzyklus folgt $k\log_2 3<A<2k$, also $1\le H=2k-A<(2-\log_2 3)k$. Die positiven Defizite schließen diese Werte nicht aus.

**Normierung.** $z_i=2^{S_i}x_i/4^i$ fällt bei x>1 um $2^{S_i}(x_i-1)/4^{i+1}$. Auf einem Umlauf ist $z_k/z_0=2^{-H}$. Eine periodische Vorfaktorfolge mit gleichen Endwerten könnte solche strikten Abnahmen gerade nicht auf einer geschlossenen Bahn realisieren. Ihre Existenz mit dieser Eigenschaft wäre bereits ein Ausschluss. Der konstante Faktor eins liefert die wirkliche, mitunter steigende Bahn. Gegenprobe in [Gegenmodelle](COLLATZ_RUNDE50_GEGENMODELLE.md).
