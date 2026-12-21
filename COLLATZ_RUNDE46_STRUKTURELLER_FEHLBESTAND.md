# P10 · Quantitative Untergrenze für neue Zustände

**Satz.** X sei endlich, ungerade, min X≥4 000 000, U auf X injektiv, k=|X|. Für jedes reelle Y>0 sei m die Anzahl der Elemente von X in [Y,21Y/20]. Dann

    665m − 47k ≤ 47·618 · |U(X)∖X|.

Insbesondere erzwingt linke Seite >0 mindestens k+1 Zustände in X∪U(X), bei größerem Defizit mindestens k+ceil((665m−47k)/(47·618)). Keine Schließungsvoraussetzung.

**Beweis.** Der interne Graph hat Ein- und Ausgangsgrad höchstens eins. Er zerfällt in Kreise und offene Wege einschließlich Einzelpunkten. Jeder Weg hat genau ein ausgehendes externes Bild, und diese Bilder sind verschieden. Auf Kreisen ist die linke Seite nichtpositiv nach zyklischer Fensterzählung. Auf einem Weg zerlege ab der ersten Quelle in volle 665er-Blöcke und einen Rest von r<665 Quellen. Jeder volle Block trägt höchstens null bei. Auch ein kürzerer Rest hat höchstens min(r,47) Treffer, da der Phasenbeweis nur Zeitdifferenzen ≤664 benutzt. Somit beträgt sein Beitrag höchstens 665 min(r,47)−47r≤47·618. Summieren beweist den Satz.

**Verstärkung.** Für endlich viele disjunkte Bänder und nichtnegative Gewichte kann man die Ungleichungen gewichtet summieren. Dabei ist die rechte Seite ebenfalls mit der Gewichtssumme zu multiplizieren. Für eine konkrete Menge ist das Maximum der einzelnen normierten Defizite mindestens so stark wie ihr gewichtetes Mittel. Ein Bonus durch Doppelverwendung derselben Wegenden wäre falsch.

## Matching und Schnitt

Bei vorgegebenen Bildmengen Γ(x) für eine primitive Belegung fordert jede Teilmenge W mindestens |W| verschiedene Ziele. Sonst fehlen |W|−|Γ(W)| Plätze. Das folgt direkt durch Injektion und ist der notwendige Teil der Hall-Bedingung. Für exakte deterministische Kanten sind interne Kollisionen ein Hindernis für Permutationen, nicht für beliebige abgeschlossene Mengen. Auf gelockerten Kanten prüft ein bipartites Matching nur die Möglichkeit disjunkter Kreise. Eine einzelne Periode, identische Zahlen an den Schnitten und zeitliche Kompatibilität fehlen. Bei Flussvariablen für einen Umlauf müssen Eingang und Ausgang jedes Knotens übereinstimmen. Multiplikation mit einem Potential und Summation gibt null. Ein strikt gerichteter Schnitt ohne Rückfluss widerlegt jede Belegung, die ihn queren muss.

Die obige Ungleichung ist ein explizites lineares Zertifikat mit einem Preis pro offenem Weg. Es kann gleichzeitig für alle Y geprüft werden, da sich die Belegung nur an Y=x oder 20x/21 ändert. Eine Injektion mit hinreichend verteilten Höhen kann alle diese Kapazitäten einhalten. Daher fehlt der Schritt zum allgemeinen Fehlbestand.
