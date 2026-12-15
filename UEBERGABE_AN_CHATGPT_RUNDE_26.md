# Übergabe an ChatGPT · Runde 26

**Die unmittelbare Erzeugung von 4N ist quantitativ vorhersagbar.** Für jedes feste k lässt sich die Suche nach beliebig kleinen direkten Abständen auf endlich viele Starts reduzieren. Für alle k zusammen ergibt sich kein allgemeiner Ausschluss zusätzlicher Zyklen oder unbeschränkter Bahnen.

## Drei Ergebnisse

1. **Vorhersage aus N und k.** Für $Y_k=3U^k(N)+1$ liegt der Abstand zu $4N$ mindestens bei $\max(0,\min(bN,eN-C))$ mit expliziten positiven Steigungen b und e. Zwei benachbarte Exponentensummen genügen. Die [Herleitung](COLLATZ_VORHERSAGEFORMEL_RUNDE_26.md) enthält auch die schärfere Prüfung mit Gitterkorrektur. In Lean ist eine gröbere Zweipunktversion vollständig verifiziert.
2. **Asymmetrische Lücke im engen Zyklus.** Unter $4M<9N+5$ für ungerades Maximum M und Minimum $N>1$ muss jeder Rohwert höchstens $4N-810$, genau $4N$ oder mindestens $4N+4374$ sein. Die [Herleitung samt Lean-Satz](COLLATZ_ZYKLENFILTER_RUNDE_26.md) kombiniert die Höhe mit drei rückwärtigen und drei vorwärtigen Schritten. Der exakte Treffer ist in dieser Klasse sogar zwingend.
3. **Minima über alle ungeraden N größer als 1 für k von 1 bis 20.** Die endliche Reduktion und Ganzzahlrechnung liefern 4 bei k=1 und 4, 2 bei k=2 und 16, sonst 8. Bei 125 entsteht nach 16 Übergängen der Rohwert 502. [Tabellen, Prüfgrenzen und Diagramme](COLLATZ_NUMERISCHE_VALIDIERUNG_RUNDE_26.md). Diese Rechnung ist nicht Lean-zertifiziert.

## Was aus der Ausgangsidee bleibt

Der Verlust $N-1$ bleibt in einer [gewichteten Summe](COLLATZ_PLUS_EINS_AKKUMULATION_RUNDE_26.md) enthalten. Der zusätzliche Skalierungsterm kann sein Vorzeichen überkompensieren. Die [Asymmetrieformel](COLLATZ_ASYMMETRIEFORMEL_RUNDE_26.md) und die [logarithmische Schranke](COLLATZ_LOGARITHMISCHE_VIERFACHSCHRANKE_RUNDE_26.md) machen das quantitativ. [Reine Wachstumsserien und kritische Blöcke](COLLATZ_WACHSTUMSSERIEN_RUNDE_26.md) zeigen verschiedene Vorzeichen.

Das Beispiel [28 minus 26](COLLATZ_VIERFACHABSTAND_RUNDE_26.md) bezieht sich auf die erste Hälfte von 52. Bei Rückkehrtiefe a ist die direkte Zielmarke $2^aN$. Die Marke $4N$ erscheint nach $a-2$ Halbierungen. [Modulare Bedingungen](COLLATZ_MODULARE_RUECKKEHRMARKEN_RUNDE_26.md) · [Gegenprüfung und Anschluss an Runde 25](COLLATZ_WIDERSPRUCHSPRUEFUNG_RUNDE_26.md) · [Formaler Umfang](COLLATZ_LEAN_PRUEFUNG_RUNDE_26.md).

## Offene Fragen für Runde 27

1. Welche längeren Vor- und Nachgeschichten erzwingt die Höhenannahme für Punkte nahe der Marke? Insbesondere die Randkandidaten $D=810$ und $D=-4374$ auf weitere Zwangsschritte prüfen.
2. Lässt sich die mit k wachsende Prüfgrenze durch gemeinsame Beschränkung der Präfixe und der zyklisch rotierten Suffixe reduzieren?
3. Wann erzwingt eine unbeschränkte Bahn genügend häufige Besuche eines mitwandernden Höhenbands, um die modulare Packungsschranke zu verletzen?

Ausgangsstand auf main vor Runde 26 war `cdbb4eb8e3856c27c651d0508d5423a377cbf718`.

## Git-Nachweis

Nach dem Push des Forschungscommits lieferten `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` übereinstimmend `ff84c5738f78b65a143ff756eb7808afd38e5957`. Dieser Stand enthält die 24 geprüften Dateien einschließlich des Lean-Imports. Der nachfolgende Dokumentationscommit ergänzt ausschließlich diesen Nachweis. Beide Git-Differenzprüfungen waren fehlerfrei. Die drei historischen unversionierten Dateien blieben unberührt.
