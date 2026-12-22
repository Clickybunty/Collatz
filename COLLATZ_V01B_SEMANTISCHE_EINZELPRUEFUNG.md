# Aussage, Nachweis und Objekt

Die kleinste bewertete Einheit ist je nach Primärquelle ein Schritt eines formalen Beweises oder eine historische Registerzeile. Zum Prüfen eines Zitats zuerst Quelle und Index feststellen, danach Typ einschließlich aller Quantoren, Objektcode und Abhängigkeiten lesen. Erst zuletzt den Kurztext verwenden. Ein formaler Beweis von A⇒B rechtfertigt die Behauptung B nur nach Nachweis von A im identischen Modell.

## Drei Gegenproben

1. **Dreierfreiheit.** Für ungerade n ist 3n+1 kongruent eins modulo drei. Halbieren bewahrt Dreierfreiheit. Jede positive T-Periode enthält einen ungeraden Schritt, denn ausschließliches Halbieren fällt strikt. Rotation liefert Dreierfreiheit an jeder Stelle, einschließlich der geraden. Die U-Periode erbt sie. Die Konstruktion in [Errata](COLLATZ_V01B_ERRATA.md) zeigt dagegen unendlich viele durch drei teilbare Vorläufer. Bereits 3→10→5 demonstriert den Objektwechsel. Für ein beliebiges Einzugsgebiet ist M ungerade, weil sonst M/2 darin läge. Bei M≡2 modulo drei wäre (2M−1)/3 ein kleinerer ungerader Vorgänger. Dieser Beweis verbietet M≡0 nicht.
2. **Letzter Schritt.** Beim Zyklusminimum N>1 ist U(N)>N, denn eine Fixpunktgleichung verlangte (2^a−3)N=1. Daher hat die erste Kante Tiefe eins. Der letzte ungerade Vorgänger y>N erfüllt 2^a N=3y+1>3N, also a≥2. Für N≡1 modulo drei ist a gerade, sonst ungerade. Die volle Halbierungskette durchläuft 4N und 2N auch bei a>2. Nur bei a=2 erzeugt y unmittelbar 4N. Keine dieser Aussagen verlangt 3N+1=4N.
3. **Wort und Realisierung.** Schreibe D=2^A−3^k und B für den positiven Offset. Bei positiven Tiefen und D>0 erzeugt D∣B einen positiven ganzzahligen Start. Für die nächste Rotation gilt 2^a B′=3B+D. Da D ungerade ist, teilt D auch B′. Jede rotierte Offsetsumme ist ungerade, also auch jeder Quotient. Die Bewertungen stimmen exakt. Bei einem primitiven Wort ist eine kürzere Zustandsperiode unmöglich, weil sie das Tiefenwort wiederholen würde. Erst die Wahl einer Rotation markiert N. Ohne Primitivität liefert (2,2) nur zweimal die Eins.

## Zusätzliche formale Prüfung

T0001–T0006 vergleichen Adaptive45 mit RUNDE45_HAUPTTHEOREM und ABSCHLUSS Nr. 1–3. Im Rückzug darf b kleiner als i sein. Bei b=0 und positivem i erzwingt die Hülle bereits n≤z. Beim Schritt verhindert der Ausnahmetyp Tiefe zwei mit Spielraum eins einen negativen Zweierexponenten. Teilbarkeit von n−1 wird erst im zweiten Satz gebraucht. Die Varianten mit Funktionen setzen bei (2,0) an. Eine stärkere Aussage über jede einzelne Progression folgt aus dem Existenztyp allein nicht.

T0007–T0008 prüfen Anchor49 gegen die Tabelle zur formalen Reichweite. T0009–T0022 prüfen Balance51 gegen RUNDE51_LEAN_PRUEFUNG. Die [Kurzurteile](v01b/nachtrag.json) nennen unter anderem die Fortsetzung endlicher Listen und die fehlende Umkehr der Hall-Schranke. Die 322 älteren Links bleiben als eigene Grundgesamtheit erhalten.
