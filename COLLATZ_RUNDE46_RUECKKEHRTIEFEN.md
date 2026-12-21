# P4 · Letzte Halbierung und ihr Defizit

Für jeden der m Abstände, auch den letzten, gilt mit a als letzter Tiefe

    1 ≤ a ≤ S−d+1 = 7p+10q+1 ≤ 10L+1 ≤ 10(E+1)+1.

Es genügt, die d−1 positiven übrigen Tiefen abzuziehen. Wegen mindestens ceil(m/22) nicht elementarer Abstände darf L sogar durch E+2−ceil(m/22) begrenzt werden. Das zählt die je eine erforderliche Überschusseinheit der anderen langen Abschnitte. Bei elementarem Abstand bleiben 8 bzw. 11. Die Schranke gilt lokal selbst bei global großem E. Unabhängig davon liefert die Wachstumshülle für das ungerade Maximum M

    (2^a N+2)/3 ≤ M+1 ≤ (3/2)^(17(E+1)−1) (21N/20+1).

Links wird ein Vorgänger eines Bandziels ≥N verwendet, rechts der letzte Besuch vor dem Maximum und U(x)+1≤3(x+1)/2. Bei E=0 schließt schon die Hülle a≥12 aus. Der zusätzliche Gewinn ist die Bindung an das einzelne Paar. Die globale Hülle bis 16 erlaubt rechnerisch 9, das Paar 12/19 verbietet 9. Bei fester kleinerer Höhe können die Höhenbedingungen stärker sein.

## Defizit δ

Schreibe δ=S−d+1−a. Für d≥2 verteile δ Zusatzeinheiten auf d−1 Stellen, also binom(d−2+δ,δ) Muster mit 0≤δ≤S−d. Für d=1 ist δ=0. Bei δ=0 gilt für Start y und Ziel z durch d−1 Einsen und den letzten Rohschritt

    2^S z + 2^d = 3^d(y+1).

Also 3^17∣1024z+1 beziehungsweise 3^12∣128z+1. Ungerades z und S>d erzwingen v₂(y+1)=d. Ein Ziel N ist beim 12er wegen Wachstum ausgeschlossen. Beim 17er ist der letzte Anflug tatsächlich lokal möglich.

Für jedes δ verwende die Präfixsummen sᵢ des Musters. B=∑_{i=0}^{d−1}3^(d−1−i)2^sᵢ. Es gilt z≡2^(−S)B mod 3^d, und 3^(d+1)∤2^S z−B schließt dreierteilige y aus. Bei δ=1 multipliziert man alle Summanden ab der betroffenen Präfixgrenze mit 2, bei δ=2 zweimal, auch an derselben Stelle. So wird jedes Defizit ohne freie Fehlerparameter geprüft. Die Grenze allein erzwingt keine Rückkehr.

## Echte offene Segmente

tools46/cert.py probiert je Muster bis zu 60 Hebungen der Zielklasse, verlangt beide Enden in Z, verschiedene Zustände und alle inneren Punkte über dem Band für N=min(y,z). Die Zahlen sind Trefferuntergrenzen. Ein Fehlschlag dieser begrenzten Suche verwirft kein Muster.

|d|δ|Muster|mit Treffer|Beispiel y → z|
|---|---|---|---|---|
|12|0|1|1|27856895 → 28236955|
|12|1|11|10|7071515 → 7167995|
|12|2|66|47|15003899 → 15208603|
|17|0|1|1|1305870335 → 1256468207|
|17|1|16|15|4565354267 → 4392643231|
|17|2|136|116|4171280635 → 4013477723|

bounds.json enthält die sechs vollständigen Pfade. Beide Gleichheitsfälle sind also als offene Abstände realisierbar. Der Zyklusschluss bleibt eine zusätzliche Bedingung.
