# L2 · Minimalwege und Erweiterungsgrenze

Bei endlichen ganzen Mengen $X_0,\dots,X_s$ und positiven $D_i$ starte mit dem kleinsten Element. Wähle jeweils das kleinste Element der nächsten Menge mit $D_ix_{i+1}\ge3x_i+1$. Fehlt ein Element, scheitert der Algorithmus. Bei s=0 genügt eine nichtleere Startmenge.

**Satz.** Erfolg ist äquivalent zur Existenz eines Weges. Der erzeugte Weg ist koordinatenweise der kleinste. Denn für jeden zulässigen Weg gilt $g_0\le x_0$. Aus $g_i\le x_i$ folgt $D_ix_{i+1}\ge3g_i+1$, also ist die Wahl möglich und $g_{i+1}\le x_{i+1}$. Die Gegenrichtung folgt aus den geprüften Kanten. Rückwärts gilt das Dual mit größtem Ende und größtem zulässigem Vorgänger. Im [Lean-Satz minimal](formal/lean/CollatzFormal/Signs.lean) erhält die erste Menge den Faktor 1 und eine untere Startschwelle unter allen Elementen. Eine leere Liste von Anforderungen ist wahr. Auch leere Einzelmengen werden behandelt.

**Exakte Grenze.** Für Erfolg bei einem konkreten erweiterbaren Präfix muss die kleinste lokal zulässige Wahl selbst eine Fortsetzung besitzen. Für eine Garantie bei beliebiger Einschränkung künftiger Domänen genügt und, bei frei festlegbaren Einzelwerten und wählbarer aktueller Zweiermenge, erfordert dies Inklusion der zulässigen Suffixmengen des größeren Werts in die des kleineren. Andernfalls fixiere einen Suffix aus der Differenz. Bei historischen Bedingungen gehört der vollständige relevante Speicher zum Präfix. Eine einzige geordnete Zustandszahl genügt dann oft nicht.

| Erweiterung | Kontrolle oder Gegenbeispiel |
|---|---|
| Obergrenze abhängig vom Vorgänger | D=2, Start {1,3}, Ende {5}, Fehler genau null. Nur 3 funktioniert. Eine feste obere Zustandsschranke lässt sich dagegen vorab einschneiden. |
| Gekoppelte Reste | Dieselben Mengen mit $y-x\equiv2\bmod4$. Nur 3 funktioniert. Unabhängige Klassen pro Stelle sind harmlos. |
| Gleiche Fehler | D=2,2, Mengen {1,3},{5},{8}. Bei 1 sind die Fehler 6,0. Bei 3 sind beide null. |
| Nichtlokale Sehne | Gleiche Mengen mit $z-x=5$. Nur 3 funktioniert. |
| Gemeinsamer Zwischenzustand | Bei zwei unabhängigen Untergrenzen für dasselbe y genügt das Maximum. Bei zwei exakten Kopien mit Starts 1 bzw. 3 und D=2 wären y=2 bzw. 5 erforderlich. Die Einzelzeugen sind nicht verklebbar. |
| Rückwärtsprüfung | Eine feste Endmenge ist zulässig. Die zusätzliche Vorgängerforderung $3x+1=2y$ liefert wieder das erste Gegenbeispiel. |

Bei 77 ergibt sich (5147,7727,11591). In beiden [L4-Fällen](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md) entfällt nach Trennung jede Bindung, weil innerhalb jeder Hälfte verschiedene Tiefen stehen. Das erklärt den exakten Einsatzbereich von L2 dort.
