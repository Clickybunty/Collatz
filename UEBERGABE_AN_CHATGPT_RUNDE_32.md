# Übergabe an ChatGPT · Runde 32

17. Dezember 2026 · Projektleitung Stevan Menicanin · [Alle Berichte](COLLATZ_RUNDE32_ABSCHLUSS.md)

**Entscheidung für die weitere Forschung.** Die Hypothese eines dauerhaften Teilbarkeitsverlusts ist widerlegt. Die stärkste bestätigte Verfeinerung betrifft die gleichzeitige Rekonstruktion mehrerer Primfaktorbedingungen auf gemeinsamen Abständen. Für einen universellen Zyklusausschluss fehlt weiterhin ein Argument für beliebig große primitive Wörter. Unbeschränkte nichtperiodische Bahnen bleiben ein eigenes Problem.

## 1. Was von der Asymmetrie bewiesen ist

Bei 1 ist der normierte klassische Weg genau $1,4,2,1$. Für $N>1$ beträgt die erste Verfehlung von 4 relativ zum Start $1-1/N$. Die reine Multiplikation kann nach positiv vielen Schritten nicht schließen. Jeder additive Beitrag bleibt in der exakten rationalen Rechnung positiv. Die Summe der Beiträge relativ zur rein multiplikativen Bahn steigt strikt. Der erste Rohwert und sein ungerader Kern haben ggT 1 mit N. Diese Aussagen sind in [P1](COLLATZ_RUNDE32_P1_TEILBARKEIT.md), [P3](COLLATZ_RUNDE32_P3_MULTIPLIKATIVE_STRUKTUR.md) und [P4](COLLATZ_RUNDE32_P4_STAUBKORN_ASYMMETRIE.md) getrennt begründet.

## 2. Welche Folgerungen falsch oder unzureichend sind

Die absolute akkumulierte Abweichung kann sinken. Beim Start 3 fällt sie von 1/2 auf 5/32. Die positive Abweichung kann den Multiplikationsverlust im rationalen Modell exakt ausgleichen. Eine Dezimalperiode kann vollständig verschwinden und danach wiederkommen. Der stärkste Gegenbeleg ist $31\to\cdots\to310\to155$, erstmals teilbar in Schritt 20, erstmals kleiner in Schritt 91. Bei $671=11\cdot61$ tritt im Schritt 54 sogar $44N$ vor der ersten Unterschreitung im Schritt 63 auf. Beide Zeitangaben sind im klassischen Modell Lean-verifiziert.

## 3. Was der Teilbarkeitsverlust bedeutet

Halbierungen und bei $3\nmid N$ auch Verdreifachungen verändern den ggT nicht. Die Eins setzt alle gerade vorhandenen Startfaktoren zurück. Zu jedem ungeraden Zeitpunkt ist $g_i=\gcd(P_i,N)$. Der Nenner $N/g_i$ enthält daher eine exakte Zusammenfassung der verlorenen Primzahlpotenzen. Benachbarte ggT sind teilerfremd. Bei einer Wiederkehr derselben Primzahlpotenz muss der Offset des Zwischenwegs durch sie teilbar sein. Das liefert lokale Verbote und zyklische Abstände.

## 4. Gibt es ein unabhängiges Hindernis?

Für irgendein Vielfaches gibt es kein allgemeines Verbot. Vor dem ersten Abstieg verlangt ein innerer Treffer einen ungeraden Kern von mindestens 5N. Bei kleinerer Spitze darf nur die Schlusskette treffen. Eine Rückkehr zu N braucht den Quotienten 1. Das Verschwinden des vollständigen affinen Fehlers bei festem Start ist G02, die Existenz eines ganzzahligen Startwerts am primitiven Wort G03. Der Übergang vom wiederhergestellten Nenner zum vorgeschriebenen Quotienten bleibt die entscheidende Lücke.

## 5. Wie die Eins mehrere Faktoren synchronisiert

Für jedes $p^e\mid N$ muss der Vorgänger bei einem Volltreffer in der Klasse $-3^{-1}\bmod p^e$ liegen. Die Klassen besitzen immer einen gemeinsamen CRT-Vertreter bei $3\nmid N$. Ein vorgegebenes Operationswort wählt jedoch sehr bestimmte Vertreter. Der Vorgänger muss zugleich die passende Zweiertiefe und die Dreierklassen der Vergangenheit besitzen. Das erklärt den Unterschied zwischen lokaler Existenz und tatsächlicher Erreichbarkeit. Die [Daten](research/round32/events.csv) zeigen getrennte, teilweise und vollständige Synchronisation.

## 6. Können Bewertungen und Matrizen zusammen mehr ausschließen?

