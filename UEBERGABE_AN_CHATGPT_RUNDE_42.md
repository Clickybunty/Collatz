# Übergabe an ChatGPT · Runde 42

Stevan Menicanin · [Abschlussbericht](COLLATZ_RUNDE42_ABSCHLUSS.md) · [Nachweise](COLLATZ_RUNDE42_LEAN_PRUEFUNG.md)

## Hauptentscheidung

Ein Beweis durch starke Induktion darf auch einen kleineren Start z verwenden, der erst nach b Schritten auf den i-ten Folgewert von n trifft. Der gemeinsame Wert darf größer als n sein. Die Induktionsannahme gilt für z. Die deterministische Fortsetzung macht dann den gemeinsamen Wert und n erreichbar. Das ist der Gewinn gegenüber reinem Abstieg.

Die entscheidende Gegenfamilie erfüllt n ≡ −1 modulo 2^(I+1) und n ≡ 0 modulo 3^R. Bis Schritt I sind alle Tiefen eins. Für b ≤ i+R verhindert die Dreierteilbarkeit zusammen mit der Größenordnung jedes kleinere z. Daher kann auch eine vollständige Suche mit festen Längengrenzen und allen möglichen Tiefen die Induktion nicht abschließen. Für einen Induktionsversuch innerhalb einer einzigen ungeraden Progression gilt zusätzlich das Papierargument im [Einmündungsbericht](COLLATZ_RUNDE42_EINMUENDUNGSLEMMA.md).

## Zwei verbleibende Aufgaben

1. Für unendliche Tiefenfolgen mit 2^A_j ≤ 3^j bleibt zu beweisen, dass die kleinsten positiven ungeraden Vertreter ihrer binären Präfixklassen beliebig spät strikt steigen. Die frühere Schrankenannahme für injektive Bahnen ist durch freeCap entfallen.
2. Für primitive Zyklen bleibt die exakte Teilbarkeit samt Minimumsrotation auszuschließen. Bei Kehrwertmasse höchstens 2 schränkt uniquePower jeden positiven Schnitt auf A_j = floor(log₂(3^j))+1 ein. Die dafür nutzbare Höhenrechnung ab 2^62 ist separat rational geprüft. Kleine positive Differenzen sind weiterhin möglich.

inverseSplit verbindet beide Aufgaben formal mit der Überdeckung. Die Konjunktion bleibt offen. Aus dem Verschwinden der relativen Schranke folgt kein Verschwinden des absoluten Fehlers bei wachsendem Start.

## Empfehlung

Zuerst die [adaptive Längenfrage](COLLATZ_RUNDE42_FEHLENDES_LEMMA.md) mit langen aufeinanderfolgenden Einserläufen angreifen. Die Parameter v₂(n+1) und v₃(n) erfassen die bewiesene Anfangssperre. Für jede vorgeschlagene obere Grenze gezielt Familien suchen, die auch das nächste Fenster sperren. Parallel die gemeinsame Bildbelegung formal absichern und am letzten Schnitt mit der Nennerbedingung kombinieren. Die [Kontrollen](COLLATZ_RUNDE42_GEGENMODELLE.md) und die Trennung von formalen, analytischen und endlichen Ergebnissen beibehalten.
