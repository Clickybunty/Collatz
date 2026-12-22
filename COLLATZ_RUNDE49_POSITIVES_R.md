# P14 · Ein Sieb für Minima ohne erhöhten Treffer

**Papierbeweis mit endlichen Zertifikaten.** Sei $N\ge4000000$, k größer als 665, $R=3+1/4000000$. Für $1\le i\le665$ ist $e_i=\lfloor\log_2 3^i\rfloor=\lfloor\log_2 R^i\rfloor$. Auch die Vergleiche beider Potenzen mit $1,05\cdot2^{e_i}$ ergeben jeweils dieselbe Bandentscheidung. [prefix.py](tools49/prefix.py) vergleicht die ganzen Produkte. Daher $S_i+h_i=e_i$ ab dem Minimum. Genau 47 der 665 Stellen 1 bis 665 sind virtuelle Treffer. An jeder davon gilt bei r=0 zwingend $S_i=e_i$. Andernfalls gilt [lifted](formal/lean/CollatzFormal/Anchor49.lean) und diese Stelle ist erhöht.

## Unendliche Restklassen

Ein Wort der Länge i und Summe S bezeichnet genau eine ungerade Klasse modulo $2^{S+1}$, denn $3^ix+B_i\equiv2^S$ ist eindeutig lösbar. Rückwärts folgt aus der Endkongruenz jede Präfixkongruenz durch Kürzen ungerader Faktoren, oder induktiv durch die erste Zweierdivision. Verschiedene exakte Wörter derselben Länge sind disjunkt. Bis zur gemeinsamen Präzision $2^{e_i+1}$ zählt ein Wort $2^{e_i-S}$ Klassen. Die Rekursion $D_i(s)=\sum_{j<s}D_{i-1}(j)$ für $s\le e_i$ beginnt mit $D_0(0)=1$. Für r=0 streiche an den Treffern alle s unter e.

Bei 12 bleiben 2652 von 27328 nach der Steigungsprüfung zulässigen Klassen modulo $2^{20}$. Damit erzwingen **24676 Klassen** einen erhöhten Treffer. Beispiele sind 27, 31, 47, 63 und 71. Jede hat unendlich viele dreierfreie Vertreter per CRT. Dies erweitert $N\equiv-1\bmod8192$. Bei 24 bleiben 7033104 von 3611535862, bei 665 beträgt der Quotient weniger als $8\cdot10^{-96}$ gemäß [exakten Brüchen](research/round49/prefix.json). Es sind relative Klassenanteile, keine Wahrscheinlichkeiten für Zyklen. Die mechanischen Präfixe $S_i=e_i$ bleiben bei jedem festen Horizont für hinreichend große N in einer unendlichen Klasse möglich, da alle endlichen unteren Steigungsfaktoren ab i=1 strikt über eins liegen und von zwei getrennt sind. Ein fester Vorwärtsfilter allein kann deshalb keine vollständige Überdeckung liefern.

## Endliche vollständige Überdeckung

**Für $4000000\le N<2^{39}$ ist r=0 ausgeschlossen.** An 12 und 24 müssen die Summen 19 und 38 sein. Der zweite Block hat dieselben Präfixdecken wie der erste, denn $R^{12+j}<2^{19+e_j+1}$ für j=1 bis 12. Jedes der $2652^2$ Paare hat genau einen Vertreter im Prüfbereich von null bis $2^{39}-1$. [sieve.py](tools49/sieve.py) setzt die Blöcke über die Steigung $3^{12}$ beim Anheben um $2^{20}$ zusammen. Nach Größen- und Dreierfilter bleiben 4689346. Iteriere U mit strikt größerem Wert als N und echter Bandpflicht bei 12,24,36,53,65. Nach 36 bleiben 23676, nach 53 noch 70, nach 64 sieben, nach 65 null.

[Unabhängige Rekonstruktion](tools49/recheck.py) erzeugt die Wörter durch Kompositionen, löst die gemeinsame Kongruenz mit $B_{24}=3^{12}B_{12}+2^{19}B'_{12}$ und rechnet ab 24 in unbeschränkten Ganzzahlen. [Erstlauf](research/round49/sieve.json) und [Kontrolle](research/round49/recheck.json) stimmen ab 24 auf jeder Stufe überein. Kein Lean-Zertifikat der Enumeration. Das Intervall liegt innerhalb international bereits viel weiter geprüfter Bereiche. Neu im Projekt ist die kurze bedingte Filterkette.

Allgemein erzwingt jede Fehlstelle eine eigene Einheit r. Die R48-Schranken geben zusätzlich $r\ge\max(0,\lceil(u-27g)/29\rceil,\lceil(u-15g-12c)/17\rceil)$. Eine positive uniforme Quote bleibt offen.
[Verlauf der beiden Zählungen ab Schritt 24](research/round49/sieve.svg) · [Grafik erzeugen](tools49/plot.py). Die Null bei 65 liegt außerhalb der logarithmischen Skala.
