# Publikationsreife nach Runde 33

**Empfehlung.** Vorbereitung eines abgegrenzten Fachartikels zur Verträglichkeit lokaler ganzzahliger Projektionen. Einreichungsreife besteht noch nicht. Der wissenschaftlich stärkste Zusammenhang ist die Folge von der Bahnsummenmatrix über die Potentialdimension und die E3-Trennfamilie bis zur Trennung gemeinsamer Zustände durch ein Vorzeichen im Gitter. Damit lassen sich strengere Relaxationen ohne Bezug auf eine Lösung der Vermutung vergleichen.

## Was bereits zur Literatur gehört

* [Lagarias, rationale Zyklen in Acta Arithmetica](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf) behandelt die Zuordnung periodischer Paritätsdaten und rationaler Schleifen im Anschluss an Böhm und Sontacchi. Die Fixpunktformel und rationale Schleifen sind kein Prioritätsanspruch des Projekts.
* [Halbeisen und Hungerbühler, Optimal bounds for the length of rational Collatz cycles](https://people.math.ethz.ch/~halorenz/publications/pdf/collatz.pdf) sind der Bezugspunkt für Maximin und Wortrotationen. Vergleiche müssen die Zählung der beschleunigten Schritte gegenüber der Paritätslänge ausweisen.
* [Simons und de Weger, Acta Arithmetica 2005](https://math.deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf) verwenden aufeinanderfolgende ungerade Schritte und Kettengleichungen. Die Teilbarkeit am Anfang eines Anstiegs und dessen multiplikative Beschreibung sind klassische Bausteine. Die Aussage über gemeinsam zugelassene Fehler ist davon zu unterscheiden.
* [Hercher, Journal of Integer Sequences 26, 2023](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html) behandelt den Ausschluss bis einschließlich 91 lokaler Minima. Die konkreten kurzen Beispiele liefern keine Verbesserung dieser Schranke. Weder diese Schranke noch die in [Runde 32](COLLATZ_RUNDE32_P9_EXTERNE_LEAN_ANALYSE.md) besprochenen externen Formalisierungen gehen als Axiom in unsere Projektionen ein.

Der Abgleich ist thematisch. Er schließt Vorarbeiten zur exakten Projektion von Teilwortgittern nicht aus. Vor einer Prioritätsbehauptung wären zusätzlich Belaga–Mignotte, die Literatur zu verallgemeinerten 3x+d-Zyklen, neuere formale m-Zyklusarbeiten und dynamische Systeme mit symbolischen Kodierungen auf äquivalente Aussagen zu prüfen. Smith- und Hermiteformen, Linkskerne, geometrische Summen und minimale Konfliktmengen sind Standardmethoden.

## Möglicher Hauptsatz und Grenzen

1. Runde 30 liefert die Differenz zwischen einer einzelnen Bahnsumme und deren gemeinsamer ganzzahliger Erfüllbarkeit.
2. Runde 31 liefert die rationale Dimension und eine unendliche Trennung zwischen Einzelverschiebungen und gemeinsamem Potential. Dieser Teil ist am ehesten als eigenständiger Hauptsatz geeignet.
3. Runde 32 liefert das Zweiprimzahlbeispiel und den Übergang zu Fehlerkomponenten. Das 200er-Endzertifikat ist ein geeigneter negativer Vergleich für die mögliche Redundanz.
4. Runde 33 liefert drei unterscheidbare Trennursachen. Der Schnitt 40 verlangt Zustandsintegralität, die Matrix 25/40 verlangt Fehlerintegralität und der Schnitt 77 verlangt eine positive Zunahme. Die Unterteilung gilt in den genannten Projektionen, nicht als logische Unabhängigkeit sämtlicher notwendigen Bedingungen auf echten Bahnen.

K4 und die lange Anstiegsfamilie passen als Grenzfälle in einen Anhang. Der Aufsatz sollte keine neue untere Periodengrenze oder Beschleunigung vollständiger Wortentscheidungen behaupten. Die Schutzwirkung der G03-Sperre besteht in der Trennung der Herleitungen, nicht in der Behauptung, exakte Schritte hätten keinen Fixpunkt als Konsequenz.

**Vor einer Einreichung erforderlich.** Einheitliche Notation der maßgeblichen Relaxationen und ihrer Vergissabbildungen, unabhängige Kontrolle aller Einzelzeugen und der Übergänge zwischen Höhenprofilen, vollständiger Literaturvergleich. Im Lean-Anhang fehlen insbesondere die allgemeine Dimensionsrechnung auf dem endlichen Graphen, die gesamte E3-Familie einschließlich Höhen, der Übersetzer von Wortdaten in die K3-Zeilen und eine End-to-End-Formalisierung der parametrisierten Familien. Der projektweite Axiomaudit ersetzt diese Übertragungen nicht.
