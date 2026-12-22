# P8 · Logische Reduktion und zwei Versuche

Jede positive C-Periode enthält ungerade Zustände, weil reine Halbierung absteigt. Entfernt man die geraden Zwischenwerte, erhält man eine U-Periode. Umgekehrt stellt jede U-Kante die eindeutige klassische Kette wieder her. Eine T-Periode entspricht derselben Kette mit ausgelassener erster Verdopplung des verkürzten Zielwerts bei jeder ungeraden Quelle. Enthält eine Periode die Eins, so bleibt sie im bekannten Umlauf. Damit sind A und B gleichwertig. Eine endliche nichtleere abgeschlossene Menge enthält durch Wiederholung eine Periode, und eine Periode bildet eine solche Menge. Dies gibt C. Mit exakten Tiefen und einem offenen Kandidaten ab dem Minimum sind D und E äquivalent, denn Nullabweichung schließt genau den Weg. F wählt das kleinste Element der Periode. Falls vorher eine Wiederholung vorliegt, wählt man die erste Rückkehr. Bei bloßen Obermengen ist das Fehlen von Null nur hinreichend.

## Direkter Versuch

Gegeben sei ein zulässiges offenes Wort mit k positiven Tiefen und Start N>1. Berechne die erste Hälfte und setze das Restbudget R an. Jede echte Rückkehr verlangt Einschluss in das gemeinsame Intervall. Bei negativem oder zu kleinem R, fehlender Klasse oder äußerer Lage scheitert die Rückkehr. Bei Innenlage erzwingt die Zweierbewertung sukzessive die Tiefen bis zu den letzten beiden. Ist der dann benötigte Wert minus drei keine reine Zweierpotenz, ist die Rückkehr ausgeschlossen. Andernfalls bleiben Summen- und Endprüfung. **Erste unbegründete Stelle** wäre, eine dieser Sperren für alle echten Halbpräfixe zu behaupten. Die Innenlücken beweisen Existenz solcher Sperren auf offenen Restdaten, nicht ihre Universalität.

## Widerspruchsversuch

Unterstelle eine primitive Zusatzperiode. Dann sind alle ungeraden Ziele verschieden, K positiv, und die strikte Kostenschranke sowie die Kettenhülle gelten gleichzeitig. Die analytische Schranke erzwingt eine endliche Obergrenze für N bei festem k,A und bekannter Preisuntergrenze. Um gegen die Mindesthöhe zu widersprechen, müsste diese Obergrenze für alle verbleibenden Paare zu klein sein oder der Resttest sie sämtlich verwerfen. **Erste Lücke** ist die fehlende uniforme Kontrolle des Quotienten aus verfügbarer Kapazität und $\exp(K/k)-1$. Obere Konvergenten lassen K klein werden. Das Ersetzen der variablen Korrektur durch null wäre unzulässig. Daher fehlt $N\le1$.

Beide Wege betreffen ausschließlich periodische Punkte. Die separate [Fluchtanalyse](COLLATZ_RUNDE50_UNBESCHRAENKTE_BAHNEN.md) schließt diese Lücke nicht.
