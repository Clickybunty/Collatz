# Übergabe · Runde 13

**Gemeinsame Erfüllbarkeit OFFEN.** Die vollständige Modellfrage ist äquivalent zur Existenz eines weiteren primitiven positiven ganzzahligen Zyklus. Die Resultate gelten ohne rechnerische Untergrenze für N. Es gab keine Simulationen und keine Wort- oder Kandidatensuche.

## Ergebnisse nach mathematischer Tragweite

1. **Universelle Wiederholung.** Q01 erzwingt ein wiederholtes geordnetes Paar. Die Summe der Paarkosten reduziert die einzige mögliche Ausnahme auf eine erzwungene zyklische Struktur. Die Kongruenz modulo 13 schließt diese Struktur aus. Q02 liefert drei Spannen mit identischen Randzeugen. Damit gelten E07, I01, der untere Teil von I05, M02 und N09 tatsächlich an gemeinsamen Stellen. Eine resonante Verbindung ist nicht nachgewiesen.
2. **Gemeinsame Schwelle.** Q03 packt alle Anstiegsstarts. Q05 misst die Auf- und Abstiege mit zwei logarithmischen Gewichten. Q10 bindet die Belegung an Rang und Lücke derselben Schwelle. Bei beschränktem Höhenverhältnis müssen linear viele Phasen denselben Schnitt queren. L04 und P07 übertragen dies auf Momentenverlust und verbleibende Zeitverschiebungen.
3. **Familien.** Nach Q06 gilt $2^A/3^k\to1$ genau dann, wenn die Summe der Kehrwerte der lokalen Minima gegen null geht. Dazu ist keine beschränkte Höhe nötig. Dieselbe Aussage gilt für das Verschwinden der reziproken Masse der gesamten gewöhnlichen Periode. Keine Familie wird als existent vorausgesetzt.
4. **Bedingte Aktivierungen.** Q04 verbindet Dreieranstiege mit der Anzahl der Zweien und aktiviert unter $8M<27N+19$ den Spezialfall $T=2$ von P10. Q09 bindet den Exponententeiler an die Höhe. Q08 zeigt über K02, dass $4M<9N+5$ allein in Z beide Höhenannahmen von N04 liefert. Beide Abstiegsphasenlängen kommen dann wirklich vor. J07, M05, N01–N02 und die endlichen Teile von P01–P04 greifen. P05 behält seine Größenprüfung. Q07 bündelt die komplementären Teilerbedingungen aller Schnitte, die ggT-Gleichheit ist keine unabhängige Rückkehr.
5. **Korrektur.** Der Audittext zu P10 verwechselte hinreichend und notwendig. Das formale Gegenbeispiel $(1,3,4)$ hat $T=2$ ohne Exponent 2. Der frühere Satz selbst bleibt erhalten. Der Graph trennt bei E03 die Herleitung vom Wortkriterium und bei P01 und P05 die Zusatzannahmen vom Zyklus.

## Umfang und Grenzen

Das [Einzelregister](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md) erfasst alle 121 bisherigen IDs. Nach jeweils einer Hauptrolle sind es 56 universelle, 26 bedingte, eine konstruktionsbezogene, 34 definitorische, identische oder äquivalente und vier offene oder widerlegte Aussagen. Die [Aktivierungsmatrix](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_13.md) behandelt die 26 Fälle einzeln. Der [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) enthält mit [Q01–Q10](COLLATZ_NEUE_NOTWENDIGKEITEN_RUNDE_13.md) jetzt 131 Einträge. Q08 ist bedingt. Die anderen neun enthalten jeweils eine universelle Aussage mit teils bedingten Folgerungen. Die Zahl unabhängiger Gesetze ist unbekannt. Die Einzelprüfung benutzt bestehende Beweise samt den dort dokumentierten externen Voraussetzungen für N03. Die neuen Beweise sind elementar.

**Verträglich in Teilmodellen** sind gemeinsame ganzzahlige Fenster auf einer offenen Anstiegsstrecke und eine rationale affine T3-Schleife mit konsistenter eigener Rangordnung. **Unverträglich** sind unter Z vollständig verschiedene Paare, der affine T3-Hinweg zu M sowie die im [Modellbericht](COLLATZ_GESAMTVERTRAEGLICHKEIT_RUNDE_13.md) abgegrenzten Verstöße gegen Q04, Q08 und Q10. Diese Fälle decken nicht alle möglichen Perioden ab.

**Nächste Prüfung.** Untersuchen, ob die Randzeugen aus Q02 eine maximale Schwelle aus Q05 überqueren müssen oder ob beide Gruppen getrennt bleiben können. Danach die Resonanzprämisse von I05 an denselben Verbindungswegen prüfen. Eine vollständige logische Ableitung aller denkbaren Verknüpfungen wird nicht behauptet.

## Versionierung

Ausgangspunkt war der bestätigte Branch main bei 6d52e01fc45cca70e6aaeca09ce1239c67898094. Die bereits unversionierten Dateien FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md, FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md und FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md bleiben außerhalb des Commits. Neben den acht beauftragten Dateien enthält die Revision die ausdrücklich markierte Korrektur im Audit der Runde 12.
