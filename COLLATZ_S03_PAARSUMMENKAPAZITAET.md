# S03 · Sortierte Werte und verbotene Abstände

Seien x₀<…<xₙ₋₁ verschiedene Paarsummen mit gleichem Rest modulo U=2^a3^b. Unter D|B sind alle Nachbarabstände durch U und D teilbar, somit mindestens UD. Summieren liefert W≥(n−1)UD und für n≥1 die Kapazität K=1+⌊W/(UD)⌋. Lean sumCapacity zählt die Anzahl der Abstände, pairCapacity bindet die Werte an Tape. U darf jeder positive zu D teilerfremde Faktor sein.

Eine Verbesserung auf 5UD ist nur zulässig, wenn für jeden betrachteten Abstand z der Quotient z/(UD) bei angenommener Ganzzahligkeit weder 1,2,3 noch 4 sein kann. Teilerfremdheit des vollständig bereinigten Multiplikators allein genügt bei unvollständiger Bereinigung nicht. Liegt für jede Lücke eine gesicherte untere Multiplikatorgrenze mᵢ und ein entfernter Faktor Vᵢ vor, gilt stattdessen W≥DΣmᵢVᵢ. Ein gemeinsamer zusätzlicher Teiler aller Abstände, teilerfremd zu DU, vergrößert ebenfalls die Schrittweite.

Bei einer gemeinsamen Stelle liefern verschiedene Summen einen Paarzeugen. Vier verschiedene Stellen sind für die reine Viereraussage gesondert sicherzustellen. Exakte Gleichstände entfallen vor dem Sortieren. Ein ungerader Minimalrand zertifiziert Ungleichheit. Eine Clique solcher Vergleiche liefert eine Mindestzahl verschiedener Werte. Allgemeiner ist die Wertzuordnung eine zulässige Färbung des Ungleichheitsgraphen.
