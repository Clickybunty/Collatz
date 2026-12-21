# P5 · Ein einziger gemeinsamer Schnittwert

Wähle ein Vorwort u von Länge r, Summe s, Offset b und ein Nachwort v von Länge f, Summe t, Offset c. Beide sind vorwärts notiert. Am Schnitt muss derselbe positive ungerade Wert y gleichzeitig

    2^s y=3^r N+b,  3^f y+c=2^t N

erfüllen. Die zulässigen Masken sind 2^s y≡b mod 3^r und 3^f y+c≡2^t mod 2^(t+1). CRT ergibt eine Klasse R modulo M=3^r·2^(t+1). In einem unabhängigen ganzzahligen Höhenfenster [L,H] ist L+((R−L) mod M) der erste mögliche Punkt. Ist er größer als H, entfällt die ganze Familie. Sonst prüfe alle Hebungen, Startgleichheit, sämtliche Zwischenhöhen, Dreierfreiheit, Injektivität und das gemeinsame Budget. Gemeinsame Wortpositionen dürfen nicht zweimal in den Summen stehen.

**Exakte Diskretheit.** Die Differenz Vorwärtswert minus Rückwärtswert ist −Δ/(2^s3^f) mit B=3^f b+2^s c und Δ=(2^(s+t)−3^(r+f))N−B. Bei zwei verschiedenen ungeraden ganzzahligen Werten ist ihr Abstand mindestens zwei. Jede Gleichheit an einem Schnitt impliziert die affine Schließung, sofern dasselbe N eingesetzt wird. Die Abweichungen verschiedener Schnitte sind skalierte Kopien. Die Ganzzahligkeit des vollständigen vorwärts realisierten Endes liefert sogar Δ∈2^(s+t+1)ℤ.

## Alle klassischen Marken

P=(2^a N−1)/3 muss ungerade sein, N<P≤M_odd. a=1 scheitert, a≥2 erfüllt die untere Höhe. Genau 2^a N mod 9 in {4,7} sichert Ganzzahligkeit und 3∤P. Für jede Einheit N mod 9 bleiben zwei Exponentenklassen modulo sechs, denn die Zweierpotenzen durchlaufen 2,4,8,7,5,1. Der Fall 1 mod 9 wäre ein dreierteilbarer Vorgänger. Zusätzlich gelten die lokale Tiefengrenze und 2^a N≤3M_odd+1, der klassischen Maximalhöhe. Alle niedrigeren Zweiermarken folgen durch Halbieren. Nur der höchste Wert dieser Kette braucht den ungeraden direkten Vorgänger.

Die Endtiefe a legt weitere Präfixe rückwärts fest, sobald N modulo höheren Dreierpotenzen bekannt ist. Beispiel eines Familienkonflikts bei a=11 und 17/27 ist jedes N mit 2^11N mod 9 in {4,7}, aber 3^17∤1024N+1. Wähle N≡8 mod 9. Dann ist 2^11N≡4, aber 1024N+1≡3 mod 9. Damit entfällt eine ganze Klasse trotz legaler letzter Kante. Der offene 17er in RUECKKEHRTIEFEN belegt exakte lokale Schnittgleichheit. Eine positive Trennung für alle vollständigen Wörter ist offen.
