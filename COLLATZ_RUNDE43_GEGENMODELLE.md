# Gegenprüfung der Beweisansätze

|Versuch|Prüfung und Befund|
|---|---|
|Jeder dreierteilbare ungerade Start scheidet rein invers aus|Keine U-Kante endet dort. Die neue Familie benutzt i=1.|
|Zwei Zweiereste sind auch unter U unmöglich|11→17 unter U, klassisch 11→34→17.|
|Jede höhere Tiefe erzwingt Abstieg|11→17→13 hat Tiefen 1,2 und bleibt oberhalb 11.|
|Positive Koeffizientendifferenz genügt|Beim Start 1 ist 4>3 und U(1)=1. Die Offsetgleichheit muss separat behandelt werden.|
|Jede offene Klasse ist eine Ausnahme|7 überlebt A–E, erreicht über 11,17,13,5 die Eins unter U.|
|Eine feste Uhr aus u,r genügt|Die [Gegenfamilie](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md) hält beide konstant.|
|Beliebig lange gesperrte Fenster liefern einen divergenten Start|Die ternäre Grenzbedingung der neuen Familie erzwingt 1, die binäre schließt 1 aus.|
|Verzweigung und Dichteschwund erzwingen Hebungen|Die beiden Ziffernbäume im [Kandidatenbericht](COLLATZ_RUNDE43_KANDIDATENMENGEN.md) trennen diese Eigenschaften.|

## Belastungstest der neuen Sperre

Die heiklen Fälle sind i=0, b=0, b=i, ein Rückweg ausschließlich innerhalb des zweiten Laufs, ein Rückweg über dessen Anfang und der kopierte Start z₀=1. Die Fallunterscheidung im Beweis schließt sämtliche Randfälle ein. Ohne die Kongruenz modulo 3^c würde die Rückkopie im Allgemeinen nicht ganz bleiben. Ohne die untere Schranke für S wäre m möglicherweise gebrochen. Y(1) selbst braucht weder ganz noch ein echter Bahnwert zu sein. Die Kopie beginnt erst beim ganzzahligen x₀. Der Test mit 210 Progressionsvertretern sucht alle kleineren Rückwege im jeweiligen Fenster, einschließlich beliebiger zulässiger Tiefen. Keine Verletzung gefunden.

Die allgemeine Vermutung wird weder durch die Progressionen widerlegt noch durch die periodischen Treffer entschieden. Es gibt keine heuristische Hochrechnung der offenen Anteile.
