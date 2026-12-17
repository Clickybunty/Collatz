# Übergabe an ChatGPT · Runde 34

Projektleitung Stevan Menicanin · [Abschluss mit allen Nachweisen](COLLATZ_RUNDE34_ABSCHLUSS.md)

## Antworten auf die zwölf Abschlussfragen

1. **L4 ist erfüllt.** Die beiden [vollständigen Wörter](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md) haben je zwei gemischte Hälften mit je zwei Schritten. Beide besitzen getrennte exakte Wege, nach Entkopplung einen nichtnegativen gemeinsamen Weg und vor der Vorzeichenprüfung mehrere gekoppelte Tupel. Jede Koordinate erreicht sogar einen strikt positiven Wert.
2. **Die Eins** erzeugt den strikt positiven relativen Zuwachs. Bei ganzzahligen Modellfehlern ist dies genau die Forderung e mindestens null. Auf echten Schritten ist e immer null. Das Vorzeichen trennt die Relaxationen und erklärt allein keine allgemeine Rückkehrbarriere.
3. **Minimalität** hängt von der Zerlegung ab. Auf S genügen zwei Vorzeichen, beide sind nötig. Mit festen Boxen genügen in B eine Bindung und zwei Vorzeichengruppen. In A sind beide Bindungen und beide Vorzeichengruppen notwendig. [Gegenzeugen](COLLATZ_RUNDE34_SYNERGIEN.md).
4. **Fall A** hat N=37103, Fenster 1313 und sechs Tupel. Das Gewicht (1,1) liefert maximal −24.
5. **Fall B** hat N=16367, Fenster 1221 und genau (−12,72), (48,−72). Der Mittelwert (18,0) verbietet ein gemeinsames Gewicht. Zwei Paritätszweige genügen.
6. **Die Mindestweite wirkt lokal.** In B erzwingt die gerundete Mitte Fehler höchstens null bzw. mindestens 24 bei derselben Komponente. [Ableitung](COLLATZ_RUNDE34_L3_GITTERWEITEN.md).
7. **Ebene B ist erreicht** unter zwölf Anfangsschritten, D03 in der globalen Höhe, vollständigem globalem M02, maximal sechs Einsen, Bilanz und Resten modulo 5 und 7. Der erste Fehler liegt bei Index 13 bzw. 12. Der direkte innere Test kostet nur 18 bzw. 6 Schrittversuche. Kein Vorteil gegenüber allen Altverfahren.
8. **Unendliche Familien** entstehen für beide Fälle durch [Progression und wechselnde Wortlänge](COLLATZ_RUNDE34_L5_TRANSFER.md). Das probabilistische Argument kontrolliert die Wiederholungen für jede der 35 möglichen Restkorrekturen. Die Klassen bestehen die benannten Filter und scheitern an längeren Präfixen.
9. **Überlebende** brauchen gleichzeitig genügend Breite für Wiederholungen, kompatible gerichtete Klassen, gemeinsame Mittelzustände und bei jeder Bindung vereinbare Fehlerbudgets. Echte Zyklen liefern den gemeinsamen Nullvektor. [Ausnahmeklassen](COLLATZ_RUNDE34_AUSWEICHBEDINGUNGEN.md).
10. **Lean** prüft 26 neue Theoreme, darunter den Ausschluss direkt für Cycle unter den B-Daten. Die 306er-Filterlisten und der variable Familienbeweis sind nicht vollständig formalisiert. [Typen und Grenzen](COLLATZ_RUNDE34_LEAN_PRUEFUNG.md).
11. **Bestätigt** ist die gemeinsame Wirkung positiver Mindestzuwächse auf Gittern. **Präzisiert** ist die bewegliche 100-Prozent-Marke. **Widerlegt** ist die Vollständigkeit einer einzigen Gewichtung. Striktes Wachstum allein verhindert keine rationale Rückkehr. Das alte Verbot wiedergewonnener Startteiler bleibt durch 31 und 671 widerlegt.
12. **Nächster Versuch** ist ein [wachsender exakter Anfang und Rückweg](COLLATZ_RUNDE34_FEHLENDES_LEMMA.md) mit echtem Zwischenraum und positionsweisen D03-Grenzen. Die jetzigen Beispiele erfüllen diese Verstärkung nicht.

## Git

Ausgangsstand 712ffe107f956e2a0b2ba7d76d7f293a3b800bc4 auf main. Der [Forschungscommit 8006ef062a54feb4e2977112ebbdd169d2846a96](https://github.com/Clickybunty/Collatz/commit/8006ef062a54feb4e2977112ebbdd169d2846a96) umfasst 34 Dateien und wurde erfolgreich nach origin/main gepusht. Git rev-parse HEAD und git ls-remote origin refs/heads/main ergaben unmittelbar danach denselben vollständigen Hash. Keine Commit- oder Pushfehler. Der erste Remote-Abruf in der Sandbox scheiterte am Netzwerkzugriff, der freigegebene Abruf gelang. Die fünf vorgefundenen unversionierten Texte blieben unangetastet. Dieser Vermerk wird separat versioniert und der abschließende Stand in der Antwort verifiziert.
