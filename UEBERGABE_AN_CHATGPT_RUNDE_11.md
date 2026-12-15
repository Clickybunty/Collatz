# Übergabe an ChatGPT – Runde 11

[Gesamtsystem und 111 Klassifikationen](COLLATZ_GESAMTSYSTEM_RUNDE_11.md) · [Gemeinsame Erfüllbarkeit](COLLATZ_GEMEINSAME_ERFUELLBARKEIT_RUNDE_11.md) · [Beweise P01–P10](COLLATZ_SYNERGIEN_GESAMTSYSTEM_RUNDE_11.md) · [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Gegebenheiten](COLLATZ_GEGEBENHEITEN_REGISTER.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md)

## 1. Entscheidung über das Gesamtsystem

**ÄQUIVALENT ZUM URSPRUNGSPROBLEM und OFFEN.** Ein einziger positiver ganzzahliger Zeuge müsste alle anwendbaren Beziehungen erfüllen. Das vollständige Wortkriterium G03 ist bereits gleichwertig mit der gesuchten Existenz. Die Hinzunahme bewiesener Folgen ändert die Lösungsmenge nicht. Weder die Existenz eines weiteren Zyklus noch ein universeller Widerspruch wurde gezeigt. Für Einzelperioden wurden keine Familiengrenzwerte vorausgesetzt. Beide Bereiche unterhalb und ab $2^{73}$ sind ohne Verwendung einer Verifikationsgrenze eingeschlossen.

## 2. Die aussagekräftigsten neuen Bedingungen

**BEWIESEN.** Für $0<\delta=M-2N<N/2$ bestimmen $j=v_3(\delta)$ und $w=v_2(3\delta-1)$ die beiden Vergleichstiefen und Halbierungssummen. Insbesondere ergibt P02

$$
h=\lfloor\log_3((5/3)2^{w-2})\rfloor,\qquad
m_j=\lfloor\log_2((7/3)3^j)\rfloor .
$$

Die erste Formel präzisiert N01 mit zusätzlichen Größendaten. Die bloße Summenbedingung in N01 allein blieb zu schwach. P01 verlangt für beide Extremwege mehr als $\max(j,h)$ Schritte. P03 zwingt gemeinsame Zeitpositionen zu bestimmten Rangketten und konstanten Summen bei jeder Zerlegung desselben Weges. P05 fixiert unter zwei ausdrücklich genannten Zusatzgrenzen sogar alle inneren Exponenten und schränkt Überlappungen durch eine einheitliche Ordnung der gebrochenen Anteile ein.

## 3. Gegebenheiten, Abhängigkeiten und Synergien

- **P04.** Jeder Umlauf der Verschiebung um den Extremabstand muss mindestens einen Rangabstieg enthalten. Ein einziger Abstieg insgesamt würde zur verbotenen Rangrotation führen. Für eine gedachte Familie im engen Bereich geht der Anteil der beiden Vergleichsfenster gegen null. Dann können sie schließlich höchstens auf einem Extremweg überlappen.
- **P06 und P07.** Ein- und Austritte überlappender Teilmengen sind gekoppelt. Die ganze Familie zeitlich verschobener Rangmatrizen teilt sich dieselben Querungssummen. Abstände am Extremversatz beanspruchen einen quantifizierten Teil der globalen Summe von Abstandsquadraten.
- **P08.** Jeder Auswahl von Abstiegsphasen müssen gleichzeitig ausreichend hohe verschiedene Gipfel und verschiedene Folgetäler zur Verfügung stehen. Dies verstärkt die Einzelkapazitäten N07 auch bei ungleichmäßiger Verteilung.
- **P09.** Die feste Einheit erzeugt in verschobenen Koordinaten einen strikten Verlust gegenüber der größtmöglichen freien Produktanordnung. Die Teleskopgleichung selbst ist keine weitere Schließungsbedingung.
- **P10.** Der normierte Differenzenteiler ist durch die Unterschiede der Exponenten beschränkt. Wenn 1 und 2 vorkommen, beträgt er genau 2. Die resultierende Ganzzahligkeitsprüfung über die Rotationsdifferenzen ist in diesem Bereich äquivalent zu G03.

## 4. Welche Teilbedingungen passen zusammen?

**ERFÜLLBAR IM ABGESCHWÄCHTEN MODELL.** T1 liefert echte offene Abschnitte mit exakten Bewertungen. T2 liefert eine Familie rational geschlossener primitiver Schleifen mit Minima über 1. T3 zeigt, dass sogar überlappende Vergleichsfenster, die Rangordnung innerhalb der Exponentengruppen, strikte Präfixmittel, die relevanten Wegsummen und isolierte Bewertungsbedingungen zugleich formal passen können.

