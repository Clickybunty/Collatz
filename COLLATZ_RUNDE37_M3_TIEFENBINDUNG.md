# M3 · Welche Mittelwerte müssen zusammenpassen?

Definiere $e_i=2^{a_i}x_{i+1}-3x_i-1$. Auf einem zulässigen H-Zweierabschnitt gleicher Tiefe gilt $e_i=e_{i+1}$ und $e_i+e_{i+1}=0$. In den ganzen Zahlen folgt $2e_i=0$, also verschwinden beide. Bei Listen X,Y,Z muss das Bild der ersten exakten Relation in Y das Urbild der zweiten treffen. Eine gemeinsame injektive Realisierung muss zusätzlich verschiedene äußere Werte besitzen.

Der [Fall 103](COLLATZ_RUNDE37_GEGENBELEG_M.md) ist minimal für die beiden **exakten Kanten** bei festem Mittelwert. Entfernen der linken bzw. rechten Kante erlaubt 1607 bzw. 1619. Auch die H-Gleichungen sind hier getrennt zu prüfen. Für (1067,1607,2399) sind die Fehler 12,−24. Durch Änderung von z auf 2411 wird der zweite Fehler 0. Die volle Liste der Fehlerpaare folgt aus
$$e=12+24b-36a,\qquad f=-24+24c-36b,\qquad a,b\in\{0,1\},\ c\in\{0,1,2\}.$$
Die Nullsumme hat etwa (a,b,c)=(1,0,2), also (−24,24). Die Gleichheit hat (1,0,0), also (−24,−24). Zusammen fehlen die exakten Paare. Somit sind beide Bedingungen vor diesem Hintergrund notwendig.

## Reichweite

Ein nichtleerer Block gleicher Fehler und Summe null erzwingt sie alle null. Im homogenen Tiefenlauf erzwingen bereits benachbarte Gleichheiten Konstanz. Bei Wiederholungen bildet man den Graphen der tatsächlich erlaubten Bindungen. Jede Summenzeile liefert Multiplikitäten der Komponenten. Voller Spaltenrang über den Rationalen erzwingt den Nullvektor. Bei Rangmangel bleiben ganzzahlige Kernelrichtungen, deren Realisierbarkeit erst die Zustandslisten entscheiden. Die Zeile e+g=0 erlaubt (1,−1). Ein Bindungsabstand über drei oder eine Fenstergrenze benötigt eine eigene Begründung.

Überlappende Relationen müssen auf allen gemeinsamen Zuständen und offenen Fehlerwerten übereinstimmen. Sonst zeigt schon das Paar 1607/1619 die Fehlmöglichkeit. Am zyklischen Ende sind 0 und k ein Wert, der bei Injektivität nur einmal zählt. Die H-Abschnitte bleiben im erlaubten Inneren. Eine Übertragung über den Rand gilt für die reale periodische Rekursion oder nach einer zulässigen Rotation mit neu geprüften Ankern.

Bei 46 verwirft der frühe Test 594 Verzweigungen. Die 33 vollständigen verbliebenen Wörter bestehen ihn vor Preisverengung. Davon benötigen im gewählten Prüflauf 15 einen Dreierabschnitt. Der [gemischte Zweierfall](COLLATZ_RUNDE37_GEGENBELEG_M.md) zeigt eine zusätzliche Wirkung der Nullsumme jenseits gleicher Tiefen. Auch die neue [Tabelle bei 29](formal/lean/CollatzFormal/HTable37.lean) verwendet die gemeinsame Zweierprüfung.
