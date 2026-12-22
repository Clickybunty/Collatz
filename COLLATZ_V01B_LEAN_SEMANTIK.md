# 322 Verknüpfungen aus 132 historischen Kurzaussagen

[Einzeltabelle](v01b/semantik.csv) enthält den historischen Wortlaut, den ausgeschriebenen Lean-Typ, die Signaturstelle, direkte Verweise, erreichbare benannte Definitionen, Objektcode und fachliches Urteil. Die Reihenfolge ist diejenige der nichtleeren Namensfelder in v01/zuordnung.csv am Commit aca0f6f. Die Spalte Typ ist für sämtliche Quantoren einschließlich Abschnittsvariablen maßgeblich. Die Signatur ist ein Quellauszug bis zum ersten Definitionszeichen. Die ursprüngliche Typ- und Axiomermittlung stammt aus V01. Transitiv gezählt werden nur projektinterne Deklarationen. Die handgesetzten Urteile in ratings*.txt beziehen sich auf die Funktion im jeweiligen Nachweis, nicht auf die Gleichheit einer Überschrift mit einem formalisierten Volltext.

|Status|Zahl|Bedeutung in dieser Revision|
|---|---:|---|
|L1|159|Der bezeichnete mathematische Schritt wird im in der Typzeile angegebenen Bereich bewiesen. Zusammengesetzte Aussagen benötigen die übrigen Schritte.|
|L2|3|Die formale Aussage liefert einen stärkeren Schritt.|
|L3|8|Der einzelne Satz deckt nur eine schwächere Aussage ab.|
|L4|12|Zusatzvoraussetzungen müssen beim Zitieren mitgeführt werden.|
|L8|140|Technische Unterstützung oder endliche Teilrechnung.|
|übrige|0|Keine dieser Kategorien als vorrangige Einstufung vergeben.|

**Grenzen der Zählung.** Alle 322 Namen sind sachlich einordenbar. 162 sind direkte oder stärkere Beiträge, 140 unterstützen die Argumentation und 20 erfordern einen expliziten Anschluss. Keine falsche Namensidentität festgestellt. Das ist keine Zählung von 162 vollständig formalisierten historischen Gesamtbehauptungen. Insbesondere zählt R39.08 mit 33 numerisch positiven Einzelwerten. Minimum sieben, Maximum 133. Erst die Verbindung mit flowCut und einem Nachweis, dass die Kandidaten wirklich in den Gittern liegen, erlaubt einen Ausschluss.

## Kritische Übergänge

* L030. Bei verschiedenen Steigungen kostet jede zu vermeidende Gleichheit höchstens einen Parameter. Für m Gleichheiten genügen m+1 verschiedene zulässige Gitterpunkte. Ohne diese Zusatzinformation kann schon ein einziger erlaubter Punkt durch eine Kollision besetzt sein.
* L035–036. Die Schnittstablemmata zeigen keine unbeschränkte Familie. Das freie h ist als eigener Existenznachweis zu führen. L052 skaliert c mit. Bei x=y=1,D=4,c=1 und Faktor zwei gilt 8=6+2, während 8≠6+1.
* L073 und L187. Der Widerspruch folgt unter Cover bzw. JointCover. Der Typ beweist keine dieser beiden Prämissen. Cycle als Widerspruchsannahme ist legitim. Die Überdeckung muss unabhängig für jeden möglichen Kandidaten gezeigt werden.
* L159. Der logarithmische Vergleich übernimmt eine Schranke. L162 ist dagegen bereits auf einen am Minimum markierten Cycle bezogen. Weder k noch die Anzahl der lokalen Minima ist die klassische Zeit.
* L197. Der Abstand zum Viertel ist (x−1)/(4(3x+1)), keine Lücke der Größe 1/4. L204 testet den Abstand zur ganzen Zahl, nicht das Verschwinden der aufsummierten Drehung selbst.
* L247. Falls fordert Abnahme nur bei ungeradem x und beiden Werten über M. Der Gegenbeweis für jedes m baut die Klasse −1 auf, nicht jede einzelne Klasse. Dies genügt gegen ein Verfahren, das Monotonie auf allen Klassen benötigt.
* L322. Aus full erhält man die Umkehrung über L321 und L320. Wähle für jedes der endlich vielen n≤L ein j mit ¬K(j,n). Das Maximum dieser j reicht durch Verschachtelung. Die Abhängigkeit von L bleibt.

[Gesamtregister](v01b/saetze.csv) verknüpft die 1000 V01-Typen mit den 322 Einträgen. Die übrigen 678 sind nicht durch diese spezielle historische Zuordnung abgedeckt. Eine vollständige manuelle Untersuchung aller expliziten und impliziten Annahmen jeder Beweiszeile bleibt offen.
Von den 678 außerhalb der ursprünglichen Namensverknüpfungen wurden im weiteren Verlauf 136 anhand ihres Typs und ihrer Beweisrolle bearbeitet. Die zusätzlichen Angaben stehen in der Prüfliste unter T-IDs. Der Nachtrag enthält auch sechs Überschneidungen mit der alten Linkliste, während T0001–T0006 nur in der Prüfliste bewertet sind. Die 64 Blockurteile verwenden denselben allgemeinen Bereichsbeweis mit jeweils eigenem Index.
