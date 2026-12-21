# Forschungsberatung zur Runde 46

**Projektleitung Stevan Menicanin · 21. Dezember 2026 · Vorentscheidung**

Empfehlung zur Freigabe eines begrenzten Forschungsauftrags mit zwei getrennten Kandidatenmengen. Höchste Priorität hat die gemeinsame Prüfung der Werte nahe einem hypothetischen Zyklusminimum. Die Einmündungstabelle dient parallel als Kontrollproblem für die Verdichtung von Bedingungen. Die eigentliche Runde 46 wurde nicht begonnen.

[Mathematische Anlage mit Rechenblock](COLLATZ_RUNDE46_MATHEMATISCHE_ANLAGE.md) · [Vorgeschlagener Auftrag](COLLATZ_RUNDE46_STRATEGIEVORSCHLAG.md)

## 1. Was der Perspektivwechsel leisten kann

Die Frage der Projektleitung ist fruchtbar, wenn jede Verwerfung mit ihrer Begründung und ihrer Bezugsmenge gespeichert wird. Eine Folge von Filtern über verschiedene Bezugsgrößen hat keine gemeinsame Restmenge. Ein Kandidat im Siebenerfenster kann längst nachweislich zur Eins gelangen. Eine natürliche Zahl, die **alle** Fenster übersteht, wäre bereits ein Komponentenminimum außerhalb der Einskomponente.

Das bisher auffälligste Merkmal der Restmenge ist ihre starke Zerlegbarkeit. Im Siebenerfenster gibt es relativ wenig Wechselwirkung zwischen Anfangswort und ternärem Anschluss. Bei einem geschlossenen Umlauf ist die Lage anders. Derselbe niedrige Wert verbraucht eine erlaubte arithmetische Position, einen zeitlichen Abstand, einen Vorgänger und einen Teil der globalen Korrektur. Das ist der Ansatzpunkt für eine gemeinsame Unvereinbarkeit.

## 2. Forschungsbasis und Wiederaufnahme

Lokaler Stand beim Einstieg 3678e475aea28e2953b8a9c18b2562222ca19096 auf main. Die bereits fehlende Graphdatei, die beiden bereits im Arbeitsbaum fehlenden Runde-45-ZIPs sowie sämtliche vorgefundenen freien Dateien bleiben unverändert. Beide Archive wurden direkt aus dem Git-Objekt gelesen. CRC und die beiden SHA-256-Werte in COLLATZ_RUNDE45_SHA256.txt stimmen. Die Beratung verändert keine Forschungsresultate.

Die Runden 1–43 sind über [Gesamtaudit](COLLATZ_RUNDE44_GESAMTAUDIT.md), [Klassifikation A–V](COLLATZ_RUNDE44_KLASSIFIZIERUNG.md), [Satzindex](COLLATZ_RUNDE44_SATZINDEX.md), [Abhängigkeiten](COLLATZ_RUNDE44_UNABHAENGIGKEIT.md) und [offene Ziele](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) berücksichtigt. Hinzu kommen die unten verlinkten Originaltexte und der [Stand 45](UEBERGABE_AN_CHATGPT_RUNDE_45.md). Dies ist eine gezielte Wiederprüfung, kein neuer Gesamtaudit aller historischen Dateien.

