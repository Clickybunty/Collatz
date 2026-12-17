# K4 · Eine Lücke selbst zwischen exakten Randwerten

**Bei beiden Prüftiefen gibt es 306er-Wörter mit überlappenden exakten Randhüllen, disjunkten Nullprojektionen und einer gemeinsamen nichtnegativen Belegung.** Der [Produktvergleich](COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md) verwirft alle vier Hauptwörter unabhängig. Damit ist der Nahtgewinn gegenüber isolierten Fenstern gezeigt. Gegenüber dem vollständigen globalen Filterpaket ist für diese Wörter kein zusätzlicher Ausschluss zu verbuchen.

## Modell und Suchumfang

Für $W=[i,i+4]$ links und $[i+4,i+8]$ rechts werden die [V2-Listen](COLLATZ_RUNDE35_V2_VERANKERUNG.md) derselben Rotation benutzt. Jede Hälfte eines Viererblocks enthält zwei verschiedene Tiefen. Bei gleicher Tiefe bis Abstand drei gilt Fehlergleichheit. P projiziert exakte Wege, Z projiziert Wege mit den beiden internen Bindungen und Fehlergesamtsumme null, Q projiziert gebundene nichtnegative Wege. Jede Projektion verlangt lokale Injektivität. Beim Vergleich von Q werden anschließend auch die Bindungen über die Naht geprüft. Für die Z-Widerlegung dürfen sie entfallen. Ein echter Zyklus liefert einen gemeinsamen Wert in allen Projektionen.

[Versuchsplan](COLLATZ_RUNDE36_PROTOKOLL.md) · [Suche](naht_runde36.py) · [Erweiterung mit K2](stark_runde36.py) · [unabhängige Kontrolle](pruefe_runde36.py).

| Bestand Runde 35 | geprüfte Starts | Muster passend | Größenfilter | rohe P beidseitig | Z-Konflikt mit überlappenden Z-Hüllen | auch P-Hüllen |
|---|---:|---:|---:|---:|---:|---:|
|1+1|4352|4352|704|685|34|34|
|2+2|4320|4320|630|525|35|24|
|4+4|4256|36|6|0|0|0|

Die [Kontrollen](research/round36/controls.json) schließen Vorstufen und Wiederholungen ein. Bei 1+1 im Wort 14A steht 842785 zwischen 842761 und 842809. Das 2+2-Beispiel hat vier Einsen. Beide sind Vorprüfungen, keine gemischten 4+4-Treffer. Die kurzen Kontrollen prüfen die Projektionsform, ohne gemeinsamen Q-Weg als Erfolgskriterium.

Beim ersten neuen Lauf endeten die Suchen nach 14294 und 1805 Versuchen. Zwei engere Nachsuchen nur für 1221/1221 prüften je 200000 Starts. Bei 53803 bzw. 53712 zulässigen disjunkten P-Paaren mit überlappenden Hüllen wurde stets ein gemeinsamer Z-Wert gefunden, teils direkt durch homogene Verschiebungen. Das ist kein Unmöglichkeitsbeweis. Die erweiterte Auswahl verschiedener Muster lieferte nach 7286 Versuchen den starken Treffer bei h=14. Bei h=20 ergaben 50000 Starts einen starken lokalen Konflikt. Erst die [vollständige Komposition](schnitt_runde36.py) fand dazu positive Wege. Der erste Brückengenerator verfehlte den Einsenlauf. Die korrigierte rechte Brücke mit 22 Zweien bei 119 Schritten und Summe 141 gelang im Versuch mit Index 708. Beide Anpassungen sind im Protokoll separat ausgewiesen.

Alle vier vollständigen Wörter haben positive Bilanz $k=306,A=485$, sind primitiv und erfüllen den logarithmischen Vergleich, mod 5 und 7, maximale Einsenlauflänge sechs, globale M02 und D03 auch mit V2-Höhen. Die Konstruktion reservierte acht zusätzliche exakte Schritte je Ende. Nur h gehen in die Hüllen ein. Das Feld free belegt zwei verschiedene exakte Kantenbelegungen pro Lücke. Die gemeinsame Fortsetzbarkeit dieser lokalen Zeugen wird nicht vorausgesetzt.

## Die vier Ergebnisse

| h, N, i | Tiefen | P links | P rechts | Zahl Z links/rechts | Zahl Q links/rechts | gemeinsame Q-Werte vor/nach Nahtbindungen |
|---|---|---|---|---:|---:|---:|
|14, 10087, 103|1221/1221|486623|486635|11/15|27/29|21/4|
|20, 64763, 89|1221/1313|1369199|1369235|16/4|34/15|8/1|
|14, 25727, 113|3131/1441|2235671, 2236643|2236547|162/1|161/13|11/4|
|20, 25535, 150|1221/1441|1732727, 1733699|1732739|119/1|126/10|6/2|

