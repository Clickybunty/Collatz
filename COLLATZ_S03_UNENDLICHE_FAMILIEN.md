# S03 · Eine lokale Nennergrenze für beliebige Blockfolgen

Sei x=Bᵢ/g, q=D/g für D>0. Am Anfang einer 1 im Kontext 2,1,2 bezeichne u den Vorgänger und y,z die Nachfolger auf der reduzierten Zählerskala. Dann gelten

    4x=3u+q,   2y=3x+q,   4z=3y+q.

Modulo 3 folgt x≡q. Aus 8z=9x+5q und z≡x≡1 mod 2 folgt x+5q≡0 mod 16. Zusammen ist **48 | x+5q**. Liegt x/q strikt zwischen 24 und 29, müsste ein Vielfaches von 48 strikt zwischen 29q und 34q liegen. Für q=1,5,7 sind die Intervalle (29,34), (145,170), (203,238) leer an solchen Vielfachen. Alle anderen positiven q<11 haben einen Faktor 2 oder 3. Daher q≥11.

## Wie die Höhe ohne Gesamtzähler folgt

Jeder Abschnitt mit s=2^S, r=3^L, b=B(Abschnitt), r<s induziert auf rationalen Höhen die Abbildung t↦(rt+b)/s. Dies ist ein striktes gewichtetes Mittel von t und b/(s−r). Liegen alle Blockfixpunkte in (24,29), kann das kleinste zyklische Randniveau nicht ≤24 sein, denn sein Vorgänger ist mindestens ebenso groß und der Fixpunkt strikt größer. Analog am Maximum. Ein einziger passender 2,1,2-Schnitt genügt. Die folgenden Bausteine beginnen mit 12 und enden mit 2.

Wort | b | s−r
---|---:|---:
12122 |319|13
12212 |367|13
1212122212 |161101|6487
1222222112112 |12133391|502829

Alle nichtleeren Verkettungen, auch Wiederholungen und Rotationen, erfüllen somit die Schranke. Für X und Y aus Zeile eins und zwei hat XⁿY, n≥1, in den zyklischen Abständen aufeinanderfolgender Einsen die Folge (2,3)ⁿ(3,2). Die einzige Stelle 3,3 verbietet jede kürzere Periode. Es gibt also unbeschränkt lange primitive Beispiele.

## Bezug zur Differenzmethode

Für den Schritt der Tiefe eins ist 2(Bᵢ₊₁−Bᵢ)=Bᵢ+D. Wegen x+5q≡0 mod 48 ist x+q exakt durch 4 und nicht durch 3 teilbar. Damit H/D=(x/q+1)/4. Das Intervall (25/4,30/4) enthält den zulässigen Multiplikator 7. Bei q=1 erzwingt die Kante jedoch m≡11 mod 12. Hier bringt die Kopplung einen strikten Gewinn gegenüber der Intervallschätzung allein.

Die formale Brücke ist Collatz.S03.cutFamily mit beliebigen streng wachsenden Schnitten über eine ganze Periode. Die vier konkreten lokalen Blockdaten prüft structure.py. Die Auszeichnung der unendlichen Sprache und der Primitivitätsbeweis oben sind Prosabeweise. Ältere Minimumtests können dieselben kleinen Höhen ganzzahlig ausschließen. Die quantitative Aussage über rationale Nenner ist davon zu unterscheiden.
