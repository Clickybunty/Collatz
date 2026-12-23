# Beratung S03 · Zwanzig Empfehlungen und zwei konkrete Erweiterungen

1. Übersehen wird die Möglichkeit wechselnder Paarungen. Die beiden Seiten können in jeder Präfixspalte dieselben Exponenten enthalten, obwohl kein festes Paar durchgehend synchron läuft.
2. Die lokale Vernichtung der Primfaktoren ist exakt. Zu stark ist die Annahme eines dauerhaft gerichteten Verlustes. Der periodische rationale Raum enthält Wiedergewinn.
3. Die früheste Lücke ist der Übergang vom gemeinsamen Teiler bzw. seiner Erhaltung zur Existenz eines **nichtverschwindenden** Werts unter einer unabhängigen Grenze.
4. Am wertvollsten sind die tatsächlichen Wortdaten von combined306 und das Gegenstück valley306. Sie trennen Vielfalt, Restklassendichte und Stabilität unter Verschiebung.
5. C ist eine nützliche Invariante synchroner Abschnitte. Sie verwirft die Information, wie die hohen Bewertungen entstanden sind.
6. Ergänzend würde ich das Tupel aus Kern, Vorzeichen, v₂, v₃ und der ersten nicht ausgeglichenen Präfixspalte speichern. Bei null wird eine eigene Marke gesetzt.
7. Verschiedene Tiefen lassen sich über Fⱼ und Λⱼ koppeln. Der gemeinsame Zeitpunkt darf zwischenzeitlich unterschiedliche Skalierungen besitzen.
8. Eine auf dem gesamten rationalen Modellraum monotone und bei jeder Asynchronie strikt gerichtete Zustandsgröße widerspricht der Periodizität. Eine nur für ganze Zustände wirksame globale Kapazitätsgrenze wäre interessanter.
9. Gefährlich sind Wörter mit kurzen ausgeglichenen Fenstern, großen Höhenbreiten oder vielen echten Kollisionen. Das Fünferwort trennt maximale Summenvielfalt von erfolgreicher Vierergröße.
10. Die 2-adische Paritätskodierung und die Theorie eingeschränkter Summenmengen sind unmittelbar einschlägig. Balog–Szemerédi–Gowers ist erst bei quantitativ hoher Energie sinnvoll.
11. Der Transport desselben Kerns bringt keinen weiteren Größenzeugen. Korrekturteilbarkeit bei q=1 und beliebige Bézout-Koeffizienten sind als selbstständige Beweiswege redundant.
12. Ich priorisiere die Verbindung aus Spaltenvergleich, Höhenintervallen, ausgeschlossenen Kollisionen und belegungsgewichteten Fenstern.
13. Die Energiealternative ist lückenlos definierbar. Der große Energiezweig hat noch keinen allgemeinen Widerspruch.
14. Der universelle reine Vierertest ist widerlegt. Als gemeinsamer Test I oder M, mit expliziter Behandlung geteilter Indizes, bleibt er prüfenswert.
15. Eine Kapazität für beliebig viele Paare und Fenster erfordert keine feste Zahl gleichzeitig verfolgter Bahnen. Alternativ sind t-Teilmengensummen mit wachsendem t möglich. Deren Kollisionen müssen separat kontrolliert werden.
16. Die 665er-Verbindung ist die nachstehende Defizitrechnung. Die Zahl 665 als 3⁶−2⁶ wird dabei nicht verwendet.
17. Harmonische Gewichte messen den Verlust, wenn eine Niedrigposition in ein höheres Band ausweichen muss. Sie sind nur mit einer unabhängigen Obergrenze des erlaubten Gesamtverlusts aussagekräftig.
18. Zuerst würde ich den exakten ungeraden Rand der ersten unausgeglichenen Präfixspalte zusammen mit der Rückwärtsbewertung beweisen.
19. Die sechs verbindlich empfohlenen Kandidaten sind Transport, Spaltenvergleich, Randbewertung, Rückwärtsrest, Kollisionskapazität und Fensterdefizit. Sie stehen im Lemmaplan.
20. Der [Entwurf](COLLATZ_S03_STRATEGIEVORSCHLAG.md) formuliert den Auftrag mit getrennten Widerlegungs- und Existenzzielen. Eine Freigabe ist darin nicht enthalten.