Ja, gegenüber einer genauen lokalen Vergleichsmenge. Im [200er-Wort](COLLATZ_RUNDE32_P8_MATRIXVERKETTUNG.md) mit rationalem Minimum zwischen 5339 und 5340 und bestandener M02-Packung wurden für $N=4991$ genau 100 lokale Belegungen gefunden. Die Einschränkung zu 7 lässt acht, zu 23 drei offen. Ihre gemeinsame Projektion erzwingt einen geraden statt eines ungeraden Faktors. Dafür reichen zwei Teilbarkeiten und zwei Intervalle. Der tatsächliche Start hat schon bei Index 6 eine abweichende Tiefe. Ein neuer Gewinn gegenüber dem vollständigen Altbestand wurde nicht nachgewiesen.

## 7. Größter Fortschritt gegenüber Runde 31

Auf jeder Komponente gleicher Tiefen ist der Schrittfehler konstant. Liegt ein ganzzahliger Fehler in einem Gitter mit größerer Schrittweite als sein möglicher Absolutbetrag, verschwindet er auf der gesamten Komponente. Beim 200er-Wort reichen für den teilweisen Schluss sieben Stellen. Alle 45 Positionen der Tiefe 2 dürfen einen gemeinsamen unbekannten Fehler behalten. Sein Koeffizient verschwindet modulo 242789. Die restliche Gleichung verlangt $N\equiv223093$, während schon $N\le9266$ gilt. Das verwirft sogar diese erweiterte Klasse an Belegungen. Der Resttest selbst bleibt bei echten Zyklen eine notwendige Projektion der Rückkehrgleichung.

## 8. Das konkrete fehlende Lemma

[Uniforme Trennung bei partieller Schließung](COLLATZ_RUNDE32_FEHLENDES_LEMMA.md). Zu jedem noch zulässigen Anker müsste entweder eine leere lokale Projektion nachgewiesen oder eine echte Teilmenge der Komponenten so festgelegt werden, dass ein gemeinsamer Teiler der verbliebenen Fehlergewichte die Ankerklasse verfehlt. Die automatische Auswahl kann nur Zweier- und Dreieranteile ergeben. Der Nachweis einer geeigneten Auswahl für alle Wörter fehlt. Vollständiges Festlegen und anschließendes Behaupten der Nichtschließung wäre zirkulär.

## 9. Mögliche eigenständige Veröffentlichung

Ein fokussiertes Paper könnte Potentialdimension, Lückenformel, unendliche Trennfamilie aus Runde 31, Zweiprimzahl-Zertifikat und teiloffene Fehlerrechnung verbinden. Dazu gehören die rationalen Gegenmodelle, überprüfbare Vergleichsdefinitionen und negative Resultate. Die [Inventur](COLLATZ_RUNDE32_P11_GESAMTAUDIT.md) schätzt 25–40 Seiten. Eine Prioritätsbehauptung erfordert gesonderten Literaturabgleich. Die [externen Prüfungen](COLLATZ_RUNDE32_P9_EXTERNE_LEAN_ANALYSE.md) zeigen auch, weshalb ein sauberer Axiombericht alleine die mathematische Reichweite nicht entscheidet.

## 10. Empfohlene nächste Richtung

Zuerst Wörter mit drei oder mehr Tiefen, mehreren Komponenten und einer gezielt frei gelassenen Tiefe untersuchen. Für verschiedene Radien die Spaltengewichte modulo kleiner Teiler vor der vollständigen Schließung vergleichen. Für jede gefundene Trennung das alte Anfangsverfahren parallel laufen lassen. Eine analytisch kontrollierte unendliche Familie wäre aussagekräftiger als viele feste Wörter, die bereits kurz nach dem Start scheitern. Die Suche nach bloßen Dezimalperioden oder einem allgemeinen Wiedergewinnverbot sollte beendet werden.

## Prüfstand

38 neue Lean-Theoreme, insgesamt 432 eigene benannte Theoreme. Vollständiger Build und transitive Axiomkontrolle erfolgreich. Siehe [Lean-Protokoll](COLLATZ_RUNDE32_LEAN_PRUEFUNG.md), [Graph](COLLATZ_RUNDE32_ABHAENGIGKEITSGRAPH.md) und [Rückkopplungen](COLLATZ_RUNDE32_RUECKKOPPLUNGEN.md). Die Einzeltheoreme sind von der vollständigen Übersetzung der festen Wörter zu unterscheiden. Die formale Tao-Arbeit wurde quellenkritisch geprüft, aber nicht vollständig neu gebaut.

## Git-Verifikation

Der [Forschungscommit a565cf76440edbf3677f2078e30e48ede69beb92](https://github.com/Clickybunty/Collatz/commit/a565cf76440edbf3677f2078e30e48ede69beb92) auf `main` umfasst 33 Dateien. Der Push nach `origin/main` war erfolgreich. `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` ergaben unmittelbar danach denselben vollständigen Hash. Keine Commit- oder Pushfehler. Hinweise zur Windows-Zeilenumwandlung waren unkritisch. Drei vorgefundene unversionierte Forschungsdateien blieben unangetastet.

Dieser nachträgliche Prüfvermerk steht in einem eigenen Folgecommit. Dessen Hash lässt sich mit `git log -1 --format=%H -- UEBERGABE_AN_CHATGPT_RUNDE_32.md` am Abschlussstand ermitteln.