|Bestand|Bereits geleistet|Offene Differenz|
|---|---|---|
|1–16, Audit T01–15, X01–04|Asymmetrie, Wortidentitäten, rationale Schließung, Gegenmodelle zu relativen und absoluten Verlusten|Integrale gemeinsame Schließung samt Minimalität|
|17–26|Uhrwechsel, Masken, Bewertungen, Extrema und Marken. [Runde 26](COLLATZ_ZYKLENFILTER_RUNDE_26.md) behandelt enge Höhenverhältnisse|Keine Übertragung enger Höhenannahmen auf beliebige Umläufe|
|27–33|Ränge, lokale Niedrigkeit, Fenster und Potenzabstände, insbesondere [Runde 29](COLLATZ_RUNDE29_P2_HOEHEN.md) und [Nachbarbrüche](COLLATZ_RUNDE32_P3_MULTIPLIKATIVE_STRUKTUR.md)|Zeitliche Reihenfolge und gleichzeitige Belegung mehrerer niedriger Punkte|
|34–39, T25–30, X05–08|Vorzeichen, Teilmomente, gemeinsame Restträger und Reservierungen. Konkrete diskrete Modelltrennungen|Die Ziele H, H2 und H3 haben verschiedene Voraussetzungen. Der universelle Zulässigkeitsnachweis fehlt.|
|40–42|[Erster Schnitt](COLLATZ_RUNDE41_FEHLENDES_LEMMA.md), [Drittelbilanz](COLLATZ_RUNDE41_DRITTELBILANZ.md), [Fensterzählung](COLLATZ_RUNDE42_FENSTERZAEHLUNG.md), [Kompensation](COLLATZ_RUNDE42_KOMPENSATION.md)|Gleichheit am Ende und zulässiger positiver Innenrest getrennt behandeln. X09 widerlegt eine kurze allgemeine Abstiegsfrist.|
|43–44|[Restzählung](COLLATZ_RUNDE43_RESTKLASSEN.md), [Wortpaare](COLLATZ_RUNDE43_EINMUENDUNG.md), [Kandidatenbaum](COLLATZ_RUNDE43_KANDIDATENMENGEN.md) und escapeIff|Das Entweichen der Minima ist eine Äquivalenz. Verzweigung und kleiner Anteil genügen nach X11 nicht.|
|45|[Hauptsatz](COLLATZ_RUNDE45_HAUPTTHEOREM.md), [Mehrstellenbeweis auf Papier](COLLATZ_RUNDE45_VERALLGEMEINERUNG.md), [Minimumansatz](COLLATZ_RUNDE45_RUECKKOPPLUNGEN.md)|X10 und X12 verbieten uniforme lokale Fenster. Keine globale Entleerung, kein Ausschluss des Einzelstarts durch wechselnde Zeugenfamilien.|

## 3. Befund zur Restmenge A–K

Die Datei [results.json](research/round43/results.json) enthält Zähler und Beispiele, keine flache Liste aller 188.244 Reste. [research43.py](research43.py) liefert den affinen Generator, [verify43.py](verify43.py) wurde erneut über eine volle Periode ausgeführt. Die direkte, rein inverse und seitliche Erstzuordnung ergab 3.984.714, 228.938 und 77.080 Ausschlüsse. Zusammen 4.290.732 von 4.478.976 ungeraden Resten modulo 8.957.952. Die Reihenfolge beeinflusst die Erstzuordnung. Die offene Vereinigung ist unabhängig davon. Die [Anlage A](COLLATZ_RUNDE46_MATHEMATISCHE_ANLAGE.md) enthält den zusätzlich ausgeführten Rechenweg.

|Frage|Befund für n≥7000, i,b≤7|
|---|---|
|A,K Gemeinsame Eigenschaften|n≡3 mod 4, n mod 16 in {7,11,15}, n mod 9 in {0,1,3,6,7}. Alle sieben positiven Präfixindizes liegen strikt über n. Für jedes Ziel fehlt jede kleinere Quelle bis b=7. Die genannten kleinen Resttests allein reichen nicht.|
|B Dreierteilbarkeit|116.640 ja, 71.604 nein. Dreierfreiheit am Start wäre für K1 und K2 eine unzulässige pauschale Zusatzannahme.|
|C Präfixe|46 exakte Tiefenwörter. Alle werden mehrfach dargestellt. Ein Wort spezifiziert alle sieben ungeraden Übergänge und die vollständigen dazwischenliegenden Halbierungen.|
|D Hebungen|162 binäre Reste zu 46 Wörtern. Pro Wort mit Tiefensumme A gibt es 2^(11−A) binäre Hebungen. 1.168 ternäre Reste kommen vor. Bei festem x sind jeweils 1.141 oder 1.168 t möglich.|
|E Anschluss|Zwei nichtleere Profile der Fensterzulässigkeit je Richtung. Für sämtliche legalen, tiefenbeschrifteten Rückwörter bis Länge sieben ab n ohne Kleinheitstest ergeben sich dagegen 443 Typen.|
|F Primfaktoren|Das Gitter kontrolliert nur 2 und 3. Keine Klasse erzwingt oder verbietet einen festen Primteiler ab 5. Vollständige Wortnenner sind eine andere Frage.|
|G,H Familien und Redundanz|126·1.168+36·1.141=188.244. Ein einziges fehlendes Rechteck erklärt die Kopplung. Der Zeuge 81z=64n−33 erfasst die Differenz bei Anfang 12 und n≡60 mod 81. Spätere Schritte dürfen die hier redundanten Ziffern benötigen.|
|I Spätere Ergebnisse|R44 beweist eine Zieläquivalenz, R45 liefert Gegenfamilien für beschränkte Verfahren. Keines streicht als solches eine ganze weitere F₇-Klasse. Für den zusätzlichen Fall K2∩K3 scheiden 116.640 aus.|
|J Wachstum|18.688 Klassen beginnen mit mindestens sieben Einsen. Rest −1 modulo 4096 erzwingt mindestens elf. Andere Klassen steigen über den Start trotz zwischenzeitlicher Verluste.|

