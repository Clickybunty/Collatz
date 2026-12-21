# Prüfmatrix zum Original und zur Rekonstruktion

Alle Zeilen bestanden. Die Symbole folgen der [Rekonstruktion](COLLATZ_RUNDE45_BEWEISREKONSTRUKTION.md).

|Nr.|Angriff|Entscheidender Test|
|---|---|---|
|1|i=0|X=n, M=h=1, c=b. Kein Präfix erforderlich.|
|2|b=0|z=x_i≥n einschließlich i=0.|
|3|b=i|c=0, z=X≥Mn. Gleichheit ist kein Zeuge.|
|4|c=R|Vor der letzten Rückkante ist noch genau die nötige Teilbarkeit garantiert. Danach entfällt sie.|
|5|h könnte verschwinden|Intervall liefert h≥M≥1, danach ph−1≥1.|
|6|Gebrochene Kopie|3 teilt die Differenz vor jeder Division. Nur die Differenz, nicht M/3, muss ganz sein.|
|7|Falsche Bewertung|Kopiertes Bild ungerade und 3h'+1=ph erzwingen v₂=log₂ p.|
|8|Sehr große Tiefe|p ist beliebige Zweierpotenz ≥2. Kein Maximum in pull oder copyBack.|
|9|Unerlaubte Umkehr|Es wird nur ein tatsächlich bezeugter Weg rückwärts gelesen. Für die Kopie wird die Zulässigkeit induktiv bewiesen.|
|10|Ausgelassene Starts|Jeder hinreichend große Vertreter der CRT-Klasse erfüllt das Wort. Keine Klassifikation aller gesperrten n beansprucht.|
|11|Endliche Liste|Positive Schrittweite und beliebiger Parameter L.|
|12|CRT|ggT der Moduln eins und je ein invertierbarer Faktor.|
|13|Bewertungskollision|k ungerade, n≡1 mod 3 selbst bei R=0.|
|14|Zirkelschluss|Zuerst Konstruktion ohne z, dann universeller Ausschluss durch endliche Rückrechnung.|
|15|Konvergenz unterstellt|Nur U(1)=1 im Original. Intervallbeweis arbeitet vollständig lokal.|
|16|Kleinheit|z positiv ungerade, Widerspruch bereits bei z=n. Bei z≤n wäre die Behauptung falsch.|
|17|I,R=0 oder I<u|Überlanges Wort abschneiden. Bei (0,0) bleibt Identität.|
|18|Uhrwechsel|C zählt 1+a Schritte pro U-Kante, Shortcut a. Ein gerader Treffpunkt wird bis zum nächsten ungeraden Wert fortgesetzt.|

## Belastungstests

Bei 11 sind u=2,r=0 und die Tiefen 1,2. Dennoch U³(7)=13=U²(11), weil die ternäre Bedingung für R=1 fehlt. Bei 19 folgt nach 29 der Wert 11, also ist auch die binäre Bedingung relevant. Die früheren Schwellen I≥u,R≥1 waren hinreichend. Ihre Erweiterung wurde durch Abschneiden und ein zusätzliches ternäres Digit geprüft. Kein reparaturbedürftiger Fehler im Satz. Kontrollrechnung und Umfang stehen in research/round45/control.json und tools45/control.py. Der Zähler windows zählt alle durch Monotonie gedeckten Unterfenster einschließlich null.
