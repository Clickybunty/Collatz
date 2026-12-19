# Die fünf Grundregeln für N>1

* A. N=2k, k≥1. T(N)=k<N.
* B. N=4k+1, k≥1. Über 12k+4 und 6k+2 folgt 3k+1<N. Die beiden Halbierungen sind zulässig, weitere sind möglich.
* C. Ungerades N≡2 modulo 3. z=(2N−1)/3 ist positiv, ganz, ungerade und kleiner. 3z+1=2N beweist die exakte Tiefe eins.
* D. Ungerades N≡4 modulo 9. x=(4N−1)/3 und z=(8N−5)/9 sind positive ungerade ganze Zahlen. 3z+1=2x und 3x+1=4N liefern die Tiefen 1,2. z<N, obwohl x>N.
* E. Für k≥0 ist 16k+3 ungerade. Der klassische Weg lautet

      16k+3 → 48k+10 → 24k+5 → 72k+16 → 36k+8 → 18k+4 → 9k+2.

  Die zweite ungerade Quelle ist 24k+5. Die nächsten drei Quellen sind gerade. Die Differenz zum Start beträgt 7k+1. Bei geradem k ist das Ende noch gerade. Man darf dann weiter halbieren, aber die zweite U-Tiefe ist in diesem Fall größer als drei. Bei k=0 endet der gezeigte Weg bei 2.

[Lean](formal/lean/CollatzFormal/Elimination43.lean) beweist die Abstiege und kombiniert sie mit smaller1 und smaller2 aus Runde 42 zu eliminate. Für N=1 greift die Induktionsbasis. In den periodischen Tabellen ist die Klasse 1 daher auf dem Bereich N>1 zu lesen. Für 0 gibt es keine positive Startbehauptung.

Die [allgemeine Erzeugung](COLLATZ_RUNDE43_EINMUENDUNG.md) erfasst zusätzliche Familien ohne Änderung der Induktionsannahme.
