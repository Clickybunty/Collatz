# Runde 32 · Exakte Widerlegungsversuche

[Programm](pruefe_runde32.py) · [31 Startwerte und Ereignisse](research/round32/events.csv) · [2973 Zustandszeilen](research/round32/states.csv) · [historischer Bestand](filtered_collatz_results.csv).

Die Detailrechnung führt die klassische Abbildung bis zum ersten wiederholten Zustand aus. Alle beobachteten Wiederholungen liegen auf 1,4,2. Daher steht inf hier für tatsächlich fehlende spätere Ereignisse, nicht für ein abgelaufenes Zeitbudget. Der technische Abbruch bei 10000 würde einen Fehler auslösen. Die Übersicht enthält jeden angeforderten historischen Start sowie gezielte Ergänzungen.

| N | erster Primtreffer | σ | $X_\sigma/N$ | τ | kleinster Abstand zu 4N |
|---:|---:|---:|---:|---:|---:|
|1|–|1|4|∞|0|
|3|∞|∞|–|6|2|
|5|∞|∞|–|3|4|
|7|∞|∞|–|11|2|
|9|∞|∞|–|3|2|
|11|∞|∞|–|8|4|
|13|∞|∞|–|3|12|
|19|∞|∞|–|6|12|
|27|∞|∞|–|96|1|
|31|20|20|10|91|2|
|47|∞|∞|–|88|4|
|83|60|60|26|6|2|
|91|10|∞|–|73|13|
|125|22|∞|–|3|2|
|245|7|∞|–|3|244|
|671|39|54|44|63|84|
|19151|30|61|74|26|850|

Nur 1 erreicht in der Detailmenge eine Zweierpotenzmarke mit Exponent mindestens 2. Der Abstand zu 4N wird über alle positiven klassischen Zeiten minimiert, einschließlich gerader Zwischenzustände. Beim Start 27 kommt die Bahn auf Abstand 1 heran, obwohl 3 nie wieder als Teiler eintritt. Die Nähe ist kein Nachweis einer arithmetischen Rekonstruktion.

## Felder und Kontrollen

A im Operationsfeld ist der Rohschritt, H die Halbierung. Nach k Rohschritten und s Halbierungen gilt $2^s X_t=3^kN+P$. Bei A wird P durch $3P+2^s$ ersetzt, bei H bleibt P gleich. Die Spalten L, Delta, deficit_relative und Delta_over_A enthalten $N(2^s-3^k)$, $P/2^s$, $1-3^k/2^s$ mit Vorzeichen und $P/(3^kN)$. u enthält die abgeschnittenen Bewertungen. first_p_and_full_power nennt je p den ersten Eintritt von p und seiner vollen Startpotenz. Für jeden Zustand wurden affine Gleichung, ggT-Transport und der gekürzte Bruchnenner kontrolliert. Je zwei aufeinanderfolgende ungerade Zustände wurden auf Teilerfremdheit geprüft.

## Zusätzliche Suche

**NUMERISCH BESTÄTIGT.** Alle 49999 ungeraden Starts von 3 bis 99999 wurden bis zum ersten Vielfachen oder bis 1 durchsucht. Treffer als Tripel (N, Zeit, Quotient) sind (31,20,10), (83,60,26), (293,79,14), (347,79,14), (671,54,44), (19151,61,74). Vor der ersten Unterschreitung treffen nur 31 und 671. Diese beiden Aussagen für feste Starts sind zusätzlich per Kernelreduktion geprüft.

Alle 29806 Zeilen der historischen CSV wurden über ihre Startspalte erneut untersucht. Die alten Abstände zu 2N werden nicht als 4N-Abstände interpretiert. Frühe oder späte Vielfache im historischen Ausschnitt ergeben sich für 31 und 83. Die Daten sind vorselektiert. Weder die Trefferzahl noch das Ausbleiben einer exakten neuen Rückkehr wird auf ungetestete Starts extrapoliert.

**WIDERLEGT.** 31 widerlegt die Unmöglichkeit eines vollständigen Wiedergewinns, 671 die vermeintlich unüberwindbare Synchronisation verschiedener Primfaktoren. Bei 91 treten beide Faktoren vor τ zu verschiedenen Zeiten, aber nie gemeinsam auf. Bei 245 reichen beide Primarten am selben Zeitpunkt nicht für den vollen Nennerabbau. 125 demonstriert den Wiedergewinn von 5 und 25 ohne 125. Die getrennten Hypothesen über Zeitpunkt, Vielfachheit und Endwert dürfen nicht zusammengezogen werden.
