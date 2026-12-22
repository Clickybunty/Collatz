# P7 · Teilbarkeit, Intervallschnitt und Kettenreaktion

**Lean und Nanoda für die arithmetischen Implikationen.** Zwei ganze ungerade Kandidaten x,y haben offene Kontexte $P|aF$ und $Pa|F$. P hat p Schritte und Tiefensumme t, F hat f Schritte und Summe S. Die lokalen Nachbarn $u=(3x+1)/2^a$ und $v=(2^ay-1)/3$ sind ganz. Die Zukunft F von u und y führt zu ungeraden Zielen. Die Vergangenheit P von x und v besitzt ganze Anfänge. Es wird keine Gleichheit $u=y$ angenommen. Subtraktion der beiden F-Gleichungen liefert $2^{S+1}\mid u-y$, die von P liefert $3^p\mid x-v$. Somit
$$G=2^{a+S+1}3^{p+1}\mid\varepsilon=2^a(u-y)=3(x-v).$$
[Edge48.defect und forced](formal/lean/CollatzFormal/Edge48.lean) benutzen ganze Zahlen mit Vorzeichen. Bei identischen Fensterradien l zurück und m voraus ist $p=l-1$ und F hat $m-1$ Schritte, sofern beide Radien positiv sind.

Setze $l'=3L_i+1-2^aH_{i+1}$ und $h'=3H_i+1-2^aL_{i+1}$. Die zulässigen Vielfachen haben Indizes von $\lceil l'/G\rceil$ bis $\lfloor h'/G\rfloor$. Das Intervall liefert nur eine Obermenge.

|Fall|Folge|
|---|---|
|A leer|Keine maskenverträgliche Paarwahl|
|B nur 0|Jedes maskenverträgliche Paar erfüllt die Kante. Existenz separat prüfen.|
|C mindestens ein Index, aber 0 fehlt|Keine echte Kante. Schon der reelle Intervalltest genügt.|
|D 0 und weitere|Die Teilbarkeit allein entscheidet nicht. Exakte Paarlisten schneiden.|

Bei unabhängigen nichtleeren vollständigen Maskenlisten ist A unmöglich, weil bereits ihr kartesisches Produkt Zeugen liefert. Für $a=1,p=S=0,x=7,y=17$ ist der Defekt −12 genau −G. Die strikte Betragsschranke ist wichtig.

**Iteration.** Entferne Kandidaten ohne Nachbarunterstützung in beide Richtungen, schneide Intervalle mit affinen Bildern und Urbildern einschließlich Ganzzahlrundung, reserviere erzwungene Werte, entferne unzulässige Gleichheiten und prüfe Hall erneut. Wiederhole bis kein Wert entfällt. Endlichkeit garantiert Terminierung. Beispiel mit Tiefe eins auf zwei Kanten und Listen $\{7\},\{11,23\},\{17,35\}$. Die erste Kante bindet 11, die nächste 17. Eine äußere Reservierung von 17 schließt die ganze Familie. Für einen geschlossenen Zweig kann ein einziger Anker über die deterministischen Kanten alle Werte und damit auch den Nahttest erzwingen. Paarweise nichtleere Relationen garantieren keinen gemeinsamen Pfad, etwa $\{7\},\{11,23\},\{35\}$.

Für b Kanten gilt durch Induktion
$$3^bx_0+B_b-2^{S_b}x_b=\sum_{j<b}3^{b-1-j}2^{S_j}\varepsilon_j.$$
Der ggT der gewichteten Gitterweiten teilt die linke Seite. Engere Mengen erhält man durch endliche Summenmengen mit gemeinsamen Zwischenwerten. Bei voller Länge und Nullfehlern ist dies wieder die Fixpunktgleichung. Eine Nullsumme allein erzwingt keine einzelnen Nullfehler. Ein gemeinsamer injektiver, ganzzahliger, positiver Weg über alle Kanten einschließlich Naht mit Werten über eins wäre bereits der gesuchte Zusatzzyklus.