Die Z-Mengen sind in jeder Zeile disjunkt. Ihre konvexen Hüllen schneiden sich. Bei den letzten beiden liegt der einzige rechte Z-Wert streng zwischen den beiden linken P-Werten. Die nichtnegativen Fehlerfolgen dort lauten $(480,72,480,72,72,768,768,72)$ und $(48,624,624,48,48,192,192,48)$. Sie erfüllen auch die aktiven Nahtbindungen. Die Nachprüfung der Außenlisten reserviert alle neun lokalen Gitter gegen alle fremden Listenminima. Jeder einzelne lokale Weg hat somit eine globale injektive Vervollständigung im reinen Zuordnungsmodell. Nach der Produktprüfung bleibt kein einziger Wert.

| Wortdaten | vollständige Projektionen und Weglasszeugen | positive Nahtzeugen |
|---|---|---|
|[10087](research/round36/seam14.json)|[Relationen](research/round36/relations14.json)|[4 Werte](research/round36/joins14.json)|
|[64763](research/round36/seam20.json)|[Relationen](research/round36/relations20.json)|[1 Wert](research/round36/joins20.json)|
|[25727](research/round36/seamWide14.json)|[Relationen](research/round36/relationsWide14.json) und [112434 linke Wege](research/round36/leftWide14.json.gz)|[4 Werte](research/round36/joinsWide14.json)|
|[25535](research/round36/seamWide20.json)|[Relationen](research/round36/relationsWide20.json) und [35377 linke Wege](research/round36/leftWide20.json.gz)|[2 Werte](research/round36/joinsWide20.json)|

## Kleine arithmetische Zertifikate

Für 10087 seien $a,b,c,d,f,g,h,i,j$ die neun nullbasierten Listenindizes, h und i hier lokale Variablen. Je Seite werden die Fehlerdifferenzen zur dritten bzw. vierten passenden Kante in der Reihenfolge der ersten beiden Kanten und dann die Nullsumme gebildet. Teile die sechs Zeilen durch 12. Mit den [gespeicherten Zeilen](research/round36/kernels.json) liefert die Gewichtung $(-7,-17,-49,42,42,42)$
$$2(2b-d+27)=168(-a-b+2c+2f+g-4h).$$
Aber $-22\le2b-d\le40$, also liegt $2b-d+27$ zwischen 5 und 67. Lean prüft dies mit seam14.

Für 25727 lauten die drei linken Zeilen nach Division durch 12
$$-12a+8b+12c-8d=-8,\quad-3b+8c+3d-2f=-4,\quad-12a+5b-4c+5d+2f=2.$$
Rechts gelten
$$-3f+16g+3i-2j=-7,\quad-24g+152h-16i=0,\quad-3f-8g+104h+13i+2j=-21.$$
Links kombiniere mit $(-175,-11,-91)$, rechts mit $(1685,-2187,581)$. Nach Ausklammern von zwei folgen
$$b\equiv80f+631\bmod228,\qquad f\equiv1104j-11998\bmod3400.$$
Bei $0\le j\le13$ liegen die kleinsten nichtnegativen rechten Vertreter bei 1602, 2706, 410, 1514, 2618, 322, 1426, 2530, 234, 1338, 2442, 146, 1250, 2354. Nur $f=146$ passt in 0 bis 176. Das ist $2234795+12\cdot146=2236547$. Links wäre nun $b\equiv227\bmod228$, obwohl $0\le b\le209$. [widePhase und wideGap](formal/lean/CollatzFormal/Cover36.lean) prüfen genau diese Rechnung. Der tatsächliche rechte exakte Weg ist $(2236547,3354821,629029,117943,176915)$.

## Minimalität und Kosten

Bei jedem Wort sind im festen Listenmodell zwei Bindungen und eine Nullsumme je Seite gemeinsam inklusionsminimal. Unter drops stehen die sechs gemeinsamen Neunerwege bei Weglassen jeweils einer Zeile, links 0 bis 2, rechts 3 bis 5. Die Naht ist dabei identisch, Nahtbindungen sind keine Hintergrundannahme dieser sechs Zeilen. Ohne gemeinsame Naht genügen die P-Zeugen. Die [minimale Zahl von Indexintervallen](COLLATZ_RUNDE36_K2_ELIMINATION.md) ist eine andere Messgröße.

| N | Anfangspaare für Z | Anfangstripel für Q und Weglassen | exakte Tests links + rechts | direkt über acht Kanten |
|---|---:|---:|---:|---:|
|10087|1533|28308|38+47|39|
|64763|1499|32867|43+52|44|
|25727|35241|2334087|223+190|225|
|25535|12500|563028|148+147|151|

Die ersten Spalten zählen mögliche Starts der jeweiligen Enumeration, die letzten Spalten tatsächlich versuchte Einzelschritte. Ein Nullmoment mit zwei gleich häufigen Fehlern erzwingt $g=-e$, also genügt ein Anfangspaar. Für frei gebundene Wege genügen drei Werte. Die direkte exakte Prüfung ist hier die billigere Suche. Der Vorteil der Kongruenzen liegt im kurzen, auf andere Boxen übertragbaren Widerspruch. Bei Fortsetzung vom Minimum scheitert die vorgegebene Tiefe nach 28, 28, 22 bzw. 28 korrekten Vorwärtsschritten.
