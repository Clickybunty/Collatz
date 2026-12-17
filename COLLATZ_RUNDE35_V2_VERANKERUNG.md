# V2 · Neue Höhen vom exakten Anfang und Ende

Für die [Notation aus V1](COLLATZ_RUNDE35_V1_GRENZEN.md) seien $p=h,\ q=k-h$ und $p<j<q$. Mit $V=T_j/T_p,\ W=T_q/T_j$ gilt
$$\boxed{\max(N+2,Vx_p,x_q/(WB^{q-j}))\le x_j\le\min(Vx_pB^{j-p},x_q/W)}.$$
Zusätzlich schneiden wir mit dem alten Profil B. In einem primitiven Umlauf mit eindeutiger Minimalstelle 0 ist $x_j\ge N+2$. Jeder tatsächliche Schritt hat den positiven Faktor $(3+1/x_i)/2^{a_i}$ zwischen $3/2^{a_i}$ und $3B/2^{a_i}$. Produkte von p bis j und j bis q und Division durch positive Zahlen beweisen die beiden Richtungen. Der [Lean-Satz anchor](formal/lean/CollatzFormal/Capacity.lean) beweist beide Produktgrenzen direkt für Cycle ab beliebigem p und beliebiger Länge in nennerfreier Form. Die Mindesthöhe N+2 verlangt zusätzlich die primitive Lage im ersten Umlauf. In der unabhängigen Prüfung werden erst nach dem Schnitt die Grenzen auf ganze Werte und Klassen gerundet.

## Was die Verankerung ändert

Bei festem Abstand d vom Anfangsrand ist die vordere reale Breite $(T_{p+d}/T_p)x_p(B^d-1)$. Ihr erster Term nach Entwicklung ist $(T_{p+d}/T_p)(x_p/N)d/3$. Die alte Breite enthält dagegen den absoluten Index p+d. Das hilft bei späteren Fenstern, solange das Höhenverhältnis kontrolliert bleibt. Umgekehrt kann eine enge Hülle schon die Einzelwege vernichten. Das ist ein Ausschluss, aber kein L4-Zeuge.

Das Präfix bestimmt eine Klasse modulo $2^{S_h+1}$. Die Rückwärtsrechnung mit Suffixsumme H verlangt $2^H N=P_{\rm suf}\bmod3^h$. Bei jedem Schritt wird ein Dreierfaktor aufgelöst. Die drei Hebungen modulo $3^{h+1}$ ändern den ältesten Vorgänger um eine Einheit modulo 3 bis auf einen invertierbaren Faktor. Genau zwei erlauben Dreierfreiheit. Die übrigen rückwärtigen Zustände sind bereits Nachfolger und daher automatisch dreierfrei. Ungeradheit bleibt erhalten. Mindesthöhe und Verschiedenheit muss man zusätzlich prüfen.

Bei einer Ankeränderung Q unter festem Wort verschiebt sich der vordere homogene Wert an j um $QT_j$, der hintere um $QT_j/T_k$. Somit besteht bei $T_k<1$ keine gemeinsame Translationsgeschwindigkeit. Eine einzige Fortschreibung aller Boxen mit der alten L5-Formel wäre unzulässig. Der [Familienbeweis](COLLATZ_RUNDE35_UEBERDECKUNG.md) macht die hintere Hülle im gewählten Fenster ausdrücklich unwirksam. Die numerischen V7-Zertifikate verwenden dagegen beide Hüllen. Die beiden Methoden sind getrennt zu bewerten.

## Freiheit der Zwischenstücke

Die Multiplikation der Faktoren über eine Lücke benötigt nur die Summe der Tiefen und die Anzahl der Schritte. Die Offsetpolynome des Mittelstücks werden nicht ausgewertet. Für jedes Wort gibt das Feld free der [Zertifikate](research/round35/certificates.json) in jeder Lücke zwei verschiedene zulässige Belegungen derselben lokalen Kante an, sogar mit exakter Kante. Die Punkte liegen außerhalb der acht Reserveschritte und außerhalb des Fensterkontexts. Das ist lokale Mehrdeutigkeit in den angegebenen Hüllen. Eine vollständige exakte Bahn wäre ab N deterministisch. Weder die unabhängigen D03-Zeugen noch die beiden freien Kanten werden als gemeinsam exakter Lückenweg ausgegeben.
