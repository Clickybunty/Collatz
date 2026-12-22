# Was einen exakten Schluss entscheidet

Für tatsächliche positive ungerade Zustände ab N und Schnitt j mit $t=k-j$, $s=A-S_j$, $R=2^sN-3^tx_j$ folgt durch Substitution
$$\boxed{\Delta=B_k-(2^A-3^k)N=2^{S_j}(B_{\rm Rest}-R)=2^A(x_k-N).}$$
Alle drei Differenzen haben dasselbe Vorzeichen. Das Restwort besteht aus den t letzten Tiefen und beginnt seine Summen bei null. Diese Gleichung ist offen gültig und setzt keine Rückkehr voraus.

**Entscheidung für ein fixes Problem.** Die tatsächliche Null erfordert R als exakten Offset. Die Restklasse trifft als notwendige Bedingung, deren Intervall kann noch Lücken enthalten. Für t≥2 erzwingt die Zweierbewertung nach Abzug der führenden Dreierpotenz die erste Tiefe. Wiederholung bis t=1 mit Offset eins und passendem Restexponenten entscheidet die Wortfrage exakt. Keine einheitliche Laufzeitgrenze über alle k ist daraus abgeleitet.

**Unterschied zur Fluchtfrage.** Eine positive periodische Bahn würde die Differenz exakt null machen. Eine injektive Fluchtbahn hat an jedem positiven Zeitpunkt eine von null verschiedene Differenz zum Start. Sie muss trotzdem gesondert ausgeschlossen werden. Die [offene Brücke](COLLATZ_RUNDE50_FEHLENDES_LEMMA.md) betrifft nur Perioden.
