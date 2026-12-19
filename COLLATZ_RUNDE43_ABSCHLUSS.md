# Runde 43 · Grenzen der Induktion mit kleineren Startwerten

**Die allgemeine Collatz-Frage bleibt offen. Die vorgeschlagene adaptive Längenschranke ist widerlegt.** Selbst bei v₂(n+1)=2 und v₃(n)=0 gibt es für jedes feste Fenster unendlich viele Starts ohne kleineren Einmündungszeugen im Fenster. Das sagt nichts gegen eine spätere Rückkehr dieser Starts.

## Ergebnisse vom 19. Dezember 2026

1. [Adaptive Längen](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md). Der Papierbeweis kombiniert eine einzelne Zweierkante zwischen Einserläufen mit n≡1 modulo einer hohen Dreierpotenz. Durch Rückübertragung auf kleine positive ungerade Werte werden sämtliche Tiefen des fremden Wegs erfasst. Damit scheitern auch beliebige endliche Fenster allein aus u und r.
2. [Restklassen](COLLATZ_RUNDE43_RESTKLASSEN.md). 31/36 und 129/144 sind bestätigt. Für ungerade n≥7000 erweitert die exakte Rechnung die bisherige Abdeckung. Von 241 128 Hebungen alter offener Klassen werden 52 884 zusätzlich erfasst. 188 244 von 4 478 976 bleiben ohne Zeugen mit i,b≤7.
3. [Einmündungen](COLLATZ_RUNDE43_EINMUENDUNG.md). Die Progression 1731+2916t besitzt einen expliziten kleineren Seitenstart. [Dreierfreiheit](COLLATZ_RUNDE43_DREIERFREIHEIT.md) gilt überall im Zyklus. Sie verbietet dreierteilbare Vorläufer nicht.
4. [Induktion](COLLATZ_RUNDE43_INDUKTION.md), [Grundregeln](COLLATZ_RUNDE43_AUSSCHLUSSREGELN.md) und [Kandidatenmengen](COLLATZ_RUNDE43_KANDIDATENMENGEN.md). Der Schnitt enthält gerade die Minima etwaiger anderer Komponenten. Das Entweichen der kleinsten Vertreter ist äquivalent zur Vermutung. Rein lokale Verzweigungszahlen reichen nicht.
5. [Synergien und Literatur](COLLATZ_RUNDE43_SYNERGIEN.md). Die gemeinsame Anwendung der Höhen- und Kompensationsbedingungen liefert zusätzliche notwendige Resttests. Die Gleichheit am Ende eines Umlaufs und die natürliche Realisierbarkeit unendlicher Wörter bleiben zu entscheiden.

## Beweisstand und Übergabe

Die [Lean-Prüfung samt Fehlerprotokoll](COLLATZ_RUNDE43_LEAN_PRUEFUNG.md) trennt die 18 neuen formalisierten Sätze von den analytischen Familienbeweisen und endlichen Rechnungen. [Gegenprüfungen](COLLATZ_RUNDE43_GEGENMODELLE.md) · [Abhängigkeitsgraph](COLLATZ_RUNDE43_ABHAENGIGKEITSGRAPH.md) · [fehlendes Lemma](COLLATZ_RUNDE43_FEHLENDES_LEMMA.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_43.md).

Eine vollständige Eliminierung verlangt einen Widerspruch für jeden **festen** natürlichen Vertreter nach endlich vielen Schritten. Die hier bewiesenen Gegenfamilien wechseln den Vertreter mit dem Fenster. Sie widerlegen eine Suchschranke und liefern kein Gegenbeispiel zur Collatz-Vermutung.
