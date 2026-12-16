# Forschungsrunde 30 · Gekoppelte Abstände und Extremfenster

**16. Dezember 2026.** Die gemeinsame ganzzahlige Belegung mehrerer Verschiebungsbahnen kann scheitern, obwohl jede Zeile einzeln lösbar ist. Der Zweitrefferausschluss aus Runde 29 ist jetzt vollständig in Lean bewiesen. Ein universeller Zyklusausschluss bleibt offen.

## 1 · Ausschlusswert des neuen Tests

**MATHEMATISCH BEWIESEN.** Beim primitiven Wort **1111212232** mit sieben Extremtreffern sind sämtliche paarweisen Laufgrenzen und die Kontextgrenzen M02 höchstens 54. Die rationale Schließung hätte Breite zwischen 68 und 69. Zwei Bahnen der Verschiebung um zwei Stellen sind einzeln innerhalb der Breite ganzzahlig belegbar. Mit denselben ungeraden Faktoren verlangen sie **mindestens 88**. Diese Schranke ist für das reduzierte System scharf. [Vollständiger Beweis und Matrix](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md). Keine vollständige kontrahierende Zerlegung mit Wiederholung erfasst dieses Wort, wie [P5](COLLATZ_RUNDE30_P5_SCHNITTGRAPH.md) zeigt.

**MATHEMATISCH BEWIESEN.** Eine [unendliche Familie](COLLATZ_RUNDE30_FAMILIE.md) mit $h=k-1$ trennt die gemeinsame Nullsumme von allen paarweisen Laufgrenzen und M02. Dabei genügt eine Bahn. Das ist keine Familie mit nachgewiesener Notwendigkeit mehrerer Zeilen. Der ältere Anstiegstest D03 schließt sie ebenfalls aus. Die konkrete Trennung bezieht sich auf die verglichenen Tests. Ein erstmaliger Ausschluss gegenüber dem gesamten Katalog oder der Literatur wird nicht beansprucht.

## 2 · Stärkster formaler Satz

**LEAN-VERIFIZIERT.** Für jede primitive positive ganzzahlige Zusatzperiode und jede Wahl globaler Extremstellen gilt
$$\boxed{\#\{0\le j<k:S_v(j)\ge S_u(j)+2\}\ge3.}$$
[Collatz.R30.cycleThree](formal/lean/CollatzFormal/Three.lean) führt dies auf das bestehende Zyklusmodell zurück. Ein enger Restklassensatz und vier Bruchvergleiche ersetzen die Python-Falltabelle. Die kleinen Abstiege sind vom Lean-Kernel geprüft. [Beweisweg](COLLATZ_RUNDE30_P3_LEAN_ABSCHLUSS.md) und [Prüfbericht zu allen 19 Sätzen](COLLATZ_RUNDE30_LEAN_PRUEFUNG.md). Die Faktorformel cycleRun, orbitZero, coupled und die isolierten Matrixgrenzen widthEight und widthTen sind ebenfalls kompiliert.

## 3 · Was sich ohne starre Blockannahmen sagen lässt

**MATHEMATISCH BEWIESEN.** Teilt man das Präfixdifferenzprofil an jedem Wechsel, gilt auf jedem maximalen Lauf $R$ mit $L+1$ Stellen
$$\Delta_{b+i}=2^{m_R+S_L-S_i}3^i n_R,\qquad n_R\in2\mathbb Z+1.$$
Der gemeinsame Faktor ist vorzeichenbehaftet und muss in allen betroffenen Bahnen gleichzeitig passen. Dies erfordert weder eine feste Trefferzahl noch gemeinsame Blockbudgets oder lokale Kontraktion. Die [Produkt- und Profilbilanz](COLLATZ_RUNDE30_P2_TREFFERPROFILE.md) liefert bedingte Kettengrenzen und eine gleiche Summe von $d_j-1$ in jeder Extremverschiebungsbahn. Der [Nennervergleich](COLLATZ_RUNDE30_P4_TEILBARKEIT.md) setzt die minimale gemeinsame Breite zur rationalen Spannweite ins Verhältnis.

**NUMERISCH GEPRÜFT.** [Exakte Wortkontrolle](pruefe_runde30.py) für beide kleinen Beispiele sowie eine Instanz mit 971 Stellen, 970 Treffern und Mindestwert zwischen 1021 und 1022. Diese Instanz illustriert den Familienbeweis. Sie ist keine ganzzahlige Collatz-Periode.

## 4 · Grenzen und Gegenmodelle

**WIDERLEGT.** Das unbeschränkte homogene System allein kann keinen positiven rational geschlossenen primitiven Kandidaten ausschließen. Die gekürzten Zähler liefern stets ungerade ganzzahlige Faktoren. Reine Paritäts- und Rangtests ohne Größen- oder Ankerinformation sind daher unzureichend. Beim Achterwort reichen schon ältere Kontextgrenzen zum Ausschluss. Das Bestehen einzelner Nullsummen garantiert keine gemeinsame Lösung, wie das Zehnerwort zeigt.

## 5 · Die verbleibende Beweislücke

**OFFEN.** Eine von G03 unabhängige Garantie fehlt, dass für jedes verbleibende Wort mindestens eine Verschiebung keine zulässige gemeinsame Belegung besitzt. Bei vielen kurzen Läufen und großer Breite können die erlaubten Faktoren sehr zahlreich sein. Die Gleichungen verlieren insbesondere an Laufgrenzen den genauen affinen Zusammenhang. Die vollständige Wiedereinsetzung aller Schritte rekonstruiert die bekannte Teilbarkeitsfrage. Auch ein Ausschluss aller zusätzlichen Perioden würde unbeschränkte Bahnen gesondert offenlassen.

[Beratung](FORSCHUNGSBERATUNG_RUNDE_30.md) · [Rückkopplungen](COLLATZ_RUNDE30_RUECKKOPPLUNGEN.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_30.md)

## Git-Nachweis

Der [Forschungscommit 61e641369443935991edbabf0a4c6f0bebf064b8](https://github.com/Clickybunty/Collatz/commit/61e641369443935991edbabf0a4c6f0bebf064b8) enthält alle 18 Dateien dieser Runde. Der Push von main an origin (Clickybunty/Collatz) auf main war erfolgreich. Der lokale HEAD und die direkte Abfrage von refs/heads/main ergaben dieselbe vollständige SHA. Die drei bereits vorhandenen unversionierten Forschungsdateien blieben unangetastet. Der Folgecommit ergänzt allein diesen Nachweis.
