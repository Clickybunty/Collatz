# Zwei obere Grenzen für dieselbe Korrektur

**Papierbeweis, bedingt auf die jeweilige Rastergrenze.** Für eine primitive Zusatzperiode setze $h_i=\lfloor\log_2(x_i/N)\rfloor$, $y_i=x_i/2^{h_i}$ und $Q=\sum N(1/y_i-1/x_i)$. Hier sind y normierte ungerade Quellen, keine geraden Kettenwerte. Bezeichne mit $kD_0$ jede unabhängig gültige obere Schranke für $\sum N/y_i$, etwa aus dem [R49-Test](COLLATZ_RUNDE49_ZENTRALE_AUSSCHLUSSFORMEL.md), und mit L eine gemeinsam gültige Untergrenze für Q. Aus der strengen Konkavität von ln und den verschiedenen Quellen bei k>1 folgt
$$3Nk(\exp(K/k)-1)+L<kD_0,\qquad K=A\ln2-k\ln3.$$
Denn $\exp(K/k)$ ist das geometrische Mittel der $1+1/(3x_i)$ und strikt kleiner als ihr arithmetisches Mittel. Der linke Ausdruck gewinnt gegenüber $3NK+L$ mehr als $3NK^2/(2k)$ für K>0. Dies ist ein strenger Vergleich derselben Eingabedaten. Eine Verschiebung einer ganzzahligen Periodengrenze wurde damit nicht nachgewiesen. Ohne transzendente Rundung prüft man
$$2^A N^k < (3N+D_0-L/k)^k$$
bei positiver Basis, sonst sofortiger Ausschluss. Für festes L folgt $N<(D_0-L/k)/(3(\exp(K/k)-1))$. Bei N-abhängigem L bleibt es ein impliziter Test.

## L5 · Gleichzeitige Reservierung

Zu jeder U-Kante mit Ziel z gehören genau die geraden T-Quellen $2^jz$ für $1\le j<a$. Verschiedene Paare aus ungeradem Ziel und j liefern verschiedene Werte durch eindeutige Zweierbewertung. Das gilt auch beim Umlauf über die Naht. Die Summe ihrer Korrekturen in natürlichen Logarithmen ist
$$\sum_{j=1}^{a-1}\ln((2^jz+2)/(2^jz+1))=\ln((z+1)/(z+2^{1-a})).$$
Sie ergibt über die Periode wieder K, da $2^{a-1}z+1=3(x+1)/2$. Kein zweites Budget entsteht. Die Forderung disjunkter vollständiger Ketten ist bei injektiven ungeraden Zielen redundant. Für Kandidatenlisten ordne jeder zulässigen Paarung von Position und Ziel das Maximum dieses letzten Ausdrucks über die erlaubten Tiefen zu. Ein Matching maximalen Gewichts ist eine obere Schranke für K. Konkurrenz um Ziele kann den Wert senken. Für feste Tiefen gilt die Minimumsprüfung der Höhen und Masken vor der Zuteilung. Ohne gemeinsame Kanten ist der Test nur notwendig.

Eine explizite Lockerung ohne Listen nutzt die Dreierfreiheit. Seien $z_i$ aufsteigend die ungeraden dreierfreien Zahlen ab N, und $b_i$ die absteigend sortierten Tiefen. Dann gilt
$$K\le\sum_{i=1}^k\ln((z_i+1)/(z_i+2^{1-b_i})).$$
Jeder Beitrag fällt schwach mit z. Der Mehrwert einer größeren Tiefe b gegenüber a<b ist $\ln((z+2^{1-a})/(z+2^{1-b}))$, streng fallend. Tauschen beseitigt jede falsche Reihenfolge. Diese Zuordnung dominiert die unabhängige Einsetzung N in jeder Kette und den Ansatz h identischer Quellen 2N. Der Vergleich mit dem ungeraden Raster erfolgt durch Minimum der oberen Grenzen. Bei nur einem nichtleeren Kettenziel kann der reine Zuordnungsgewinn verschwinden. Im Kontrollfall 7 brachte die Randkettenprüfung keinen weiteren Ausschluss.
## Strikter Gewinn bei denselben Eingabedaten für unendlich viele Restprobleme

Setze $N=47+2916j$, $x=791+49152j$ für ganzzahliges $j\ge0$, t=5, s=12. Dann R=299. Die Decken 5,7,8,10 aus dem Vergleich in P2 gelten unverändert, weil $x/N>16$ und die Suffixgrenzen gelten. Die gemeinsame Klasse modulo 72 enthält genau 227,731,875,1451. Das belegt die vollständige Enumeration bei j=0, die Liste ist unabhängig von j.

Wir zeigen, dass der Filter F aus P2 immer beide Seiten zulässt. Die erste Tiefe ist eins mit $u=1187+73728j$. Für die Wörter (1,1,1,2,7) und (1,1,2,5,3) mit Offsets 227 und 731 sind die letzten Vorgänger $y=2005+124416j$ beziehungsweise $125+7776j$. Die vier Randstellen sind jeweils verschieden, mit korrekten Tiefen, dreierfrei und über der erforderlichen Untergrenze außer dem Ziel N. Setze $D=27(u+1)=32076+1990656j$. Der für die drei mittleren Kanten benötigte Korrekturfaktor ist $2^{12-1-a_4}(y+1)/D$, also $1+20/D$ beziehungsweise $1+180/D$ (Index ab null).

F vergibt die freien geraden Quellen ab 2N ohne Bindung an das entsprechende ungerade Ziel. Im ersten Fall reicht die freie Quelle $2N+4$ mit $1+1/(2N+5)>1+20/D$. Im zweiten Fall gibt es fünf freie Quellen $2N+i$ für i=4,6,10,12,16, alle dreierfrei und unter 4N. Ihr Produkt ist mindestens $1+5/(2N+17)>1+180/D$. Beide Vergleiche folgen durch Einsetzen der linearen Terme.

**Die Zuordnung ändert das Urteil.** Für 227 ist die einzige mittlere gerade Quelle zwingend 2y. Ihr Faktor ist $1+1/(2y+1)<1+20/D$, denn $20(2y+1)>D$ für alle j. Der einzige Betrag unterhalb 299 entfällt. Selbst wenn alle übrigen bestehen, ist das neue Minimum mindestens 731 und die Distanz mindestens 432, sofern die Liste nicht leer ist. Die frühere Intervallentscheidung war offen. [chains.py](tools50/chains.py) prüft die vollständige sortierte Zuteilung bei [fünf Größen](research/round50/chains.json). Bei j=0 scheitert der Faktor 8024/8019 an 4012/4011.

Dies ist eine strikte Verbesserung der Intervallentscheidung mit denselben vorgegebenen Wörtern und Rändern. Die vollständige diskrete Liste schließt 299 schon vorher aus. Bei nur einer freien Quelle ist ihre Zuordnung sogar eine exakte Prüfung des verbleibenden Kettenfaktors. Weder ein neuer Ausschluss gegenüber der vollständigen Vorwärtsiteration noch ein erzwungener Periodenhalbweg folgt daraus.
