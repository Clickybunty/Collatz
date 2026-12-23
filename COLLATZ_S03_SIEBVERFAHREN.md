# S03 · Restklassen statt Primzahlannahmen

Die zulässigen positiven m beginnen mit 1,5,7,11,13,17,19,23,25,29,31,35. Das ist das Rad modulo sechs. Es enthält zusammengesetzte Zahlen wie 25,35,49. Im Gegensatz zum Eratosthenes-Sieb ist das Ziel hier das Ausschließen unmöglicher Teilerprofile eines Multiplikators.

Für eine endliche Primmenge P mit ℓ∤D setze C_P(n)=n/∏ℓ∈P ℓ^vℓ(n) bei n>0, C_P(0)=0. Die Funktion ist multiplikativ und bewahrt D-Teilbarkeit in beiden Richtungen. Der Faktor s=n/C_P(n) erfüllt ggT(s,D)=1. moreClean beweist die entscheidende Richtung für jeden derartigen Faktor. Die Erweiterung nach 2 und 3 kann direkt auf H angewendet werden.

Im Bereich 5D≤H<11D der erfassten Formen wirken die zwölf zusätzlichen Primzahlen als hinreichende Produktzertifikate. Bei combined306 gibt es 9 Paar-, 21 Dreier- und 104 Viererformen mit M>H/D. Bei valley306 sind es 0,2,87, beim neuen Wort 0,0,30. Dies zählt Formen im gespeicherten Bereich, keine weiteren ausgeschlossenen Wörter. Die Faktoren wurden hier nach Kenntnis von H geprüft. Der strukturelle Gewinn ist getrennt nachzuweisen.

Entfernt man alle zu D fremden Primanteile, bleiben nur Primzahlen im Träger von D mit den ursprünglichen Exponenten. Diese Zahl ist nicht notwendig ggT(H,D), denn Exponenten können größer sein. Prüft man jede Bewertung gegen diejenige von D, entsteht genau der vollständige Teilbarkeitstest.
