# Mehrere Sonderstellen und drei feste Dreierbewertungen

**Papierzusatz zu Runde 45, außerhalb des Lean-Satzes.** Die Abstände lassen sich gegenüber der ersten Abschätzung noch verkürzen. Zwei Einser zwischen Zweiern genügen.

Wähle ein beliebiges endliches Tiefenwort aus 1 und 2, beginnend mit 1, mit mindestens zwei Einsen zwischen je zwei Zweien. Seine Länge sei I. Für a aus {1,3,9} und R≥0 wähle n mit genau diesem Präfix, n≡a modulo 3^max(R,1+v₃(a)) und n−a≥a·3^R. Dann gibt es keinen Zeugen im Fenster (I,R).

**Existenz.** Das leere Wort bestimmt die ungerade Klasse mod 2. Ist ein Suffix ab y eine ungerade Klasse mod 2^s, dann bestimmt 3x+1≡2^d y mod 2^(s+d) genau eine ungerade Klasse mit Tiefe d und passendem Bild. Rückwärtsinduktion und CRT liefern eine Progression. Um u≥2 vorzugeben, verlange die erste Zwei an Position u und verlängere bei Bedarf über I hinaus. Der Anfangslauf bestimmt u exakt. Für u=1 gilt dagegen bereits U(n)≤(3n+1)/4<n bei n>1. Die drei Anker erzwingen r=0,1,2.

**Intervall.** Jedes Präfix hat mindestens so viele Einsen wie Zweien. Je Paar ist der homogene Faktor 9/8, der additive Beitrag ist positiv, also x_j≥n. Benutze e und M aus der Rekonstruktion. Rückwärts an einer Eins bleibt e<3 erhalten, denn e'≤(2e+1)/3. Direkt vor dem Rücklesen einer Zwei gilt sogar e<2. Für die erste rückwärts gelesene Zwei folgt dies aus dem Anfangsfehler null und den Einsern, für jede weitere aus mindestens zwei Anwendungen von t↦(2t+1)/3 auf t<3, also einem Ergebnis <17/9. Für M=1 erzwingt die gerade Differenz zweier ungerader Werte dann e=0. Der Modulo-3-Test verhindert M'<1. Nach der Zwei ist e'<(4·2+1)/3=3. Das beweist die Invariante ohne Beschränkung der Anzahl der Zweien.

Bei b<i folgt z≥n. Sonst X=U^c(z)=M(n−a)+h, aM≤h<(a+3)M. **Bei M=1 ist h=a.** Für i=0 ist dies unmittelbar. Sonst ist der letzte paarweise Rückschritt über die erste Eins erfolgt. Seine Ausgangsskala muss ebenfalls 1 und p=2 gewesen sein. Daher ist der Endfehler 2e/3<2 und gerade, also null.

**Kleine Kopien.** Bei c=0 ist X=z≥n. Für c>0 kopiere wie im Grundbeweis mit D=M(n−a). Die Teilbarkeit reicht für alle c Schritte, Positivität und Parität bleiben erhalten. Am Ende gilt mit H als Summe der c Tiefen

    z=z₀+λ(n−a),  U^c(z₀)=h,  λ=M2^H/3^c,  0<z₀<(a+3)λ.

Das letzte < folgt aus den positiven subtrahierten Einsen. Bei λ>1 gilt λ−1≥3^(−R), somit z≥n. Gleichheit λ=1 scheitert an c>0. Bei λ<1 ist z₀ ungerade und <a+3.

* a=1 lässt 1 und 3. Ab 1 ist λ=M(4/3)^c. Ab 3 verläuft die Bahn 3→5→1, mit Faktoren 2/3 und 16/3 für die Rückskala. Für c≥2 ist λ>1. Für c=1 und λ<1 wäre M=1, also h=1 statt 5.
* a=3 lässt 1,3,5. Bei M=1 kann h=3 kein Bild sein. Bei M≥2 müsste h≥6 sein. Die drei Bahnen bleiben bei höchstens 5.
* a=9 lässt 1,3,5,7,9,11. Bei M=1 ist h=9 unmöglich. Bei M≥2 wäre h≥18. Zusätzlich zu den obigen Bahnen genügen 9→7→11→17→13→5, also höchstens 17.

Das schließt alle Fälle. Der Test tools45/multiple.py vergleicht direkt alle kleineren ungeraden Quellen für 93, 30 und 10 passende Starts mit mindestens zwei Zweien. Das Protokoll multiple.json enthält je Anker die Anzahl und ein Beispiel mit n,I,R, Positionen und Bahn. Die Rechnungen sind keine Beweisprämisse.

## Reichweite und Grenzen

1. Beliebige feste Restinformationen als Eingabedaten sind endlichwertig. Maxima der Fenster bei festem (u,r) genügen für die Widerlegung. Eine einzelne vorgeschriebene Klasse lässt sich genau dann an die Konstruktion anschließen, wenn ihr Rest und der konstruierte Rest modulo ggT übereinstimmen. Etwa n≡1 mod 4 verhindert die Familie. Zu 6 teilerfremde Moduln sind frei.
2. Auch beliebig viele, vorher festgelegte exakte U-Tiefen reichen nicht. Wähle als gemeinsamen Anfang ein Präfix eines unendlichen zulässigen Wortes, berechne die Grenzen darauf und verlängere über diese Grenzen hinaus. Das Argument trägt sogar für die Längen der ersten k vollständigen Einserläufe samt nachfolgenden Zweien, z.B. Wort (1,2) gefolgt von k Blöcken (1,1,2). Die so entstehende Hierarchie betrifft immer mehr unbeschränkte lokale Parameter. Sie beweist keine strikte Trennung der jeweiligen Verfahrensklassen.
3. Jede erfolgreiche Zeitwahl muss auf jeder solchen Familie bei wachsendem quadratischem Fenster unbeschränkt werden. Diese notwendige Eigenschaft legt keinen bestimmten minimalen Datensatz fest. Die Bitlänge ist unbeschränkt, ihre Hinlänglichkeit als konkrete berechenbare Schranke folgt nicht.
4. Bei u=2,r=0,I=R=t≥2 genügen 2^(t+2) und 3^t als Moduln für n. Damit n<4·6^t und max(i,b)>t>log₆(n/4) für jeden Zeugen. Die Vertreter wachsen unbeschränkt wegen 3^t|n−1. Es handelt sich um eine Teilfolge.
5. Klassisch sind pro U-Schritt 1+v₂(3x+1) Schritte nötig. Ein gemeinsamer gerader Wert führt durch weitere Halbierungen zum selben ungeraden Wert. Auch ein gerader kleinerer Start kann zunächst auf seinen ungeraden Kern reduziert werden, gegebenenfalls durch Fortsetzen ab dem Treffpunkt. Die Anzahl ungerader Operationen ist je Seite höchstens die ursprüngliche klassische Zeit. Klassische Grenzen A,B werden durch I=A,R=B erfasst. Eine Differenz zweier Zeiten bleibt beim Wechsel im Allgemeinen nicht erhalten.
