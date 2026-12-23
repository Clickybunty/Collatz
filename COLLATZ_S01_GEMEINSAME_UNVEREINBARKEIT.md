# Ein Ausschluss für beliebige zyklische Folgen gleich großer Blöcke

## Satz S01-B

Zerlege ein positives Tiefenwort zyklisch in b≥2 aufeinanderfolgende Blöcke gleicher Länge l und gleicher Tiefensumme A₀. Die Blöcke dürfen beliebig viele verschiedene Typen haben. Es müssen mindestens zwei Typen vorkommen. Angenommen, irgendwo folgen zwei identische Blöcke unmittelbar aufeinander, auch über die Zyklusgrenze. Dann gilt bei D>0 mit s=2^A₀, r=3^l und Cⱼ dem jeweiligen Blockzähler

    q (max Cⱼ−min Cⱼ) ≥ 2s²,        q > 2^(l+2) s/r.

Insbesondere ist eine ganzzahlige Rückkehr ausgeschlossen. Die Bedingung lässt Blockzahl, Länge und Exponenten unbeschränkt. Es genügt eine einzige passende Zerlegung.

### Beweis

1. Wegen D=s^b−r^b>0 gilt s>r. Für die reduzierten ungeraden Zähler yⱼ an den Blockanfängen liefert L1 mit additivem q die Gleichung s yⱼ₊₁=r yⱼ+q Cⱼ. Schreibe L=min Cⱼ, H=max Cⱼ. An einem minimalen Ziel ist dessen Vorgänger mindestens so groß. Daher (s−r) min y≥qL. Entsprechend (s−r) max y≤qH. Für jede Grenze gilt also qL≤(s−r)yⱼ≤qH.
2. An den beiden identischen Blöcken seien x,y,z die drei aufeinanderfolgenden Grenzwerte. Dann s(z−y)=r(y−x). Bei y=x würde die deterministische ungerade U_q-Bahn nach l Schritten zurückkehren. Die exakten Tiefen würden von da an jeden Block identisch machen, entgegen der Annahme. Also y≠x. Aus ggT(s,r)=1 und ungeraden z,y folgt sogar 2s∣y−x, weil r ungerade ist.
3. Damit 2s²≤s|y−x|=|qC−(s−r)x|≤q(H−L). In Lean beweist pairGap die hier bereits ausreichende schwächere Schranke s² ohne Parität.
4. Eine Präfixsumme an Stelle i≤l−1 ist höchstens A₀−(l−i). Daher Cⱼ≤s Σ_{h=1}^l 3^(h−1)/2^h=s((3/2)^l−1)<sr/2^l. Einsetzen ergibt die Behauptung.

Bei h≥2 identischen aufeinanderfolgenden Blöcken gilt sogar 2s^(h−1)∣y−x durch wiederholte Differenzenbildung, also q(H−L)≥2s^h. Das Argument verwendet die volle endliche Belegung der Blockgrenzen und die lokale Teilbarkeit an verschiedenen Stellen derselben Bahn.

## Primitive unendliche Familie

X=(1,1,3), Y=(1,2,2). Für jedes m≥2 ist X^mY primitiv. Das einzige benachbarte Paar 2,2 kennzeichnet eine eindeutige Stelle. Es gilt s=32, r=27, L=19, H=23. Alle Grenzwerte liegen zwischen 19/5 und 23/5. Damit B>D. Die Schranke q≥32^m/2 schließt q=1 aus. Aus der Determinante folgt g∣20. D ist ungerade. Modulo fünf gilt s≡r≡2, also ist der Gesamtzähler kongruent 2^m(19m+23). Wenn m≡3 modulo fünf, ist das null. Dann ist g=5, sonst g=1. Für m=3 gibt es also eine echte Teilkürzung.

## Reichweite und Grenzen

Ohne Variation der Blöcke sind x=y und die Wiederholungen von (2) Gegenbeispiele. Ohne gemeinsame Summe fehlt die einheitliche Hülle. Ohne identisches Nachbarpaar bleibt ein zusätzlicher Offset in der Differenz. Für rein alternierende zwei Typen genügt die Reduktion auf zwei Blöcke. Bei drei oder mehr Typen muss das nicht gelten. Insbesondere erlaubt ggT(k,A)=1 überhaupt keine solche echte Gleichzerlegung. Dieser Restfall ist wissenschaftlich entscheidend.

Eine interpretative Grenze liegt in der Wahl des Fensters. Der alte Test einer festen Tiefe würde eine einheitliche Wiederholung voraussetzen. Hier wird für jedes vorliegende Wort nur eine nachgewiesene Zerlegung benutzt.

## Trennung von Runde 28

Für X=(1,1,3) und das jetzt einstellige Y=(2) liefert die Rechnung aus [Fehlendes Lemma](COLLATZ_S01_FEHLENDES_LEMMA.md) q≥32^m/7 für X^mY, m≥1. Genauer gilt D=4·32^m−3·27^m und 5B−19D=−14·32^m. Also teilt g die 14 und ist ungerade. Genau bei 7∣D teilt sieben auch B. Modulo sieben gilt hierfür 3^m≡−1, weil 32/27≡3 und 3/4≡−1. Die Ordnung ist sechs, folglich g=7 für m≡3 mod 6 und sonst g=1.

Wähle nun n=4t+1 mit t≥1 und m=(2^n−2)/5. Dann ist m positiv, ganz und gerade, also q=D. Die Gesamtsumme A=2^n lässt bei einer zyklischen Zerlegung in mindestens drei gleichsummige Teile nur Zweierpotenzen als Teilezahl zu, also mindestens vier Teile. Sortiert man ihre Startstellen nach der Präfixsumme in [0,A), haben sie konstanten Abstand A/Teilezahl, teilerfremd zu fünf. Die ersten vier müssten vier verschiedene Reste modulo fünf besitzen. Alle möglichen Startstellen haben aber Rest 0,1 oder 2. Zwei gleiche Teile wären wegen Primitivität unmöglich. Somit liegt diese unendliche Familie außerhalb des Wiederholungsverbots von R28 P1 B, auch bei ungleichen Längen und freier Rotation. Dies trennt zwei Kriterien, ohne Vorrang gegenüber sämtlichen anderen Tests zu behaupten.
