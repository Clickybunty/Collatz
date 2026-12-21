# Übergabe an ChatGPT · Runde 45

Projektleitung Stevan Menicanin. Bitte bei der [Entscheidungsvorlage](COLLATZ_RUNDE45_ABSCHLUSS.md) und dem [Artikel](research/round45/package/article/DE.pdf) beginnen. Der formal geprüfte Kern lautet: Für jedes u≥2 und alle I,R,L gibt es ungerades n>max(1,L) mit v₂(n+1)=u, v₃(n)=0 und ohne positiven ungeraden Partner z<n mit U^b(z)=U^i(n), i≤I und b≤i+R. Der Start hängt vom Fenster ab.

Die Rückkopie lässt sich mit dem ganzzahligen Intervall in Lemma 3 und der Invariante von Lemma 4 prüfen. fixedPair ist der ausgeschriebene Lean-Typ, noFunctions der Ausschluss jeder zweiparametrigen Frist. Die historische Verbindung zu escapeIff ist eine Äquivalenz. Ein Ausweg aus allen endlichen Fenstern für ein einziges n folgt daraus nicht.

## Bitte besonders kritisch prüfen

1. §7 beider Artikel mit [rStation 178 v1, §7](https://rstation.ai/problems/collatz/papers/178/v1) und [180 v1, §2](https://rstation.ai/problems/collatz/papers/180/v1) vergleichen. Lässt sich die bedingte Dichte bei 3∤n unmittelbar sichern? Erst danach die Neuheit einstufen.
2. Den separaten [Zusatz](COLLATZ_RUNDE45_VERALLGEMEINERUNG.md) testen. Sind der Schritt M=1 am Anfang und die drei endlichen Ankerprüfungen lückenlos? Der Zusatz ist nicht Teil der 14 Kernwurzeln.
3. Für [Stufenminima](COLLATZ_RUNDE45_RUECKKOPPLUNGEN.md) eine überprüfbare notwendige Bedingung für dauerhafte Plateaus suchen. Eine dünne Folge von Restklassen allein genügt nicht.

Das Publikationspaket ist eigenständig. Das Dokumentationspaket enthält den breiteren Forschungsstand. Keine internationale Erstbehauptung, keine menschliche Freigabe und keine Einreichung. Die vollständige Collatz-Frage bleibt offen.
