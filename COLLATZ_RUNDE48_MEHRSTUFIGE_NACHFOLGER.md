# P4 · Die erste mögliche Zusammenführung unter Mindesthöhe

**Mathematischer Beweis mit zwei endlichen Ganzzahlprüfungen.** Sei $N\ge4\,000\,000$. Auf den ungeraden Starts in $[N,21N/20]$, deren U-Bahn bis einschließlich d nicht unter N fällt, ist $U^d$ für $0\le d\le20$ injektiv. Die Schranke ist gleichmäßig scharf, sogar für dreierfreie Starts. Bei d=21 bleiben genau drei mögliche Paare von Präfixen der Länge 20. Bei jeder solchen Zusammenführung ist eine der beiden Bahnen bei Schritt 17 ein erhöhter virtueller Treffer. Das ist eine Aussage über **offene** Wege. Im wirklichen Zyklus sind sämtliche Potenzen auf der Periode ohnehin injektiv.

## Reduktion

Für lokale Präfixe $S_0=B_0=0$, $S_{j+1}=S_j+a_j$, $B_{j+1}=3B_j+2^{S_j}$ gilt $2^{S_j}x_j=3^jx+B_j$. Setze $R=3+1/4000000$. Dann
$$2^{S_j}\le(21/20)R^j,\qquad
3^jx\le2^{S_j}x_j\le R^jx.$$
Bei gemeinsamem Ziel nach d Schritten ist das Verhältnis der beiden skalierten Enden eine Zweierpotenz zwischen $1/F$ und F mit $F=(21/20)(R/3)^d<2$ für $d\le21$. Also sind beide Endexponenten gleich. Somit
$$3^d(y-x)=B_d(x)-B_d(y).$$
Gleiche Präfixe bis d−1 geben dasselbe B und daher denselben Start. Nur verschiedene Präfixe mit gleichem Rest modulo $3^d$ kommen in Frage. Die letzte Tiefe geht in B nicht ein.

## Vollständigkeit der Rechnung

[depth.py](tools48/depth.py) berechnet für j bis 21 die größten ganzen $m_j$ mit $2^{m_j}\le(21/20)R^j$. Sie stimmen hier mit den entsprechenden Werten für 3 überein. Alle streng wachsenden $0=S_0<S_1<\cdots<S_{d-1}$ mit $S_j\le m_j$ werden erfasst. Kein Test der zu beweisenden Nichtzusammenführung fließt ein. Vorwärts speichert man die B-Werte gruppiert nach letzter Summe, fügt jede zulässige neue Summe an und sortiert die Reste. Bei d=20 sind es 6 561 583 Präfixe ohne Kollision. Bei 21 sind es 14 409 661 mit drei Doppeltreffern. Die zweite Rechnung konstruiert ab dem letzten Exponenten rückwärts, sortiert die ganzen B und sucht gerade Vielfache von $3^{21}$ als Differenz. B ist ungerade. Kein B kommt doppelt vor. Die Rechnungen bleiben unter $21d3^d<2^{63}$ durch Summation der Präfixschranken. Die zweite Prüfung kontrolliert auch alle kürzeren Tiefen, denn eine frühere Kollision könnte man mit identischen weiteren Präfixsummen ab $S_d=\max(S_{d-1},S'_{d-1})+1$ verlängern. Das ist zulässig, weil $m_{j+1}\ge m_j+1$. Die drei Endpaare haben aber verschiedene $S_{20}$. Vollständige [Daten](research/round48/depth.json).

|B am größeren Start|B am kleineren Start|Summen nach 17|Summen nach 20|
|---:|---:|---|---|
|10999214771|52840627583|21 und 27|27 und 31|
|11180613299|53022026111|21 und 27|27 und 31|
|11407361459|53248774271|21 und 27|27 und 31|

Alle Startdifferenzen sind vier. Die Präfixe lassen sich aus einem B durch Wahl der Klasse $3^{21}x+B\equiv0\bmod 2^{33}$ rekonstruieren. Jede ausgewiesene Folge wird durch Wiedereinsetzen geprüft. Die Eindeutigkeit folgt auch aus der strikten Sortierung der ungekürzten B.

Beim kleineren Start x ist $U^{17}(x)\ge N$. Beim größeren Start x+4 ist $U^{17}(x+4)/64$ strikt größer als $U^{17}(x)$, denn für die drei Paare ist $4\cdot3^{17}+B_{17}(x+4)-B_{17}(x)>0$ (Kontrolle im Skript). Beide reduzierten Werte liegen höchstens bei $(21/20)N R^{17}/2^{27}<21N/20$. Folglich ist die Stufe am größeren Start nach 17 genau sechs. Insbesondere bleibt $U^{21}$ auf Wegen ohne erhöhte virtuelle Treffer injektiv. Diese Zusatzbeobachtung setzt den positiven Differenzvergleich voraus.

## Scharfer Zeuge

Für $N=1840000003$ liefern 1927118587 und 1927118591 erstmals bei Schritt 21 den Wert 2346739771. Alle Zwischenwerte bleiben über N, alle 43 verschiedenen Werte bis zur Vereinigung sind ungerade und dreierfrei. Addition von $3\cdot2^{34}t$ an beide Starts und $3\cdot2^{34}t$ an N erhält für $t\ge0$ nicht automatisch die Mindesthöhe, weil eine Zwischensteigung unter eins liegt. Eine sichere unendliche Familie erhält man stattdessen durch Skalieren der beiden Starts um additive Vielfache ihrer Wortmaske und angepasste N wie im folgenden Absatz.

Setze $x_t=x+3\cdot2^{34}t$ und wähle $N_t$ als kleinste Zahl $\equiv N\bmod12$ mit $N_t\ge20(x_t+4)/21$. Für genügend große t gilt $N_t/x_t\to20/21$. Jeder Präfix hat $2^{S_j}/3^j<21/20$, und die Verschiebung erhält beide Tiefenwörter sowie die Startreste modulo drei. Somit bleiben alle Werte ab hinreichend großem t über der Schranke. Das sind unendlich viele simultan unmögliche **Paare offener Bahnen**, schon durch zyklische Injektivität ausgeschlossen. Kein Anspruch auf eine erstmals ausgeschlossene globale Zyklusfamilie.

Ohne Mindesthöhe kann bereits d=2 genügen. Für ungerades $u\equiv2\bmod3$ setze $x=(128u-1)/3$, $y=x+14$. Dann $U(x)=u$, $U(y)=64u+21$ und $3(64u+21)+1=64(3u+1)$. Für große u ist y im selben Band. Etwa $u=29$ gibt $x=1237,y=1251$ ohne Forderung der Dreierfreiheit. Mit $u=11$ erhält man $x=469,y=483$. Für beide dreierfrei muss $x\equiv2\bmod3$ gelten, etwa $u=17$ liefert $x=725,y=739$. Auch für beliebig große Starts dieser Restklasse geht das. Diese Beispiele fallen schon nach einem Schritt unter das angenommene Minimum.