**Besonderheit der dreierfreien Schicht.** Die einzige fehlende Teilmenge des Produkts beginnt ternär bei 60 modulo 81 und ist somit vollständig durch drei teilbar. Für 3∤n zerfällt die offene Relation exakt als Produkt aus 162 binären und 442 ternären Resten. Bei zusätzlichem u=2 bleiben 36·442=15.912. Damit liefert eine Suche nach weiteren versteckten binär-ternären Konflikten innerhalb genau dieses Ja-Nein-Filters auf der dreierfreien Schicht keinen Gewinn. Ein neuer Test muss zusätzliche Information wie Zielhöhe, exakte Anschlusszeit oder zyklische Belegung einbringen.

## 4. Übertragbarkeitsmatrix

K1 ist das kleinste positive Gegenbeispiel, falls eines existiert. K2 umfasst Minima aller schwachen Komponenten außer der Einskomponente. K3 sind Minima primitiver Zusatzzyklen, K4 deren beliebige Glieder, K5 echte Vorläufer außerhalb des Zyklus und K6 Starts unbeschränkter Bahnen. Die Spalten sind Rollen und dürfen sich überschneiden. Für U-Tests betrachten wir ungerade Zustände. Gerade K4–K6 sind über die klassische Bahn gesondert zu behandeln. „Bedingt“ nennt einen Zusatz, der nicht aus der Kategorie allein folgt.

|Aussage bzw. Filter|K1|K2|K3|K4|K5|K6|
|---|---|---|---|---|---|---|
|T01–09, T15 Schritt, Wort und Bewertung|ja|ja|ja|ja|ja|ja|
|Kein Erreichen von 1|ja|ja|ja|ja|ja|ja|
|Kein späteres Bild unter dem Start|ja|ja|ja|nur Minimum|bedingt|bedingt|
|Kein kleinerer Partner, F₇ ab Schwelle, F01–08 je nach Voraussetzung|ja|ja|nur auch K2|nur auch K2|nur auch K2|nur auch K2|
|T11 Dreierfreiheit des Starts|bei Zykluslage|bei Zykluslage|ja|ja|offen|offen|
|T12 ungerade 3 mod 4|ja|ja|ja|bedingt|bedingt|bedingt|
|T13–14 terminale Marke ≥4N am eigenen Start|bei K3|bei K3|ja|am Minimum|am späteren Minimum|entfällt|
|T08–10, T21, E05–09, E11 geschlossene primitive Periode|bei K3|bei K3|ja|ja, rotieren|erst am Zyklus|nein|
|T16–20 Rang und Schalen|bei passenden Abschnitten|ebenso|ja mit Höhenannahmen|ja mit echter Untergrenze|nur geeignete Abschnitte|ja ab geeigneter Untergrenze|
|T22–24 erster Schnitt ab Minimum|bei Schnitt und Hypothesen|ebenso|ja mit Hypothesen|nach Rotation|erst am Zyklus oder lokal bedingt|nur lokal bedingt|
|T25–30, O04/O08 Modell- und Reservierungsfilter|nur mit Abbildung ins Modell|ebenso|ebenso|ebenso|am Zyklus bedingt|keine automatische Übertragung|
|T35, E10 injektive unendliche Bahn|bei K6|bei K6|nein|nein|nein|ja|
|T31–34, T36–42, X01–12|übergreifende Zielbrücken, Uhren, Beispiele und Methodengrenzen|entsprechend|nur passende Teilaussage|ebenso|ebenso|ebenso|

