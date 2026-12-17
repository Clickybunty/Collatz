# K3 · Zwei Fehler, eine unvereinbare Gitterbelegung

Für ganzzahlige $Az=Bt+p,\ z=r+Hq$ schreibe $v=Ar-p$ und $M=[B,-AH]$. Jedes zulässige v gehört zum Spaltengitter von M. Für eine ganze Zeile $\lambda$ mit $\lambda M\equiv0\bmod m$ muss $\lambda v\equiv0\bmod m$ gelten. [dual](formal/lean/CollatzFormal/Inner.lean) beweist dies für beliebige endliche Indexmengen mit der zusammengesetzten Matrix. Ein Gitter, das die Zustände nur von außen umfasst, liefert eine notwendige Bedingung.

## Konkreter Konflikt, Stufe 2 für die Zeilenprojektion

Im B-Profil bei N=4991 betrachte die echten Teilwege [25,30) und [40,47). Das erste Teilwort ist 11212, das zweite 1121112. Identifiziere die Fehler auf allen verwendeten Einsen mit e und auf allen Zweien mit f. Dazu genügen Transportkanten zwischen aufeinanderfolgenden verwendeten Stellen derselben Tiefe, auch über die Lücke. Die Sehnen setzen keine Gleichungen an den übersprungenen Stellen voraus. Expansion liefert

$$183e+68f=128x_{30}-243x_{25}-251,\qquad
2127e+452f=512x_{47}-2187x_{40}-2579.$$

Die Konstanten sind die Zeilensummen. Domänen aus B, Eingangsrest und exakter Ausgangstiefe nur an den **Enden** ergeben $x_{25}=7699,\ x_{30}\in\{14611,14623\},\ x_{40}\in\{13163,13175,13187\},\ x_{47}=56293$. Innere Zustände sind aus den Zeilen eliminiert. Es gelten keine zusätzlichen ganzzahligen Zwischenbedingungen in diesem Modell.

| Zeile | mögliche rechte Seiten | ganzzahliger Einzelzeuge für die erste Seite | zulässige e+f modulo 5 |
|---|---|---|---|
| 1 | −900, 636 | (4,−24) | 0,2 |
| 2 | 31956, 5712, −20532 | (52,−174) | 1,3,4 |

Beide Zeilen haben ggT eins, daher ist jede rechte Seite einzeln erreichbar. Selbst $12\mid e,\ 24\mid f$ erlaubt für die ersten Seiten die Einzelzeugen (1092,−2952) und (9996,−46968). Die modularen Linkskombinationen sind eindeutig überprüfbar. Zeile eins hat Koeffizienten (3,3), Zeile zwei (2,2) modulo 5. Zweimal die erste minus dreimal die zweite eliminiert beide Unbekannten, doch keine der sechs rechten Kombinationen ist durch 5 teilbar. Lean twoRows prüft den gesamten endlichen Ausschluss bei diesen Eingangsmengen. Die Determinante −61920 ist ungleich null. **Erst Ganzzahligkeit der Fehler** trennt die gemeinsame Zeilenprojektion, da für jedes feste Endtupel ein eindeutiges rationales Paar existiert. Eine feste gemeinsame Lösung hätte Dimension null. Einzeln hat jede Zeile einen unendlichen ganzzahligen Parameter.

Dies ist keine K1-Verletzung. Kein rechter Wert ist null. Bei exakten Einzelschritten wären die Wege schon separat unmöglich. Die signierten Einzelzeugen sind keine Collatz-Bahnen. Der Gewinn bezieht sich allein auf die gelockerte Matrix. [witnesses.json](research/round33/witnesses.json) enthält zusätzliche Fälle für die anderen drei Anker, darunter 2687 mit Modul 7. Keine Behauptung, dass beliebige Altprüfungen diese Zeilen zulassen.

## Wann die Methode vollständig ist

Bei unbeschränkten ganzzahligen Variablen bestimmt eine Smith-Form $UMV=\operatorname{diag}(s_1,\ldots,s_d,0,\ldots)$ mit unimodularen U,V die Mitgliedschaft. Die ersten d Koordinaten von Uv müssen durch die zugehörigen positiven Invarianten teilbar sein, weitere Koordinaten null. Bei Verletzung liefert die entsprechende Zeile von U einen Zeugen modulo $s_i$ bzw. bei einer Nullzeile modulo einer Zahl größer als der absolute Nichtnullwert. Also sind **alle** ganzzahligen modularen Linkstests gemeinsam vollständig für das unbeschränkte Bildgitter. Bei erfüllter Mitgliedschaft kann keiner trennen. Eine endliche Modulliste hat diese Vollständigkeit nicht. Schon $4t=2$ entgeht einem reinen Primtest modulo 2.

Im Beispiel sind die Determinantenteiler 1 und 61920, somit die Smith-Invarianten ebenfalls 1 und 61920. Die Primfaktoren sind $2^5\cdot3^2\cdot5\cdot43$. Die Spalten-Hermiteform kann über eine Bézout-Kombination der ersten Zeile gewonnen werden. Wähle $183u+68v=1$. Die neue Basis hat Spalten $(1,2127u+452v)$ und $(0,61920)$, untere linke Komponente modulo 61920 reduzieren. Die Basisänderung mit zweiter Spalte $(68,-183)$ hat Determinante −1. Das liefert einen direkten Resttest auf die zweite Koordinate. Allgemein sind die ggT aller Minoren einer Größe die Produkte der entsprechenden ersten Smith-Invarianten. Rangverlust modulo p zeigt nur eine mögliche Trennung an, erst der rechte Vektor entscheidet.

Grenzen transformieren sich mit der Basis. Bei $0\le t\le1,\ t=2$ ist das Bildgitter ganz Z und doch die Box leer. Für beschränkte Probleme sind Schnittintervalle, Restklassen und Aufzählung der verbleibenden Punkte nötig. Bei endlich vielen Endpunkttupeln genügt ein gemeinsamer Linkstest, wenn er alle rechten Werte trennt. Andernfalls kann jeder Fall einen eigenen Test brauchen. Kein Erfolg einer kurzen Suchliste beweist dann Unmöglichkeit einer anderen Kombination.
