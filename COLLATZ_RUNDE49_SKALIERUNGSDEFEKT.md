# P2 · Kommutator und Wortwechsel

Schreibe $D_t(x)=tx$ und $L_a(x)=(3x+1)/2^a$. Bei fester Tiefe gilt $D_tL_a-L_aD_t=(t-1)/2^a$. Die klassische Halbierung kommutiert auf dem gemeinsamen Definitionsbereich. Für das Wort w mit $S_i=\sum_{j<i}a_j$, $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$ folgt durch Einsetzen
$$D_t L_w(x)-L_w D_t(x)=(t-1)B_k/2^A.$$
Jeder Summand in $B_k=\sum_{i<k}3^{k-1-i}2^{S_i}$ ist positiv. Für $t>1$ ist der Fehler nach jedem nichtleeren gemeinsamen Wort strikt positiv. [scaleGap und scaleRigid](formal/lean/CollatzFormal/One49.lean) prüfen die ganzzahlige Version. Zwei skalierte geschlossene Wege mit identischen Tiefen sind damit unmöglich.

Bei zwei Wörtern w und v derselben Schrittzahl ist Wiederherstellung genau
$$2^{A_w}(3^ktx+B_v)=t2^{A_v}(3^kx+B_w).$$
Tatsächliches Gegenbeispiel zur dauernden Trennung nach Wortwechsel aus [prefix.py](tools49/prefix.py) ist $35\to53\to5$ neben $245\to23\to35$. Der Faktor sieben kehrt zurück. Die zweite Bahn wird dabei kein Zyklus. Über den gesamten Umlauf mit der Eins als Referenz wäre die Wiederherstellung exakt das offene Problem.
