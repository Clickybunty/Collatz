# Übergabe · Runde 38

[Abschluss und Reproduktion](COLLATZ_RUNDE38_ABSCHLUSS.md) · [Lean](COLLATZ_RUNDE38_LEAN_PRUEFUNG.md) · [Daten](research/round38)

Der stärkste neue Vergleich betrifft die 17 V2-Listenfamilien bei k=46. Die kleinsten Primkonflikte haben elfmal Größe zwei, viermal Größe drei und zweimal Größe vier. Besonders geeignet für einen Transfer sind die Zeilen 9 und 11. Dort findet sich für jedes Primtripel noch eine gemeinsame Belegung. Ein Konflikt mit vier Primzahlen genügt. Die Zeugen gelten für die ungefilterten Listen.

Die gemeinsame Reservierung leert in Zeile 21 das Fenster 25–26 nach vollständigen Einzelpreisen. Diskrete Primbedingungen und andere H-Abschnitte entscheiden dieselbe Eingabe bereits. Der Mehrwert gegenüber ganz H bleibt offen.

Für den nächsten Lauf die beiden pending-Listen aus pilot.json separat budgetieren und die angefangenen Anker vollständig neu rechnen. Zuerst k=51 mit N=47 und A=81, danach k=58 mit N=47 und A=92. Die 87 offenen Eingaben verhindern eine lückenlose Fortsetzung über 50. Bei neuen Restpfaden zuerst sämtliche bisherigen H-Abschnitte dokumentieren, damit sich ein zusätzlicher Ausschluss durch gemeinsame Reservierung nachweisen lässt.
