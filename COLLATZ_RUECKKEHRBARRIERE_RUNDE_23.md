# Runde 23 · Rückwärtsabschluss und Unvermeidbarkeit

Für die gewöhnliche Abbildung C sei $\mathcal R$ die Menge der positiven Starts mit Treffer 1. Es gilt $x\in\mathcal R\iff C(x)\in\mathcal R$, da die 1 auf einer Periode liegt. Die erlaubten Vorgänger von y sind $2y$ und bei $y\equiv4\bmod6$ auch $(y-1)/3$. Für ungerade y sind die ungeraden U-Vorgänger $(2^a y-1)/3$ mit $a\ge1$ und $2^ay\equiv1\bmod3$. Bei $3\mid y$ gibt es keine. Andernfalls bestimmt y die Parität von a. Dieselben Äquivalenzen gelten für das Komplement und auch für die Menge der tatsächlich fliehenden Starts. Eine Fluchtbahn darf weder $\mathcal R$ noch den Einzugsbereich irgendeiner Zusatzperiode berühren.

## Keine einzelne offene Zweierklasse trennt die Fälle

Für eine beliebige Maske mit Länge k, Summe A und Zähler B und jedes ungerade Ziel y mit $3\nmid y$ gilt
$$
n=\frac{2^A(2^a y-1)-3B}{3^{k+1}},\qquad
2^a y\equiv1+3B\,2^{-A}\pmod{3^{k+1}}.
$$
[Die Konstruktion aus Runde 21](COLLATZ_RUECKKEHRSTRUKTUR_RUNDE_21.md) beweist mittels der Ordnung $2\cdot3^k$ von 2 eine Lösungsklasse a und unendlich viele hinreichend große positive ungerade Starts. Die Maske wird vollständig realisiert, nach einem weiteren U-Schritt wird y erreicht. Mit $y=1$ erhält jede endliche Maske Rückkehrstarts. Bei Existenz einer Fluchtbahn wähle y als einen ihrer ungeraden Nachfolger. Dann hätte auch jede feste Maske fliehende Starts. Für gerade Restklassen kommen Verdopplungen hinzu. Folglich könnte der gesamte Rückwärtsbaum einer Fluchtbahn 2-adisch dicht sein, obwohl ein einzelner Vorwärtsweg die dünne Höhenzählung erfüllt.

Das schließt eine verbreitete Fehlanwendung aus. Auf dem verzweigten Rückwärtsabschluss ist T nicht notwendig injektiv. Schon zwei verschiedene Vorgänger desselben Werts kollidieren. Man kann die [Zählung für injektive V](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md) nicht auf alle Vorfahren einer Fluchtbahn anwenden. Die Überlastung des Höhenbereichs durch diese Verzweigung ist nicht bewiesen.

## Schärferer Filter für kritische Rückwärtswege

Sei $y>1$ ein kritischer Start, also $2^{A_j(y)}<3^j$ für jedes positive j. Wird ein kritisches Wort der Länge l mit Summe S und Zähler B vorangestellt, genügt und erfordert dies zum Erhalt eines kritischen Starts
$$
2^S y\equiv B\bmod3^l,\qquad
x=(2^S y-B)/3^l\ \text{positiv ungerade}.
$$
Die tatsächlichen Bewertungen folgen aus `maskIff`, die Budgets addieren sich. Wegen $2^S<3^l$ ist $x<y$. Jedes rückwärts angefügte kritische Gesamtpräfix verkleinert den Start strikt. Somit gibt es keine unendliche Kette streng rückwärts wachsender Präfixlängen aus einem festen Ziel, bei der jeder neu erreichte Start selbst kritisch ist. Auch ein einzelner Start x kann bei festen x und y auf einer injektiven Bahn nur eine solche Länge liefern. Die Rückwärtswege zu diesem Ziel mit kritischem Start sind daher endlich.

Für einen einzelnen vorangestellten Schritt ist nur Tiefe 1 möglich, also $y\equiv2\bmod3$. Der kleinste kritische Start, falls vorhanden, ist folglich $0$ oder $1\bmod3$ und $3\bmod4$. Für längere Vorstrecken müssen alle Präfixe die kritische Schwelle einhalten. Das frei wählbare große a in der offenen Konstruktion oben wäre auf $a\le\lfloor(k+1)\alpha\rfloor-A$ begrenzt. Die Kongruenz modulo $3^{k+1}$ garantiert keine Lösung in diesem Intervall.

## Präzise Barriere

Jede Fluchtbahn muss [kritische Stellen](COLLATZ_WACHSTUM_UND_MINIMA_RUNDE_23.md) erreichen. Ein Beweis, dass jede solche Stelle in den Einzugsbereich einer Periode gelangt, wäre bereits ein Widerspruch zu `criticalEscape`. Für eine arithmetische Form dieser Aufgabe genügt der Nachweis, dass für jeden festen positiven Start irgendwann $2^{A_k}>3^k$ eintritt. Das wäre schwächer als die Forderung nach einer nachweislichen Rückkehr zu 1. Die vollständige Abdeckung wurde nicht vorausgesetzt.
