# Neun Vertiefungen mit Gegenproben

Alle Aussagen sind Papierbeweise, soweit LEAN_PRUEFUNG keine engeren formalen Kerne nennt. Kontrollwerte in methodM02/results.json. Die folgenden Verweise sind Bestandteile der Beweise.

## V1 · Übertragung auf Progressionen

EINZUGSGEBIETE beweist aus MM die endliche Zählung für jedes vollständig invariante B. Das hebt die bloße Existenz eines Treffers auf eine Zählung mit konstantem Verlust. MZ liefert als externe Zusatzprämisse die positive Dichte. Die Probe im kleinen Modul benutzt echte Rückwege von dreierfreien Starts, kein Zufallsmodell. Für endliche oder bloß vorwärts abgeschlossene Mengen versagt der Schluss schon an {1,2,4}. Lean müsste die zulässigen Wörter und MM oder ein eigenes Erzeugerargument abdecken. Hohe Priorität wegen der offenen Dichte-eins-Frage, keine numerische Extrapolation.

## V2 · Maximale injektive Auswahl

VORGAENGERFAMILIEN beweist die scharfen Anteile durch disjunkte Cliquen gleicher Bilder, kontrolliert durch direkt gezählte Bildmengen. Der Wechsel von 3/4 auf 9/16 berücksichtigt Dreierfreiheit und ist gegenüber bloßer Injektivität eigenständig. Das Paar 7,29 verbietet gleichzeitige Auswahl. X5a zeigt, dass selbst vollständige Ein-Schritt-Injektivität keine Schließung erzwingt. Lean family liefert die Erzeugung, die vollständige Umkehrung benötigt die eindeutige Zweierbewertung. Mittlere Priorität für den Übergang zu mehreren Schritten.

## V3 · Inverse Mindesthöhe

MINIMA liefert das allgemeine affine Kriterium und den Zweischrittausschluss. 31 übersteht die erste inverse Prüfung, aber 27→41→31 widerlegt seine Minimalität. 3n+5 widerlegt die Gleichsetzung von Gebiets- und Zyklusminimum im Vergleichsmodell. Die Aussage verwendet Seitenäste, die ein isolierter Zyklustest verwerfen würde. Lean minimal deckt die zwei inversen Klassen ab. Hohe Priorität für variable Tiefen, feste Fenster scheitern an R45.

## V4 · Ein Potenzverlust für alle periodischen Startwerte zusammen

Sei T wie in P1. Für ℓ≥1 und 1≤n≤2^ℓ mit j ungeraden Schritten gilt

    T^ℓ(n) < 3^j (n/2^ℓ + 1) ≤ 2·3^j.

Jeder additive Beitrag 1/2 wird noch mit höchstens 3^j und den verbleibenden Halbierungen multipliziert. Die geometrische Summe ist kleiner als 3^j. Jedes Paritätswort der Länge ℓ tritt genau einmal auf. Induktiv ändern zwei um 2^i entfernte Starts nach gleichem i-Präfix den Wert um das ungerade 3^j. Also unterscheiden die zwei Hebungen das nächste Bit. Daher ist die Anzahl verschiedener Endwerte höchstens

    A_ℓ = Σ_{j=0}^ℓ min(binomial(ℓ,j), 2·3^j−1).

Für j≤3ℓ/5 zusammen genügen schon 2·3^⌊3ℓ/5⌋ mögliche Endwerte. Für den Rest gewichte die Anzahlen mit (3/2)^(j−3ℓ/5)≥1. Die Binomialformel gibt (5/2)^ℓ/(3/2)^(3ℓ/5). Beide Basen sind <2, geprüft durch fünfte Potenzen. Mit r=max(3^(3/5),(5/2)/(3/2)^(3/5)) folgt daher für X≥2 und ℓ=⌈log₂ X⌉

    # {n≤X auf irgendeinem T-Zyklus} ≤ 3r X^(log₂ r).

Denn T^ℓ ist auf der Vereinigung aller Perioden injektiv, auch bei unbekannt vielen Perioden. Das gilt ebenso für jede injektive Vorwärtsbahn und allgemeiner jede Menge, auf der diese Iteration injektiv ist. Jeder ungerade U-Zykluspunkt ist T-periodisch. Für C kommen höchstens ebenso viele übersprungene gerade Werte ≤X hinzu, da diese das Doppelte eines T-periodischen Werts sind. Keine Periodenlänge vorausgesetzt. Das ist eine Zählung über alle Zyklen, verstärkt die Ein-Schritt-Kapazität und ist keine Dichteaussage über deren Einzugsgebiete.

**Zusatz.** Bei höchstens h T-Schritten bis zu einer Periode ist die Multiplizität unter T^ℓ höchstens 2^h für ℓ≥h. Nach h Schritten muss der periodische Wert eindeutig sein und T hat höchstens zwei direkte Urbilder. Also belegen selbst h=⌊εℓ⌋ Eintrittsschritte nur eine Menge der Dichte null für 0≤ε<1−log₂ r. Bei positiver unterer Gebietsdichte bleibt ein positiver unterer Anteil langer Zuleitungen. Für 1 und 2 sind die Phasen verschieden, aber 1 und 4 haben dasselbe T-Bild. Damit scheitert die unbedingte Injektivität auf dem ganzen Gebiet. Lean könnte die Bitmasken aus M01 und endliche Faserzählung koppeln. Hohe Priorität für den Abgleich von Eintrittstiefen und Wachstum. Ein dünner periodischer Kern darf beliebig viele lange Äste tragen.

