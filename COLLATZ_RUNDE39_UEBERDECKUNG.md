# H, H2 und ein drittes hinreichendes Ziel

**A/C.** Die bedingte Implikation aus einer Überdeckung in [Cover36](formal/lean/CollatzFormal/Cover36.lean) gilt für jeden Cycle. Ein hypothetischer Umlauf wird zum Minimum rotiert. Seine tatsächliche Belegung erfüllt dort die Gitter, Enden, Injektivität, additive und multiplikative Bilanz. Diese eine Belegung überlebt alle notwendigen Streichungen und liefert auf jedem Abschnitt einen Zeugen. In [H](COLLATZ_RUNDE36_HYPOTHESE_H.md) variieren solche Zeugen je Abschnitt. [H2](COLLATZ_RUNDE38_STRATEGIEVORSCHLAG.md) reserviert zusätzlich die Abschnittswerte und fordert für das Komplement injektive Ergänzungen aus X auf beiden Seiten des Produktziels. Jede tatsächliche Belegung kann zweimal verwendet werden.

## E · Präzise Variante H3

Verwende genau die Eingaben, ursprünglichen X, gefilterten Y, Abschnitte J und Reservierungen von H2. Schreibe $h=\lfloor k/8\rfloor$. Prüfe in folgender Reihenfolge.

1. Verwirf bei $N<7000$ oder $k\le10(\lfloor\log_2N\rfloor+1)$. Ermittle für den vorderen Block mit Summe s und Konstante d den kleinsten Rest $-d3^{-h}$ modulo $2^s$. Für den hinteren Block mit Summe t und Konstante e ermittle $e2^{-t}$ modulo $3^h$. Beide müssen N ergeben. Nach Schritt eins ist h positiv.
2. Fordere weiter sämtliche H2-Bedingungen. Beschränke jede Stelle auf die durch die letzten $\ell=\min(3,h)$ zyklischen Tiefen vorgeschriebene Klasse modulo $3^\ell$. Verlange bei jeder lokalen Wahl für den Abschnitt zusätzlich die folgenden globalen Ergänzungen.
3. Verwende alle Moduln $q=p^j\le k^2$ mit ungeradem primem p und j ≥ 1 sowie $q=81$. Eine Ergänzung ist eine injektive Gesamtwahl aus den so verfeinerten Y, welche die Abschnittswerte fixiert. Für sie müssen die additive Masse und gleichzeitig sämtliche Differenzen der Häufigkeiten von x und U(x) in **allen** Restklassen dieser Moduln null sein. Verlange über diesen Ergänzungen eine nichtleere Produktklammer um $2^A$, mit Faktoren $3+1/x$. Die untere und obere Wahl dürfen verschieden sein.

**H3 behauptet**, dass für jede Eingabe mindestens ein globaler Test scheitert oder mindestens ein zulässiger Abschnitt keine derart ergänzbare lokale Wahl besitzt. Ein echter Zyklus würde jede Stufe überleben. Ein Widerspruch zu H oder H2 bleibt unter den zusätzlichen Filtern bestehen. Als hinreichende Ziele gilt deshalb H ⇒ H2 ⇒ H3 ⇒ Ausschluss. Eine strikte Trennung der universellen Aussagen ist nicht nachgewiesen. Die Wahl der Grenze $k^2$ ist eine Forschungsentscheidung. Der allgemeine Beweis für H3 fehlt.

## B · Rekursive Prüfung für feste Daten

Zerlege eine endliche Liste in disjunkte Teilmengen. Für jede Verzweigung speichere belegte Werte, Restmasse, Häufigkeitsdifferenzen, offene Blockbindungen und das exakte rationale Teilprodukt. Die Summe der noch nicht festgelegten Listengrößen fällt bei echter Teilung. Die Vereinigung der möglichen Ergänzungen beider Kinder ist exakt die Menge des Elternknotens. Sind beide Kinder leer, ist der Knoten leer. Bei Produktklammern müssen Minima und Maxima jedoch über die Vereinigung gebildet werden. Zwei Kinder mit jeweils verfehltem Ziel auf verschiedenen Seiten können den Elternknoten bestehen lassen. Dieser Punkt ist durch M praktisch relevant.

Der wohlgeordnete Rückgang gilt für feste Eingaben. Ein hypothetisch kleinster nicht ausgeschlossener Wert von k liefert keine kleinere widersprüchliche Eingabe, weil nach Entfernen eines Blocks Summe A, Bezugsminimum, Exponententiefen und zyklische Phasen wechseln. Es fehlt eine Reduktion mit Erhaltung der notwendigen Eigenschaften über verschiedene k.

## D · Reichweite

Bis einschließlich k=60 gilt der endliche H-Befund und damit auch die entsprechende Aussage für H2. Die Übertragung auf H3 folgt schon logisch. Für wirkliche Zyklen gibt [die binäre Schranke](COLLATZ_RUNDE39_KOMPENSATION.md) sogar $k>130$, da N ≥ 7000 mindestens 13 Bits hat. H selbst verlangt als Aussage über gelockerte Modelle eine eigene Prüfung. Die neuen allgemeinen Längentests wurden bei der H-Rechnung nicht benutzt.
