# P1 · Welche Eigenschaft müsste man übertragen?

Für positive Zahlen halbiert T gerade Eingaben und sendet ungerade auf $3x+1$. U fasst ab einer ungeraden Quelle alle anschließenden Halbierungen zusammen. Jeder positive T-Umlauf enthält eine ungerade Zahl, da reines Halbieren strikt fällt. Seine ungeraden Glieder bilden einen U-Umlauf mit demselben Minimum. Umgekehrt expandiert jede U-Kante eindeutig. Die primitive T-Länge beträgt $k+A$.

|Kategorie|Eigenschaft und Begründung|
|---|---|
|A, eindeutig|$U(x)=x$ liefert $(2^a-3)x=1$, also $x=1,a=2$. Auch $s=1$, $+1=+x$ und die Gleichheit $3x+1=4x$ kennzeichnen 1. T selbst hat keinen positiven Fixpunkt.|
|B, lokal|Tiefe zwei kommt auch bei 9 vor. Phase null und $P=1$ gelten an jedem als Minimum gewählten Anfang.|
|C, abschnittsweise|Die Marken $4N,2N,N$ kommen etwa hinter 9 mit $N=7$ vor. Der zugehörige Dreischritt beginnt bei 9.|
|D, notwendig|Minimum, vollständige Produktschließung, ganzzahlige Gesamtwindung, Rückkehr zur Anfangsphase und zum relativen Wert 1. Ein Minimum N braucht einen Vorgänger mit Tiefe mindestens zwei, sonst wäre er kleiner als N. Daher werden die letzten beiden klassischen Halbierungen tatsächlich durchlaufen.|
|E, offene Übertragung|Jede Periode enthält einen U-Fixpunkt. Wegen Determinismus würde dies jede primitive Periode auf Länge eins festlegen.|

Die Eigenschaft A als D auszugeben wäre genau die zu beweisende Behauptung. Bei 1 ist die logarithmische Zusatzphase $\log_2(4/3)$ maximal und ergänzt $\log_2 3$ zu zwei. Allgemein muss erst die Summe ganzzahlig schließen.