Die Rollen der letzten Zeile sind inhaltlich zu trennen. T31 und E12 betreffen den gesamten K2-Schnitt, T32 verlangt die Induktionshypothese, T33 ist Erreichbarkeit, T34 eine C-Kante, T36–39 sind Grenzen von Beweisverfahren. T40 und T42 sind Tabellenbefunde, T41 ist eine bedingte Zyklusschranke. Die F-Regeln mit direktem Abstieg gelten zusätzlich für K3. Ein allgemeines F-Verbot gilt dort nicht. Für K6 kann man für einzelne Fragen am global kleinsten Bahnpunkt neu starten. Dieser ist nicht automatisch Komponentenminimum.

**Logischer Grund.** Ein kleinerer z mit gemeinsamer Bahn wäre beim kleinsten Gegenbeispiel selbst ein kleineres Gegenbeispiel. Beim Komponentenminimum widerspricht er der Definition. Beim Zyklusminimum kann z außerhalb der Periode liegen. Dann muss z bei einem tatsächlichen Zusatzzyklus ebenfalls scheitern, was die Minimalität innerhalb der Periode nicht verletzt. Die Zusatzannahme der Konvergenz aller Zahlen unter N würde diesen Fall ausschließen, wäre für einen isolierten Zyklusbeweis unbegründet.

Eine eigene Obermenge Z₇ für K3 ergibt sich aus fehlendem Abstieg und Dreierfreiheit. Sie hat **329.508** Zellen auf dem Vergleichsmodul. Das Weglassen der 257.904 Zellen außerhalb von F₇ wäre ein logischer Fehler. Die Zahl der ausgeschlossenen dreierteilbaren Klassen in diesem eigenen Vorfilter ist 164.754. Die Umkehrung „jede überlebende Zelle repräsentiert ein Zyklusminimum“ ist ebenfalls falsch als Schlussregel.

## 5. Dreierfreiheit, Rückkehr und Häufigkeiten

C(x) ist klassisch 3x+1 bzw. x/2, S kombiniert am ungeraden Start die erste Halbierung, U alle Halbierungen. Die Regel 2→1 modulo 3 gilt für C. Für S ist 5→8, für U ist 11→17 ein Gegenbeispiel. Auf einer C-Periode gibt es keine zwei benachbarten Zweierreste und keinen Nullrest. Bei k ungeraden Schritten mit Tiefen a_i und Summe A zählen die Blöcke von 3x_i+1 bis einschließlich x_(i+1) je ceil(a_i/2) Zweierreste. Damit ist die Differenz zwischen der Zahl der Einser- und Zweierreste gleich der Anzahl gerader a_i. Auf U-Ebene ist x_(i+1)≡(−1)^a_i mod 3. Die gesamte Dreierfreiheit folgt bereits aus echten zyklischen Kanten. Sie liefert keine unabhängigen Ausschlussfaktoren für jede Zwischenhöhe oder für 2^jN. Das klassische Maximum ist 3M+1 für das ungerade Maximum M.

Am Minimum N>1 hat der letzte ungerade Vorgänger P=(2^aN−1)/3 Tiefe a≥2, weil bei a=1 der Vorgänger kleiner wäre. Die absteigende Kette enthält 2N und 4N, bei a≥3 zusätzlich 8N. Der Rohwert am Beginn der Kette ist genau 2^aN. Für einen dreierfreien Vorgänger gilt 2^aN mod 9 in {4,7}. Exhaustion nach der Ordnung sechs von 2 modulo 9 ergibt

