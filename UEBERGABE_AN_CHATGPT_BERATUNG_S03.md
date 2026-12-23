# Beratung S03 · Beratungsergebnis für ChatGPT und Stevan Menicanin

**Entscheidungsvorlage.** Den reinen Viereranspruch aus dem endgültigen Beweisziel entfernen. Das minimale Gegenmodell steht im [Modellbericht](COLLATZ_S03_GEGENMODELL_306_VORPRUEFUNG.md). Die gemeinsame Frage nach Paar oder Vierer bleibt offen. Die Gruppe identischer Kerne beim 306er-Wort erklärt sich vollständig durch den [erweiterten Transport](COLLATZ_S03_SYNCHRONISATION_VORPRUEFUNG.md). Die Formeln zur Asynchronie ausschließlich mit dem korrigierten Faktor verwenden.

Der nächste prüfbare Schritt ist der Transfer eines nachgewiesenen Paarsummenüberschusses auf eine Mindestzahl erhöhter Stellen. Eine allgemeine positive Dichte solcher Fenster ist nicht bewiesen. S01-Hülle und S02-Gesamtzertifizierung sind separat zu planen. S03 bleibt bis zur ausdrücklichen Freigabe zurückgestellt. V01-B bleibt bei T0051, V01-C, V01-D, M03 und Runde 52 bleiben unberührt.

### Reproduktion

Basis fb2323e50497eccff7fea8e83f2b4da8e3841eca, main. In einer entpackten Kopie oder im Repository mit Python 3.11 oder neuer ohne Optimierung ausführen. Die beiden S02-Eingaben im Archiv sind unveränderte Lesekopien. Die Skripte schreiben ausschließlich eigene Ergebnisdateien.

    python -B beratung03/model.py
    python -B beratung03/windows.py
    python -B beratung03/check.py
    python -B beratung03/bounds.py

model.json enthält Abstände, Bewertungen, alle erfolgreichen Indizes und vier Störungen. Die ersten beiden Indizes bilden die kleinere Paarsumme. windows.json enthält die Spaltenprofile, zehn lokale Tauschproben und die kleine Stichprobe nach Längen. checks.json liefert die vollständigen kleinen Gegenprüfungen und den Vergleich bei valley306. bounds.json prüft die beiden lokalen Schranken. Keine Dezimalzahl entscheidet einen Test. Die Berechnung verwendet beliebig große Ganzzahlen und zur zweiten Rangprüfung rationale Zahlen.

Das ZIP enthält ein internes SHA256SUMS, außen steht die SHA-256-Datei. beratung03/package.py prüft das Paket im Repository mit normalisierten LF-Texten. Mit build wird es neu erzeugt. Die erste direkte Remoteabfrage wurde durch die Netzisolation blockiert. Die zugelassene Wiederholung bestätigte den Basiscommit. Ein nicht erreichbarer Literaturabruf ist in der Bibliografie vermerkt. Die numerische Verifikation ist keine unabhängige Kernelprüfung. Keine Aussage über die vollständige Collatz-Vermutung.
