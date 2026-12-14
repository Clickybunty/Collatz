# Übergabe an ChatGPT – Runde 9

[Erweiterter Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md) · [Beweise](COLLATZ_NEUE_VORAUSSETZUNGEN_RUNDE_9.md) · [Synergien](COLLATZ_SYNERGIEN_RUNDE_9.md)

Die 85 alten Einträge bleiben unverändert. K01–K06, L01–L05 und M01–M05 ergänzen den Katalog auf 101 Einträge. Darunter sind auch Identitäten, lokale Kriterien und Folgerungen. Die Zahl zählt keine unabhängigen Gesetze. Die Runde verwendet ausschließlich theoretische Herleitungen ohne Kandidatentests oder Rechengrenzen.

## 1. Neue Voraussetzungen

**BEWIESEN.** Für $\delta=M-2N$ gilt $N\le4\delta\,3^{v_3(\delta)}\le4\delta^2$. Ist $0<\delta<N/2$, gehe von beiden Extrema zunächst einmal rückwärts. Ab diesem Paar stimmen die eingehenden Exponenten genau $v_3(\delta)-1$ weitere Schritte lang überein. Das nächste Paar hat verschiedene Eingänge. Der Index dieses Paars, von den Extrema aus gezählt, ist $j=v_3(\delta)$. Maßgeblich ist, dass in diesem Bereich nur die Exponenten 1 und 2 vorkommen. M04 enthält beide Abschätzungsrichtungen und den exakten Teilbarkeitsnachweis.

L01 liest die örtlichen Extrema aus dem Profil der Rangschwellen ab. M01 und M02 beschränken beidseitige Kontexte auf zwei gehobene Restklassen und eine gemeinsame lokale Spanne. M05 gibt in schmalen Perioden die Gipfelklasse und Phasenzahl vor.

## 2. Verschärfte Bedingungen

**BEWIESEN.** J06 wird durch K02 und M04 zu $M\ge2N+\max(15,\sqrt N/2)$. K04–K06 verschärfen D06 und V7 über getrennte Gipfel- und Talabstände. M03 quantifiziert den weiteren Verlust bei Zusatzhalbierungen. L02 und L04 quantifizieren J03–J05 über tatsächlich überschrittene Lücken. K03 trennt die zeitlichen Budgets zwischen den Extrema.

## 3. Produktive Kombinationen

Der Austausch von Vorgängern über mehrere Rangschwellen und die exakten Zweierbewertungen aus Runde 7 liefern gemeinsame Untergrenzen für gewichtete Änderungen. Das Produkt über lokale Phasen entkoppelt die Reihenfolge der Talhöhen, während die Position der Zusatzhalbierungen im einzelnen Abstieg erhalten bleibt. Die beiden Sichtweisen lassen sich deshalb gemeinsam verwenden.

## 4. Mehrstufige Ketten

- Minimumsklasse und letzte Kante → K01 → Vergleich beider Vorgänger in K02 → gemeinsame Grenze mit M04.
- Gipfelklassen und Phasenlängen → K04 → sortierte Produkte K05 → Häufigkeiten K06 und positionsabhängiger Zusatzterm M03.
- Schwellenprofil L01 und Austausch V4 → L02 → gemeinsame Momentengrenzen L04 mit L03.
- Extremzonen L05 und kleine relative Breite → exakte Rückwärtstiefe M04 → gemeinsame Grenzbedingungen mit M05.

## 5. Kombinationen ohne zusätzlichen Test

Die vollständige Bruchrekonstruktion und die affine Schlussgleichung bleiben äquivalent. Die ungewichtete Summe von Rangänderungen verschwindet für jede Permutation. Der Schluss von Präfixmitteln auf paarweise Monotonie ist für abstrakte Listen **WIDERLEGT**. Überlappende Mindestabstände dürfen nicht addiert werden.

## 6. Noch wenig untersuchte Bereiche

Interessant sind die simultanen Restklassen mehrerer verschiedener Kontexte in derselben Ranggruppe, die genaue Lage der inneren Schwellen mit vielen Querungen und die Verteilung der Zusatzhalbierungen über benachbarte Abstiege. Der bisherige Katalog klassifiziert diese Möglichkeiten nur teilweise.

## 7. Offene Beziehungen

**OFFEN.** Für eine gedachte Familie mit $M/N\to2$ müssen $v_3(\delta)\to\infty$ und $s/k\to2-\log_2 3$ gelten. Zudem gilt die obere Dichtegrenze aus M05. Ob diese Anforderungen gemeinsam erreichbar sind, bleibt offen. Eine wachsende additive Differenz erzwingt für sich allein keine feste relative Lücke. Ein allgemeiner Ausschluss und die Vollständigkeit des Katalogs sind nicht bewiesen.

## 8. Konkrete nächste Kombinationen

1. Am ersten abweichenden Rückwärtspaar aus M04 die Parität der beiden Eingänge mit der Lage der einfachen und doppelten Abstiege aus M05 koppeln.
2. Für Rangintervalle mit vielen Querungen die Intervalle aus M01 und die ungeraden Vielfachen aus L03 zugleich einsetzen. Prüfen, wann L02 dadurch eine weitere ganze Halbierung verlangt.
3. Den tatsächlichen Positionsverlust M03 zwischen aufeinanderfolgenden Gipfeln mit den Zeitbudgets K03 vergleichen.

## Git und Arbeitsumfang

Bestätigter Ausgangsstand auf main war 38d0c1bff695b9924da1fee2cdd3753aaacfce44. Die vier Grundlagen aus Runde 8 wurden verwendet. Katalog und Graph sind erweitert, die beiden übrigen Grundlagen bleiben unverändert. Keine alte ID wurde korrigiert oder entfernt. Drei schon vor der Runde unversionierte Dateien bleiben außerhalb des Commits.

- FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md
- FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md
- FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md

**Verifizierter Forschungsstand.** [Commit 3b8d5409a1842be546be136a9e3e984e60d6f0f7](https://github.com/Clickybunty/Collatz/commit/3b8d5409a1842be546be136a9e3e984e60d6f0f7) wurde nach `origin/main` übertragen. Der direkte Abruf von `refs/heads/main` ergab denselben Hash wie der lokale HEAD. Die Differenz zur Ausgangsversion umfasst genau fünf Dateien mit ausschließlich hinzugefügten Zeilen. Alle 16 neuen Katalogkennungen stimmen mit den Beweisüberschriften überein. `git diff --check` meldete keine Fehler. Git wies auf die lokale Zeilenendenkonvertierung von LF nach CRLF hin. Es blieben keine offenen Änderungen an versionierten Dateien. Die drei oben genannten unversionierten Dateien bestanden weiterhin. Dieser Prüfvermerk folgt in einem separaten Dokumentationscommit.
