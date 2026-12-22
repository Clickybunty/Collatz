# V01 · Zwingende letzte Strecke

Sei N>1 das Minimum eines primitiven Umlaufs. Ein U-Fixpunkt >1 ist unmöglich. Daher gibt es einen verschiedenen ungeraden Vorgänger y>N. Mit a=v₂(3y+1) gilt 3y+1=2^a N. Bei a=1 wäre y=(2N−1)/3<N. Somit a≥2 und die vollständige T-Strecke lautet

    y → 2^a N → 2^(a−1)N → … → 4N → 2N → N.

Bei a=2 beginnt der gerade Teil direkt bei 4N. Revision.lastDepth, fall und four prüfen den algebraischen Kern. Für S beginnt die Strecke bei 2^(a−1)N, so dass bei a=2 die 4N-Stelle übersprungen wird. Weil der ungerade Kern jeder eingefügten Zweierkette ihr Ziel ist und N im primitiven Umlauf eindeutig ist, gibt es dann auch keinen anderen S-Besuch von 4N. U enthält weder 4N noch 2N.

**Zulässigkeit einer Einzelkante.** Notwendig sind a gerade bei N≡1 mod 3, ungerade bei Rest 2. Zu streichen ist jeweils die eine Klasse modulo sechs aus der mittleren Spalte der Dreiertabelle, denn dort ist y dreierteilbar. Die übrigen a≥2 liefern genau die dreierfreien positiven ungeraden Kandidaten y>N. Für a=2,3,4,5 ergeben sich lokal 4N,8N,16N,32N. Beispiele (N,a,y) sind (19,2,25), (11,3,29), (7,4,37) und (11,5,117). Beim letzten Tripel ist 117 durch drei teilbar, weshalb es nur ein Gebietsbeispiel ist. Als dreierfreies Beispiel für a=5 dient (23,5,245). Keines bezeugt eine ganze Periode. Höhere Tiefen sind durch diese lokale Prüfung allein nicht begrenzt. Für feste k,A muss a≤A−k+1 sein und bei ungeradem Maximum Hₒ gilt 2^a N≤3Hₒ+1.

**Folgen.** H=3Hₒ+1≥4N, da alle geraden Werte aus Halbierungsketten kommen. Der Vorgänger von N im Zyklus ist 2N, jener von 2N ist 4N. Eine weitere ungerade Vorgängerkante zu 2N wäre nur bei Rest zwei von N möglich und dann zu klein. Der zyklische Vorgänger von 4N ist entweder y bei a=2 oder 8N bei a>2. Bei a=2 ist y−N=(N−1)/3 positiv und gerade. Jede längere Kette enthält alle Zwischenstufen. Die Paare N,2N,4N besitzen gemeinsamen ggT N. Diese Aussagen folgen aus derselben Kette und dürfen nicht als drei unabhängige Kosten abgezogen werden.

**Textabgleich.** R26 ASYMMETRIEFORMEL Zeilen 3–20 zählt mit Y_k bereits die nächste Verdreifachung. R32 P6_ERSTWIEDERHERSTELLUNG Zeile 29 unterscheidet den direkten Fall korrekt. R44 T13/T14 betreffen den klassischen Umlauf. R47 ABSCHLUSS Nr. 8 behandelt höhere Schalen ungerader Quellen. Ein fehlender Zwang für eine solche Schale widerlegt die gerade Rückkehrstelle nicht. In R51 RUECKKEHRTIEFEN ist der letzte Exponent b, der vorletzte a. Die letzte ungerade Quelle kann nie N selbst sein, denn 4N−(3N+1)=N−1>0.
