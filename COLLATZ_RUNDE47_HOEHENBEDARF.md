# P3/P8 · Untergrenzen für hohe Quellen

Für jede verfügbare Schranke P_b≥G_b gilt U_b=max(0,⌈(k−P_b)/(b+1)⌉)≤u. Minimiere P_b aus Endrang, Dreierfreiheit, gegebenenfalls fünf Schnitten und der folgenden exakten Intervallrechnung. Maximiere U_b über b. Die beste Länge muss keine Eindeutigkeit pro Wort liefern.

Bei ganzzahligem N>1 sind im guten Fenster nur Tiefen 1 und 2 möglich, denn 3(2N−1)+1<8N. Für jedes Präfix der Länge b aktualisiere B←3B+2^S und danach S←S+a. Schneide das Startintervall mit

    2^S N ≤ 3^b X+B ≤ 2^S (2N−1).

Für das volle Wort bleibe 3^b X+B≡2^S mod 2^(S+1). Diese Klasse genügt, denn rückwärts berechnete Zwischenwerte haben nur Dreiernenner, vorwärts nur Zweiernenner und rückwärts stets ungerade Zähler. Entferne Starts durch drei. Übrig sind genau die dreierfreien ungeraden Starts mit diesem guten Fenster, auch wenn sie keinen Zyklus bilden.

tools47/check.py zählt vorwärts. tools47/replay.py berechnet unabhängig X=(M·Ende−C)/G rückwärts und fordert X≡1 oder 5 mod 6 bei ungeradem Ende. Beide ergeben für die zwei ganzzahligen Testintervalle bei b=11 genau 1968 Starts. Somit **u≥3792**. Die allgemeine Dreierformel liefert 3791. Für b=1 bis 20 stehen alle Werte in windows.json. Größere b liefern per Fensterdeckung höchstens ⌈47468/22⌉. Negative Rohwerte sind auf null zu begrenzen. Die beiden abgerundeten Minima dienen dem Größenvergleich, ihre Parität oder Restklasse wird nicht als Zyklusbehauptung verwendet.

Lokal besitzt ein Abschnitt von d Schritten mit d<k und d≥b genau d+1−b Teilfenster. Er braucht mindestens max(0,⌈(d+1−b−P_b)/(b+1)⌉) hohe Zustände inklusive Enden. Bei P_b=b+1 bleibt d−2b im Zähler. Für disjunkte Abrechnung lasse den gemeinsamen Endpunkt weg und ersetze d+1 durch d. Bei 12,17,29 und b=17 erzwingt die einfache Formel allein noch keine positive Last.