|N mod 9|1|2|4|5|7|8|
|---|---|---|---|---|---|---|
|zulässige a mod 6|2,4|3,1|2,0|3,5|4,0|5,1|
|kleinstes a≥2|2|3|2|3|4|5|

Jeder dreierfreie Rest erlaubt lokal unendlich viele Tiefen. Bei zusätzlicher oberer Höhe M muss 2^aN≤3M+1 gelten. Beispielsweise verlangt N≡8 mod 9 schon 32N≤3M+1. Verletzt eine unabhängig belegte Höhe das, fällt die ganze Familie. Ohne Höhe entsteht kein Ausschluss des Restes. Für einen Vorgänger an anderer Stelle gilt nur die lokale Mindesthöhe, nicht generell a≥2. Für a=1 muss das Ziel y≥(3N+1)/2 sein. Das schließt diese Tiefen an sämtlichen niedrigen Zielen aus.

Eine einfache minimale Unverträglichkeit in der lokalen Lockerung besteht aus N≡7 mod 9, a=2 und dreierfreiem ganzzahligem P bei festgehaltener Vorgängerformel. N=7 liefert P=9, a=4 liefert bei N=7 den Wert 37, und N=19 liefert bei a=2 den Wert 25. Damit ist die Wirkung jeder der drei Bedingungen sichtbar. Diese Belege betreffen offene Kanten, keine Zyklen. Die Asymmetrie 4x−(3x+1)=x−1 erklärt den Verlust bei Tiefe ≥2. Bei Tiefe eins ist Wachstum möglich. Erst der gemeinsame Wortrest entscheidet die Rückkehr.

## 6. Verfeinerungsbaum und dauerhafte Ausnahmen

Für F_j ist der sichere gemeinsame Modul oberhalb einer bewiesenen Schwelle M_j=2^(1+floor(j log₂3))·3^j. Das Verhältnis M_(j+1)/M_j ist 6 oder 12. Von sieben nach acht sind es sechs. Je Elternrest r sind r+tM_j für 0≤t<6 zu prüfen, insgesamt 1.129.464 potenzielle Kinder der offenen Zellen. Diese Zahl enthält keine Prognose über offene Kinder. Die Schwellen H_j und H_(j+1) müssen beide gelten. Für den Bereich darunter sind echte Vertreter einzeln zu behandeln. Der K3-Vorfilter benutzt einen eigenen Baum mit nur einer Dreierstelle bis zusätzliche Rückwörter mehr verlangen.

Mit kanonischen Resten in [1,M_j] wächst der Vertreter genau bei positiver Hebungsziffer. Schließlich lauter Nullziffern sind notwendig und hinreichend für einen gemeinsamen positiven Restvertreter. Ob er die tatsächlichen Tests besteht, verlangt gesonderte Prüfung unterhalb der Schwellen. Ein 2-adischer und ein 3-adischer Grenzwert müssen beide vom selben positiven Integer stammen. Der Wert −1 im rein binären Einserwort zeigt bereits die Grenze. Eine unbegrenzt wiederholte feste Tiefenfolge mit Blocklänge k und Offset B kann für einen natürlichen Start nur beim rationalen Fixpunkt B/(2^A−3^k) beginnen. Durch Iteration ist die Differenz zum Fixpunkt durch beliebig hohe Zweierpotenzen teilbar, da der Nenner ungerade ist. Ist der Quotient kein positiver Integer, ist eine endlose Wiederholung ausgeschlossen. Ein vorangestelltes Präfix verschiebt diese Aussage zum Blockbeginn. Endlich häufige Wiederholungen können unbeschränkt lang sein.

R45 liefert selbst bei festen u=2,r=0 wechselnde Starts für jedes endliche Fenster. Die verschachtelte ternäre Wahl n≡1 mod 3^R für alle R würde n=1 erzwingen. Endliche Glieder der dreierfreien Familien sind damit nicht als K3 oder K4 ausgeschlossen. Die Anker 3 und 9 des Papierzusatzes schließen die Starts selbst als K3 und K4 aus, erlauben aber Vorläufer. Bei der Familie mit Anker 1 und mindestens zwei ternären Stellen gilt N≡1 mod 9, also a≡2 oder 4 mod 6. Weitere Präfixbedingungen und Höhen müssen erst gekoppelt werden. Ein strikter Rangabfall für alle formalen Zweige scheitert. Ein wirksamer Rang nur für feste natürliche Kandidaten wäre beim F-Zweig bereits ein Beweis der vollen Rückkehr.