## Erweiterung 1 · Lokale Bestimmung des Dreieranteils

Setze Tᵣ(u)=Σ₁≤j≤u a_{iᵣ−j}. Aus der gewichteten Formel folgt für 1≤m≤k

    L ≡ Σ_{u=1}^m 3^(u−1) Σᵣ λᵣ 2^(A−Tᵣ(u))   mod 3^m.

Nach Ausklammern der Einheit 2^A genügen also lokal die inversen Zweierpotenzen. Das erste m mit Rest ungleich null gibt v₃=m−1. Bei ausnahmslos verschwindenden Resten ist zunächst nur 3^k|L sicher. Dieses Verfahren erfasst auch Auslöschungen zwischen verschiedenen Spalten.

[Die Kontrollrechnung](beratung03/bounds.json) betrachtet ausschließlich die bereits bekannten 44 erfolgreichen Formen. Pro Zeile stehen Indizes, e, ungerader Rand als 0/1, Zahl ausgeglichener Rückwärtsspalten p, ermitteltes v₃ und zwei strikte Hüllentests. Mit H=max B−min B der vier Stellen genügt 2H<2^e3^pD bei ungeradem Rand. 25 Formen besitzen den Rand, sechs bestehen auch den Hüllentest. Mit der lokalen Restrechnung statt p bestehen neun. Die Hüllen wurden hier aus den tatsächlichen Zählern gewonnen. Das ist eine Diagnose an ausgewählten Treffern, keine unabhängige allgemeine Höhenabschätzung.

## Erweiterung 2 · Paarüberschuss in Stellenkosten umrechnen

In einem Fenster mit b≤k Quellen seien bestimmte Positionen als niedrig vorgesehen. Wähle eine einfache Menge von M Paaren dieser Positionen. Wann immer beide Enden niedrig bleiben, muss die Paarsumme in einem festen Intervall der Länge W und einer festen Klasse modulo U liegen. Verlange, dass je zwei zugleich aktive Paare verschiedene Summen haben, etwa per Randtest. Dann sind im ganzzahligen Fall höchstens K=1+⌊W/(UD)⌋ Paare aktiv. Bei M>K müssen mindestens M−K Kanten entfallen. Haben die Stellen Grade d₁≥d₂≥…, so müssen mindestens so viele Stellen ausweichen, wie nötig sind, um mit den größten Graden M−K zu erreichen. Doppelt entfernte Kanten machen die Schranke nur schwächer. Insbesondere genügen als sichere Untergrenze ⌈(M−K)/d₁⌉ Stellen. Für M≤K setze das Defizit null.

Summiere die so gesicherten Defizite δₛ über alle zyklischen Fenster. Jede ausweichende Stelle erscheint in höchstens b Fenstern. Daher br≥Σδₛ, insbesondere für b=665 bei k≥665. Der Schluss übernimmt R48, das lokale Zertifikat ist anders. Bei mehreren möglichen Typbelegungen ist das Minimum über zulässige Belegungen nötig. Es ist unzulässig, auf jedem Fenster einen anderen günstigen tatsächlichen Zyklus vorauszusetzen oder mehrere Defizite derselben Stelle blind zu addieren.

Für ganzzahlige Zustände x gilt exakt Σ log(1+1/(3x))=A log 2−k log 3. Ein Ausweichen von einer Höhe ≤H auf mindestens H'>H senkt die maximal ansetzbare Korrektur gegenüber H um log(1+1/(3H))−log(1+1/(3H')). Voraussetzung ist ein abgesicherter Vergleichswert für die obere Korrektur. Ein oberer Höhenrand allein liefert keine obere Korrektur. Bei fehlender Trennung der Bänder kann die garantierte Differenz null sein. Für viele verschiedene Verluste ist die kleinste zulässige Summe über alle betroffenen Stellen anzusetzen.
