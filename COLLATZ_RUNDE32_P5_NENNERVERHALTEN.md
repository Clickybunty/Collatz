# Runde 32 · Periodische Brüche

**MATHEMATISCH BEWIESEN.** Für $x/N=c/D$ vollständig gekürzt zerlege $D=D_bD_*$, wobei $D_b$ alle Primzahlpotenzen von D mit Primzahl in b enthält. Der nichtperiodische Vorlauf in Basis $b\ge2$ ist
$$s=\max_{p\mid D_b}\lceil v_p(D)/v_p(b)\rceil,$$
mit leerem Maximum null. Genau bei $D_*=1$ endet die übliche Darstellung. Sonst ist die minimale Periodenlänge $\operatorname{ord}_{D_*}(b)$. Denn eine Wiederholung nach s Stellen und t weiteren Stellen ist äquivalent zu $D\mid b^s(b^t-1)$, weil der Zähler eine Einheit ist. Ausgeschlossen wird die alternative Enddarstellung mit lauter Ziffern b−1. Die Ordnung ist das kgV der Ordnungen an den verbleibenden Primzahlpotenzen.

* Basis 2 und N ungerade. Jeder nichtganze Bruch ist rein periodisch.
* Basis 3. Nur Dreierpotenzen erzeugen Vorlauf. Für ein zyklisches Minimum fehlen sie, bei allgemeinen Starts mit Dreieranteil bleibt nach dem ersten Schritt die volle Dreierpotenz im Nenner.
* Basis 10. Bei ungeradem N sind genau die Nenner $5^j$ einschließlich 1 endlich. Der Vorlauf beträgt $v_5(D)$, der verbleibende Teil bestimmt die Periode. N=125 erzeugt ausschließlich endliche Dezimaldarstellungen und kehrt dennoch nicht zurück.

Jede zulässige Halbierung des absoluten geraden Zustands erhält den gesamten gekürzten Nenner. Dies gilt für beliebig viele zulässige Halbierungen, nicht für fortgesetzte rationale Halbierung einer ungeraden Zahl. Bei $3\nmid N$ gilt ebenso Invarianz unter Verdreifachung. Bei der Addition im Rohschritt wird aus $3x/N$ der Bruch $(3x+1)/N$. Er ist genau dann ganz, wenn $3x\equiv-1\bmod N$. Seine Nennerpotenzen lassen sich mit P2 einzeln berechnen.

Bei N=31 hat 10 modulo 31 Ordnung 15, da $10^{15}\equiv1$ und die Tests 3 und 5 scheitern. Der Volltreffer 310 macht den Nenner 1. Bei 155 bleibt er 1 und bei 466 springt er wieder auf 31. Vorübergehend verschwindet die Periode ohne Rückkehr. Bei 245 ist der Nenner am Zustand 70 gleich 7, obwohl alle Primarten des Starts im Zustand auftreten. Es fehlt eine Siebenerpotenz.

Die basisunabhängige Information ist D beziehungsweise der Bewertungsvektor. Die Ordnung erklärt Wiederholungen der Darstellung oder der reinen modularen Multiplikation, nicht die Periode der affinen Bahn. Eine endliche oder periodische Dezimalfolge als zusätzliches Kriterium ist **REDUNDANT**.
