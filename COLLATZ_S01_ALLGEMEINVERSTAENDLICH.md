# Warum eine Division genügt

Man kann vorgeben, wie oft nach jedem Schritt „mal drei plus eins“ halbiert werden soll. Hinter einer solchen Liste steht ein einziger möglicher Startwert für eine Rückkehr. Bei positiver Potenzdifferenz ist er der Bruch B/D.

Ein Beispiel sind die Tiefen 1, 1 und 3. Man erhält 19/5, dann 31/5, dann 49/5 und wieder 19/5. Der Nenner fünf übersteht jede Verschiebung des Startpunkts. Betrachtet man nur die oberen Zahlen der Brüche, muss man jeweils fünf addieren. So ergibt 3 mal 19 plus 5 genau 62. Eine Halbierung führt zu 31.

Für das ursprüngliche Problem darf man nur eins addieren. Teilt D den Zähler B, verschwindet der Nenner schon beim ersten Kürzen. Die Rotationsgleichung garantiert dann automatisch ganze ungerade Zahlen an jeder weiteren Stelle. Ein Startwert über eins wäre ein echter zusätzlicher Zyklus.

Die offene Frage ist, ob der Rest in jedem solchen Fall mindestens eins beträgt. Bei 31 geteilt durch fünf bleibt genau eins. Andere Beispiele kommen relativ zur Größe des Nenners beliebig nahe an null. Auch mit sehr vielen Dezimalstellen kann man daraus keine allgemeine Entscheidung ableiten.

Ein Teilergebnis nutzt wiederholte Abschnitte. Sie können einen großen Mindestabstand zwischen den Startzahlen erzwingen. Wenn alle verfügbaren Plätze in einem kleineren Intervall liegen, scheidet diese Liste aus. Manche Listen lassen sich jedoch gar nicht in die dafür benötigten Abschnitte teilen.