## V5 · Rangbarriere

TERMINIERUNGSBEWEISE zeigt für alle M,L eine unendliche Gegenfamilie. Die v₂-Komponente zeigt zugleich die genaue Reichweite. Gegenüber R45 ist die Klasse der Rangfunktionen anders spezifiziert. In Lean genügt Induktion über das explizite Präfix und die Ordnungsannahme. Mittlere Priorität für Phasenwechsel mit variabler Bewertung.

## V6 · Grad und Spur

ALGEBRAISCHE_UNABHAENGIGKEIT ersetzt das Produkt von Einzelgraden durch die exakte Gruppenordnung und die Dreiecksgrenze durch ein quadratisches Mittel. 3,9 und 2,4 prüfen Abhängigkeiten verschiedener Art. Der Satz verallgemeinert auf endliche Radikalklassen. Der fehlende Eingang ist eine unabweisbare Koeffizientendifferenz. Lean erfordert die unter LEAN_PRUEFUNG genannten Körperresultate. Hoher Wert für eine separate Methodennotiz, geringe Zykluspriorität.

## V7 · Scharfe Basis und einseitige Übertragsfreiheit

EXPONENTIELLE_KODIERUNG beweist Notwendigkeit und Hinlänglichkeit für alle k sowie den unbeschränkten Mengenfall mit einseitiger Ziffernschranke. Die vierstelligen Gegenpaare werden enumeriert. Lean unique und oneSided behandeln beide Schranken auf gleich lang aufgefüllten Ziffernlisten. Offen für den dynamischen Einsatz bleibt ein erzwungener höchster Unterschied. Niedrige Priorität als Beweisweg, hoher Wert als Prüfroutine.

## V8 · Quadratische Kollisionskosten

Sei X eine Menge ungerader positiver Zahlen und Y gleich groß als Multimenge ungerader positiver Werte mit Bildhäufigkeiten r_y. Dann

    W(X,Y) ≥ 2 Σ_y floor(r_y²/4).

Jede Gruppe von r gleichen Zielen bekommt r verschiedene Quellen. Die sortierten Abstände dominieren 0,2,2,4,4,…, deren erste r Einträge genau 2 floor(r²/4) summieren. Addieren ist zulässig, weil jede Zuordnung jede Quelle genau einmal verbraucht. Im freien Modell durch symmetrische Nachbarschaften scharf. Bei r=4 sind acht statt sechs aus der reinen Mehrfachheit garantiert. Für echte U-Kanten zeigen 7,29,117,469 den Effekt, wenn auch mit weiter entfernten Quellen. Ohne Quellverschiedenheit scheitert die Aussage an zwei Kopien von 1. Auf einem Gitter der Schrittweite s ersetzt s die Zwei. R51s gekürzte Masse kann für andere Defekte stärker sein, daher Maximum nehmen. Lean benötigt eine Injektion in die Abstandsschalen. Nur mit vorab erzwungenen Kollisionen hohe Priorität. Eine primitive Periode hat alle r=1.

## V9 · Sparsame Rückkehr durch Höhenzählung

Sei n_i eine injektive T-Bahn. V4 liefert für jedes X höchstens 3r X^a Besuche unter X, a=log₂ r<1. Sortiert man beliebig viele Anfangswerte als b_j mit j ab eins, gilt b_j≥(j/(3r))^(1/a) für b_j≥2. Somit konvergiert Σ_i 1/n_i^s für jedes s>a durch Vergleich mit einer p-Reihe. Insbesondere konvergiert die gesamte additive Logkorrektur der ungeraden Schritte. Für j_t ungerade Schritte bis t existiert daher ein endlicher positiver Grenzwert

    2^t n_t / 3^j_t = n₀ ∏_{i<t, n_i ungerade} (1+1/(3n_i)).

Die Folge ist monoton und der Logarithmus beschränkt. Da eine injektive positive Bahn gegen unendlich geht, folgt j_t log 3−t log 2→+∞, stärker als bloße Nichtnegativität der asymptotischen unteren Rate. Umgekehrt liefern bei t≥1 die ersten t Werte n_i≥1 und das Produkt ≥1, daher erzwingt ein gegen +∞ gehender Ausdruck Flucht. Ein periodisches Präfix darf nicht als injektive unendliche Bahn behandelt werden. Für den Zyklus der Eins divergiert die Kehrwertreihe. Kontrolle durch endliche Produktidentität und dyadische Summenmajorante. Lean benötigt V4 und Reihenvergleich. Priorität hoch für die Fluchtseite. Eine gegen unendlich wachsende Abweichung kann weiterhin sublinear sein. Die Theorie verhindert keinen solchen Verlauf.