## 7. Entscheidungen zu den 15 Beratungsfragen

1. **Perspektivwechsel.** Empfehlenswert, wenn vor jeder Schnittbildung die Rolle des Kandidaten feststeht.
2. **Schon erledigt.** Wortmasken, feste Fensterzählung, die logische Schnittäquivalenz, lokale Marken und mehrere Budgetschranken sind verfügbar. Die allgemeine Unvereinbarkeit ihrer Projektionen ist offen.
3. **Informationsgehalt.** Exakte endliche Nichttreffer ab einer Schwelle, mit zwei Anschlussprofilen und 46 Präfixen.
4. **Eigene Mengen.** F₇ für K1/K2 und Z₇ für K3. Die andere Zielsetzung ändert bereits die Ausgangszahl.
5. **Weitere Filter.** Rückmarken unter unabhängiger Höhe, Abstände im unteren Gitter, zyklische Zeitbelegung und gleichzeitige Reservierung desselben Schnittwertes.
6. **Auffällig.** Die einzige Differenz der zwei offenen Profile ist eine Klasse modulo 81. Niedrige Zykluswerte erfüllen hingegen alle dasselbe lokale Vorwärtsgitter.
7. **Konflikte.** Ein erzwungener Vorgänger kann dreierteilbar oder zu hoch sein. Ein positiver Rest kann kleiner als der erforderliche Gitterabstand sein. Ausreichende Einzelkapazitäten können dieselbe Position zweimal beanspruchen.
8. **Klassifikation.** Für feste Horizonte und explizite Höhen ja. Keine begründete endliche Liste aller unbegrenzten natürlichen Pfade. Selbst bei gleichen Exponentensummen ändern sich Offsets.
9. **Unendliche Familien.** Der Zeuge modulo 81, markenabhängige Höhenverbote und unzulässige periodische Fortsetzungen schließen je ganze Familien im passenden Modell aus.
10. **Grenze 45.** Keine uniforme Uhr aus u,r, endlichwertigen Zusätzen oder einer festen Zahl exakter Anfangstiefen.
11. **Eigene Ergänzung.** Die Zahl m der Besuche im Band [N,21N/20] erfüllt m≤8k−5A. Der [Beweis in B2](COLLATZ_RUNDE46_MATHEMATISCHE_ANLAGE.md) benutzt ganzzahlige Koordinaten jedes Besuchsabstands. Es ist kein Beweis der historischen Neuheit.
12. **Priorität.** Restabhängigen Abstand am ersten inneren Schnitt mit dieser Zeitbelegung verbinden und den Nullrest getrennt prüfen.
13. **Erste Lemmas.** B1–B3 unabhängig widerlegen oder formalisieren. Danach die gleichzeitige Erreichbarkeit der Extremalbelegungen testen.
14. **Publikationspotenzial.** Eine allgemeine Familie von Besuchs- und Rangschranken mit striktem Zusatzgewinn gegenüber früheren Schranken wäre interessant. Die Zweiprofilstruktur allein ist ein endlicher Befund. Prioritätsprüfung steht aus.
15. **Auftrag.** Der [Strategievorschlag](COLLATZ_RUNDE46_STRATEGIEVORSCHLAG.md) enthält Arbeitspakete, Abbruchkriterien, Kontrollen und Lean-Anschlüsse.

**Antwort auf die Schlussfrage.** Der aussichtsreichste gemeinsame Zwang ist die einmalige, zeitlich konsistente Belegung derselben ganzzahligen Zustände. Er kann lokal einen Widerspruch erzeugen. Eine allgemeine Selbstaufhebung ist nicht bewiesen. Vollständige Schließung und Ganzzahligkeit selbst als unerfüllbar zu postulieren würde das Ziel lediglich wiederholen.
