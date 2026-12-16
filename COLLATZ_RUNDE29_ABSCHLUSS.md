# Forschungsrunde 29 · Extremfenster und neutrale Abschnitte

**16. Dezember 2026 · Ergebnis gegenüber [Runde 28](COLLATZ_RUNDE28_ABSCHLUSS.md).** Für jede primitive Periode aus verschiedenen positiven ungeraden Collatz-Zuständen mit Minimum $N>1$ gibt es **mindestens drei** Längen $0\le j<k$, für die die Halbierungssumme ab dem Maximum diejenige ab dem Minimum um mindestens zwei übersteigt.

## 1 · Ausschluss

**MATHEMATISCH BEWIESEN mit endlicher exakter Rechnung.** Runde 28 lieferte mindestens zwei Treffer. [P1](COLLATZ_RUNDE29_P1_E08.md) und [P2](COLLATZ_RUNDE29_P2_HOEHEN.md) schließen jetzt genau zwei aus, ohne die Größe der beiden Vorsprünge vorzugeben. Die Verlustgewichte beschränken die Zahl der Unterbrechungen neutraler Läufe. Der zyklische Produktvergleich begrenzt die relative Breite. Gemeinsame Tiefen erzwingen in den Läufen exponentiell wachsende Mindestabstände. Das gibt $k=O(\log N)$ im Zweitrefferfall. Matveev und rationale Intervalle führen auf einen endlichen Bereich. Der kurze Weg benötigt nur eine Tabelle bis 99. Die zweite Kontrolle reicht bis 10 000. Beide nutzen dieselbe analytische Reduktion und dieselben 66 kleinen Abstiegszeugen.

Der Beweis benutzt weder die vorausgesetzte Nichtteilbarkeit von Rotationszählern noch eine externe Periodenuntergrenze. Er schließt eine Profilklasse beliebiger Länge aus. Eine Prioritätsbehauptung gegenüber der Literatur oder eine Verbesserung eines allgemeinen Längenrekords ist damit nicht verbunden.

## 2 · Formale Ergebnisse

**LEAN-VERIFIZIERT.** [13 Sätze](COLLATZ_RUNDE29_LEAN_PRUEFUNG.md) einschließlich ganzzahliger Längenform, gewichteter Verlustschranke, zyklischem Produktvergleich, Dichteungleichung und Endpunktabstand. Der vollständige Ausschluss oben ist kein durchgehend maschinengeprüfter Lean-Satz. Das [Prüfprogramm](pruefe_runde29.py) verwendet ganze Zahlen und rationale Brüche.

## 3 · Zusätzliche notwendige Bedingungen

**MATHEMATISCH BEWIESEN.** Für eine feste positive Projektkonstante $\gamma\le1$ gilt [die Wachstumsgrenze](COLLATZ_RUNDE29_TREFFERZAHL.md)
$$h\ge\frac{3\gamma}{10(2+\gamma)}\min(N,k).$$
Für jedes gemeinsame Wort der Länge L und Summe S gilt mit dessen Präfixsummen $S_i$ und dem [Verbindungsfaktor F](COLLATZ_RUNDE29_P4_TEILBARKEIT.md)
$$q(M-N)\ge2F\max_{0\le i\le L}3^i2^{S-S_i}.$$
Die Zwischenstellen können eine Verletzung aufdecken, die der reine Endtest übersehen würde. [P3](COLLATZ_RUNDE29_P3_BLOCKMUSTER.md) trennt die Existenz gemeinsamer Wörter von der Ergänzbarkeit im Schnittgraphen.

## 4 · Gegenproben

**WIDERLEGT.** Die Erweiterung auf rationale Umläufe scheitert an 113 mit Profil $(0,2,2)$. Die automatische Überdeckung durch kontrahierende Blöcke scheitert auf Wortebene auch für zwei vorgegebene gleiche kontrahierende Kanten an der Restlücke in 2123. Die vorgeschlagenen Hauptungleichungen selbst bestanden die Prüfung.

## 5 · Offene Grenze

**OFFEN.** Bei vielen Treffern und kurzen gemeinsamen Stücken ist weder eine Verletzung der Breitenbedingung noch eine vollständige kontrahierende Überdeckung mit ausreichender Kostengrenze erzwungen. Bisher fehlt eine obere Schranke für die Trefferzahl, die allgemein mit ihrer Untergrenze kollidiert. Dies lässt weitere positive Zyklen als offene Frage bestehen. Auch ein universeller Zyklusausschluss würde unbeschränkte Bahnen gesondert offenlassen.

[Beratung](FORSCHUNGSBERATUNG_RUNDE_29.md) · [Rückkopplungen](COLLATZ_RUNDE29_RUECKKOPPLUNGEN.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_29.md)

## Git-Nachweis

Der [Forschungscommit 20093391a189a1742d43dcadf0c04e3a6889508f](https://github.com/Clickybunty/Collatz/commit/20093391a189a1742d43dcadf0c04e3a6889508f) umfasst 16 Dateien. Der Push von main an origin (Clickybunty/Collatz) auf main war erfolgreich. Die direkte Abfrage von refs/heads/main ergab dieselbe vollständige SHA wie der lokale HEAD. Die drei bereits vorhandenen unversionierten Forschungsdateien blieben unangetastet. Der Folgecommit ergänzt allein diesen Git-Nachweis.