**UNVEREINBAR unter Zusatzannahmen.** T1 mit reinem Anstieg kann nicht schließen. T2 scheitert an Ganzzahligkeit. In T3 ergibt der konkrete affine Hinweg $16M=27N+23$, was für $N\ge7$ der Forderung $M>2N$ widerspricht. Die Konflikttabelle führt weitere hinreichende, jeweils bedingte Konflikte auf. Es gibt keinen Schluss von einem dieser Beispiele auf alle möglichen Perioden.

## 5. Katalog und externe Prüfung

Der Katalog enthält jetzt **121 IDs**. Die 111 bisherigen wurden vollständig klassifiziert. Die 10 Ergänzungen sind P01–P10. Nach dem bisherigen Typensystem enthalten 87 Einträge eine notwendige Folgerung im jeweils genannten Geltungsbereich, davon 71 ausschließlich mit Typ N und 16 mit gemischten Rollen. Weitere 15 sind ausschließlich als Identität oder Definition erfasst, 14 ausschließlich als Äquivalenz, einer als hinreichender Konflikttest und vier als Hypothese. O01 und O02 sind im jeweiligen Vergleichsmodell widerlegt, O03 und O04 offen. Die Anzahl ist keine Zahl unabhängiger und gleichzeitig unbedingter Voraussetzungen. Die Klassifikation führt die genauen ID-Zuordnungen und Anwendungsregeln.

Die für N03 verwendete Produktfassung von Matveev wurde mit [Theorem 2 bei Ddamulira, Gómez und Luca](https://arxiv.org/pdf/1707.07519#page=4) und [Theorem 3 in Mathematica Bohemica](https://www.dml.cz/bitstream/handle/10338.dmlcz/148061/MathBohem_145-2020-1_3.pdf#page=7) abgeglichen. Der Beweisbericht prüft Feldgrad, Höhen, Nichtverschwinden, Exponentengrenzen, Konstante und beide Übertragungen. Die Verwendung eines publizierten Satzes ersetzt keinen eigenen Beweis dieses Satzes. Der neue Familienabschluss in P04 kann alternativ mit der Annahme $k/\log N\to\infty$ gelesen werden. Die anderen neuen endlichen Schlüsse sind elementar. Keine alte ID wurde überschrieben oder als fehlerhaft verworfen.

## 6. Offene Anschlussfragen

1. Kann auf einem einzelnen kurzen Weg die Ordnung der gebrochenen Anteile aus P05 gleichzeitig mit der absoluten affinen Höhe aus 02 erfüllt sein? T3 zeigt, warum beides verlangt werden muss.
2. Wie stark lassen sich die Zusatzgrenzen von P05 mithilfe der exakten Summen P02 abschwächen?
3. Welche Überlappungen von Rangmengen mit nur einem Austritt werden durch die Rückwärtsklassen aus M01 erzwungen oder verboten?
4. Lässt sich die tatsächliche Zuordnung von hohen Gipfeln und Folgetälern in P08 mit dem Produktverlust P09 verbinden, ohne dieselben Werte zweimal frei zu sortieren?

## Git und Reproduzierbarkeit

Ausgangspunkt auf main war ceeb1846596d81cd1c6bf4cef3665060c549aacf. Technische Abgleiche der Dokumente bestätigten 111 eindeutige historische IDs im Gesamtsystem und je 121 übereinstimmende eindeutige IDs in Katalog und Gegebenheitenregister. Die mathematische Untersuchung verwendete keine Simulation, Enumeration oder Kandidatensuche. Drei bereits vorhandene unversionierte Dateien blieben außerhalb des Arbeitsumfangs.

- FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md
- FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md
- FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md

**Verifiziert.** Der [Forschungscommit a048c00723f08df77c652f5c5c14893cf03daee9](https://github.com/Clickybunty/Collatz/commit/a048c00723f08df77c652f5c5c14893cf03daee9) wurde nach `origin/main` übertragen. Der direkte Abruf von `refs/heads/main` und der lokale HEAD ergaben denselben Hash. Die Differenz zur Basis enthielt genau drei erweiterte und vier neue Dateien, ausschließlich hinzugefügte Zeilen. `git diff --check` meldete keine Fehler. Beim Vormerken wies Git auf die lokale LF/CRLF-Konvertierung hin. Es blieben keine offenen versionierten Änderungen. Die drei zuvor unversionierten Dateien bestanden weiterhin. Der Prüfvermerk folgt in einem separaten Dokumentationscommit.
