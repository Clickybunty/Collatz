# K6 · Welche Nahtwerte global scheitern

**Alle vier neuen Wörter lassen jeden ihrer Nahtwerte in einer injektiven Zuordnung zu. Kein Wert erreicht das notwendige Produkt.** Das gilt sogar ohne Fixierung der Naht. Die Preisprüfung entscheidet alle 15 alten Datensätze mit durchgehend nichtleeren Listen ebenfalls. Die 15 umfassen Vorstufen und Wiederholungen, darunter alle sieben Hauptbeispiele. Eine alte Datei hat schon leere Stellen.

## Allgemeine rationale Schlussregel

Für Stellen $i<k$, zyklischen Vorgänger und injektive Zuordnung $x_i\in X_i$ setze
$$d_i(x)=1+(3-2^{a_{i-1}})x,\qquad r(x)=(3x+1)/(3x),\quad \rho=2^A/3^k.$$
Aus Summation und Multiplikation der tatsächlichen Schritte folgen $\sum d_i(x_i)=C-F=0$ und $\prod r(x_i)=\rho$. Für ganze p,q und rationales $B>1$ muss daher
$$\prod_i B^{p d_i(x_i)}r(x_i)^q=\rho^q$$
gelten. Wähle $U_i>0$ und $V_s\ge1$ rational mit $B^{p d_i(s)}r(s)^q\le U_i V_s$ für alle zulässigen Kanten. Multiplikation und Injektivität ergeben die Obergrenze $\prod U_i\prod V_s$. Liegt sie strikt unter $\rho^q$, ist der Fall ausgeschlossen. Negative Exponenten sind erlaubt. Der [Lean-Satz productDual](formal/lean/CollatzFormal/Phase.lean) prüft den Zuordnungsschritt, [cycleBudget](formal/lean/CollatzFormal/Cover36.lean) die beiden Ausgangsbilanzen.

Fixieren eines y bedeutet eine Singleton-Zeile und das Streichen von y aus den anderen Zeilen. Hat eine Positionsmenge weniger Nachbarwerte als Positionen, scheitert die Injektion. Bei Gleichheit sind alle ihre Werte für diese Gruppe reserviert. Beispiel $\{5,7\},\{5,7\},\{7,11\}$ zwingt an der letzten Stelle 11. Die Fixierung 7 lässt nur zwei Werte für drei Positionen. Im neuen Wortbestand war diese Hall-Schranke an den Nahtwerten nicht aktiv.

## Zertifikate am vollständigen Wort

Setze $l_i=\min X_i$. Für jeden der 19 [Preisdatensätze](research/round36/prices.json) sind die Minima verschieden, und alle möglichen Werte der gewählten Schnittstelle sind von den übrigen Minima verschieden. Einsetzen jedes y statt des betreffenden Minimums ist ein konstruktives Matching. Bei den vier neuen Wörtern sind sogar die neun Fensterlisten paarweise disjunkt und von sämtlichen Außenminima getrennt. Damit erweitert sich jeder lokale injektive Weg zu einer globalen injektiven Listenwahl. Keine äußere Übergangsgleichung wird dabei behauptet.

Weil r streng fällt, erreicht die injektive Minimalwahl das Produktmaximum. Die exakte Ganzzahlprüfung ist
$$\prod_i(3l_i+1)<2^A\prod_i l_i.$$
Für alle 19 Datensätze gilt das strikte Zeichen. In der Datei sind num und den die beiden Produkte ohne Zweierfaktor. Das ist ein Preiszertifikat mit $p=0,q=1,U_i=r(l_i),V_s=1$. Es dominiert auch sämtliche Einschränkungen durch zusätzliche Reservierungen. Die erneute Einzeloptimierung nach Fixierung würde nur $r(l_j)$ durch $r(y)$ ersetzen. Somit fallen bei den vier Nahtwörtern sämtliche 35, 43, 177 und 137 Werte aus, einschließlich der vier, einen, vier und zwei vollständig verbundenen positiven Werte.

Für 33019, 73855 und 66943 war in Runde 35 sogar globale additive Gleichheit auf den Listen mit lokal positivem Fenster möglich. Die neue Produktrechnung schließt auch diese Belegungen aus. Der unabhängige Zusatznutzen liegt im Vergleich zur reinen additiven Optimierung. Das Produkt selbst war bereits eine bekannte Identität. Die [Extremwerte der additiven Kosten](COLLATZ_RUNDE35_V4_KOMPENSATION.md) bleiben gültig.

Für jedes der 392 möglichen y der vier neuen Wörter wurden außerdem die vier Extremwerte der additiven Kosten neu geprüft. Das Feld affine enthält je zwei ganze Koeffizienten für den maximalen variablen Teil als Funktion von y. Für negF ist der Wert $-F_{\min}-306$, für C direkt $C_{\max}$, für negD und D sind es $306-D_{\min}$ und $D_{\max}-306$. Die jeweils kostenbesten Endpunkte der übrigen 305 Listen sind paarweise verschieden und vermeiden y, also sind die Optima scharf. Bei jeder Fixierung gelten $F_{\min}\le C_{\max}$ und $D_{\min}<0<D_{\max}$. Eine tatsächlich erreichbare additive Null ist daraus nicht ableitbar.

## Gemischtes Zertifikat nach bestandenen getrennten Intervalltests

Im eingeschränkten gerichteten Listenmodell $w=11123$, $x=(11,59,47,65,y)$, $y\in\{13,253\}$ sind die Werte ungerade, dreierfrei, injektiv, in passenden Klassen und über dem Minimum. Die beiden Werte von D sind 108 und −132. Das normierte Produkt $R=\prod r/\rho$ hat Abweichungen $108720/5155007$ und $-313554/100324367$ von eins. Beide getrennten Extremalintervalle umfassen also ihr Ziel.

Mit $p=1,q=-1,B=5176/5175$ gilt für beide Möglichkeiten $B^D/R<1$. Das ist exakt durch Kreuzmultiplikation überprüft. Da nur eine Stelle variabel ist, genügt pro Zeile das Maximum ihrer Kosten, mit allen Wertpreisen eins. Dies zeigt eine echte gemischte Trennung gegenüber den getrennten Intervalltests. Die diskrete additive Menge selbst enthält schon keine Null. Es ist kein V2-Worttreffer mit allen Kontrollfiltern.

[Erzeugung](kapazitaet_runde36.py) · [separate Prüfung](pruefe_runde36.py). Alle Preisentscheidungen verwenden ganze Zahlen oder rationale Potenzen. Ein Optimierungsmisserfolg wäre kein Beweis der Verträglichkeit. Bei den vollständigen Wörtern wurde keine nur gemischt erkennbare Trennung gefunden, weil der reine Produkttest bereits ausreicht.
