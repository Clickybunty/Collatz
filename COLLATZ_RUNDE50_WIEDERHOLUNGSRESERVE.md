# L4 · Ein Verbrauchsgesetz mit Typwechsel

Schreibe O für ungeraden, E für geraden T-Eingang. Die Besuchsmenge ist $\mathcal S=20\bmod27$. Für $r\ge4$ betrachte $O^r E^2$, beginne ungerade in dieser Menge und fordere einen ungeraden Endwert. Setze
$$A_r=3^r,\quad D_r=3^r-2^{r+2},\quad B_r=3^r-2^r,\quad P_r(x)=D_rx+B_r,\quad F_r(x)=(A_rx+B_r)/2^{r+2}.$$
Die Größen sind lokal, insbesondere steht $D_r$ hier für einen ganzzahligen Koeffizienten. Es gilt $F_r(x)-x=P_r(x)/2^{r+2}>0$ und $2^{r+2}P_r(F_r(x))=3^rP_r(x)$. Daher fallen pro Wiederholung r+2 binäre Stellen weg und r ternäre kommen hinzu. Der Rang $P_r(x)2^{v_2(P_r(x))}$ fällt um den Faktor $3^r/4^{r+2}<1$.

**Exaktheit.** Ist P durch $2^{r+2}$ teilbar, setze $q=P/2^{r+2}$. Dann $3^r(x+1)=2^r(4(x+q)+1)$. Die ersten r Schritte sind ungerade, die folgenden zwei gerade, Ziel $x+q$. Kein O-Ziel liegt wieder in der Klasse, denn ab $3\mid x+1$ ist bereits $9\mid T(x)+1$. Das Maximum ist $-1\bmod27$, sein halber Wert $13\bmod27$, sein Viertel $20\bmod27$. Die letzte Stelle ist genau dann ungerade, wenn die verbleibende Bewertung mindestens eins beträgt. Induktion liefert genau $\lfloor(v_2(P_r(x))-1)/(r+2)\rfloor$ vollständige Wiederholungen mit ungeradem Endpunkt. [jump und many](formal/lean/CollatzFormal/Gate50.lean) arbeiten mit der tatsächlichen Kurzabbildung.

## Was an einem Wechsel erhalten bleibt

**Neue Folgerung.** Bei zwei aufeinanderfolgenden Blöcken verschiedener Typen r und s mit Schnitt y gilt
$$v_2(P_r(y))=\min(r,s),\qquad v_3(P_s(y))=1+\min(r,s).$$
Denn [switchLaw](formal/lean/CollatzFormal/Gate50.lean) liefert
$$D_sP_r(y)-D_rP_s(y)=3(2^r3^s-2^s3^r).$$
Die Primzahlbewertungen der rechten Seite sind bei verschiedenen Typen exakt die beiden angegebenen Werte. Die D sind zu sechs teilerfremd. Bei zwei ist $v_2(P_s(y))\ge s+3$. Bei drei ist $v_3(P_r(y))\ge r+3$ durch den eben beendeten Block und $27\mid P_r(x)$ am S-Start. Die jeweils kleinere Bewertung ist daher erzwungen. Auch $v_3(4y+1)=r+1$ identifiziert den früheren Typ, weil $v_3(x+1)=1$.

Für einen Lauf aus j gleichen r-Blöcken zwischen den anderen Typen l und s sind am ersten Eingang genau $j(r+2)+\min(r,s)$ Zweierstellen und $1+\min(l,r)$ Dreierstellen in $P_r$ gebunden. Weil $P_r$ positiv ist, folgt
$$D_r x+B_r\ge 2^{j(r+2)+\min(r,s)}3^{1+\min(l,r)}.$$
Das ist eine gemeinsame Höhenschranke für jede solche innere Serie, auch in nichtperiodischen Wörtern. Die rechte Seite kann nicht über überlappende Serien als unabhängige Last addiert werden.

Für beliebige Wechsel am Schnitt y definiere den Umbuchungsbetrag $J=v_2(P_s(y))-v_2(P_r(y))$. Entlang der Blockfolge ist die Endreserve gleich der Anfangsreserve abzüglich aller r+2 und zuzüglich der J, wenn am Ende der letzte Typ beibehalten wird. Am echten Wechsel ist $J\ge s+3-\min(r,s)$. Es gibt keine uniforme obere Grenze allein aus l,r,s. Jeder beliebig lange folgende s-Lauf ist als endliches Paritätswort mit einem vorgegebenen r-Vorgänger und S-Start durch CRT möglich. Diese Übertragung verhindert den Schluss, die Reserve werde global nur verbraucht.

**Weitere Grenze.** Ein schließlich periodisches unendliches Wort dieser expandierenden Blöcke kann kein natürlicher Start realisieren. Ein wiederholtes Gesamtwort wirkt als $(a x+b)/2^m$ mit a ungerade größer als $2^m$ und b positiv. Jede Kopie senkt die Bewertung von $(a-2^m)x+b$ um m. Der positive Anfangswert hat endliche Bewertung. Das Argument gilt auch für periodische Wechsel, etwa 4,5,4,5. Eine Flucht mit nichtperiodischen Wechseln bleibt hier offen.
