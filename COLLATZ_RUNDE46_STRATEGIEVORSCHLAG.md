# Vorschlag für Forschungsrunde 46 · Gleichzeitige Ausweichbedingungen

**Projektleitung Stevan Menicanin · Status zur Diskussion, keine Durchführungsfreigabe**

Ausgangsstand 3678e475aea28e2953b8a9c18b2562222ca19096 plus die drei Beratungsdokumente. Einstiege sind die [Beratung](FORSCHUNGSBERATUNG_RUNDE_46.md) und die [mathematische Anlage](COLLATZ_RUNDE46_MATHEMATISCHE_ANLAGE.md). Das Veröffentlichungspaket der Runde 45 bleibt unverändert. Die folgenden Aufgaben gelten erst nach Entscheidung der Projektleitung.

## Forschungsziel

Prüfe, ob die gemeinsame Vermeidung von Abstieg, unzulässigen Rückkehrmarken, lokalen Belegungskonflikten und unzureichender Kompensation zusätzliche **ganze Familien** möglicher primitiver Zusatzzyklen ausschließt. Verfolge daneben die methodisch getrennte Frage nach der Struktur der kleinen Einmündungszeugen für Komponentenminima.

**Primäres Erfolgskriterium.** Eine strikte neue notwendige Bedingung im explizit definierten Vergleichsmodell mit beweisbarem Zusatzgewinn, oder ein überprüfbares Gegenmodell zur behaupteten Verstärkung. Der Nachweis einer Redundanz ist ein gültiges Ergebnis. Ein kleinerer Tabellenanteil genügt allein nicht.

### P0 · Referenz und Geltungsbereich

1. Auftrag und Arbeitsstatus sichern. Git-Stand, bereits fehlende und freie Dateien festhalten. Quellen aus den Runden 1–45 über Auditkatalog, Gegenmodelle, Zusatzmodule und einschlägige Originalbeweise zuordnen. Bezeichner C, S und U durchgehend unterscheiden.
2. Für jede verwendete Regel eine Zeile mit Quellen-ID, K1–K6, Quantoren, Höhe, Uhr, Injektivität, Anfang und Ende, logischer Richtung, formaler Deckung und bekanntem Gegenmodell anlegen. Bei unklarer Übertragung die Regel im jeweiligen Zweig sperren, bis die Implikation bewiesen ist.
3. Das Ziel K3 vom vollen Rückkehrziel trennen. K3 verlangt eine primitive geschlossene Folge verschiedener ungerader Quellen mit ausgezeichnetem Minimum. K2 verlangt das Fehlen eines beliebig langen kleineren Partners. Übertrage einen K2-Test auf K3 ausschließlich mit eigenem Brückenbeweis.

### P1 · Siebenerbasis und strukturelle Kontrolle

Reproduziere die beiden Zählungen der Anlage getrennt. Exportiere kompakte, maschinenlesbare Familien mit Prüfzeugen für jede ausgeschlossene Region und expliziter Vertreterschwelle. Verwende eine affine Enumeration und eine davon unabhängige Prüfung echter Bahnen. Vergleiche auf Zellebene, weil gleiche Zähler vertauschte Reste nicht erkennen.

Prüfe die Vermutung, dass wenige **minimale konkurrierende Wortpaare** die Abhängigkeit zwischen Binär- und Dreierdaten erklären. Ordne Paare nach Inklusion der zertifizierten Klassen. Weise die Dominanz eines Paares über ein anderes durch Restverfeinerung, Ganzzahligkeit und exakten Größenvergleich nach. Vergleiche mit dem bereits im Siebenerfenster identifizierten Zeugen 81z=64n−33. Suche gezielt ein Gegenbeispiel zur Fortsetzung der Zweiprofilstruktur. Ohne Beweis keine Extrapolation.

**Nachkommen.** Für jedes F₇-Elternpaar (x,t) die sechs Hebungen nach F₈ mit ihren binären und ternären Ziffern ausweisen. Vorher neue Schwelle durch die beiden Potenztests und sämtliche affinen Randvergleiche sichern. Je Elternklasse Kinderzahl, Grund des ersten Ausschlusses, alle überlappenden Gründe, kleinsten positiven Rest, kleinsten gültigen Vertreter über der Schwelle, neues Wort und gemeinsame Zwangsstellen protokollieren. Kleine Werte exakt separat behandeln. Niemals einen durch Schwellenwechsel ausgelösten Anstieg als echte Verdrängung zählen. Nach der ersten Vergleichsstufe nur bei erkennbarer Struktur weiterrechnen.

### P2 · Hauptpriorität, Besuche nahe dem Zyklusminimum

Widerlege oder bestätige zunächst die drei Herleitungen B1–B3 aus der Anlage. Arbeite anfangs mit N≥7000, unterem Band [N,21N/20], k ungeraden Schritten und Gesamttiefe A. Behandle auch eine einzige Besuchsstelle, die Naht der Periode und das Ende auf der Bandgrenze.

1. Ordne jedem niedrigen Punkt die erlaubten Restklassen der nächsten sieben Schritte zu. Ein lokal kleinerer Außenpartner ist kein Verwerfungsgrund. Bestimme das nach rechts verschobene Gitter abhängig von N mod 12288 und seine Rangfolge.
2. Belege die Abstände aufeinanderfolgender Besuche durch (p,q)=(27d−17S,12S−19d). Prüfe die Fälle p=0, q=0, p+q=1 und p+q≥2. Die Summen sind auf dem **selben** Umlauf zu verbuchen. Keine Zerlegung eines tatsächlichen längeren Wortes aus den Summen allein ableiten.
3. Verwerfe Folgen, die bei gegebenem Anfangsrest außerhalb des Bandes enden oder deren Zwischenpunkte fälschlich als Nichtbesuche gelten. Insbesondere verbieten die Produkttests vier aufeinanderfolgende Schritte vom Typ (d,S)=(12,19) und zwei vom Typ (17,27) auf der Besuchsebene.
4. Untersuche das Restbudget
   \[
   E=8k-5A-m=\sum_{j=1}^m(p_j+q_j-1).
   \]
   Bei E=0 besteht jeder Übergang aus einem der beiden kurzen Typen. Bei E>0 gibt es höchstens E andere Übergänge. Dies erlaubt eine überprüfbare Trennung nach der Zahl langer Unterbrechungen. Suche nach einer erzwungenen positiven Untergrenze für E unter zusätzlichen, unabhängig bewiesenen Belegungsbedingungen. Kein positives Ergebnis vorwegnehmen.
5. Als Verallgemeinerung wähle ein Band [N,λN] mit rationalem λ>1 und benachbarte Brüche a/b<c/d mit bc−ad=1. Prüfe für jeden zulässigen Übergang (t,S) die Nichtnegativität von ct−dS und bS−at. Wenn beide nichtnegativ sind, ist die Zahl der Besuche höchstens (c−a)k+(b−d)A. Die beiden Randfehler aus Bandbreite und +1-Term müssen explizit kleiner als die jeweilige Ganzzahlschwelle sein. Kleine t gesondert behandeln. Ein Beispiel mit negativem Koeffizienten widerlegt die jeweilige Parameterwahl.

**Erste gekoppelte Probe.** Prüfe B2 für E=0 gegen a≥12 an der letzten Marke. Hier erzwingt die obere Höhe aus kurzen Besuchslücken einen Widerspruch. Ersetze anschließend die freie Wachstumshülle durch die stärkste für den jeweiligen Anfangsrest zulässige Folge. Vergleiche mit der bisherigen absoluten Höhenrechnung. Formalisiere zuerst die Summe der nichtnegativen Überschüsse, dann den größten zeitlichen Abstand und schließlich die iterierte Abschätzung für U(x)+1.

**Entscheidungspunkt.** Ist die neue Grenze durch bestehende Fensterhöhen oder die bereits bekannte Gitterverteilung impliziert, dokumentiere den Implikationsbeweis. Suche dann nur noch nach einem Gewinn durch Kopplung an einen festen Randrest oder eine bestimmte Schnittzeit.

### P3 · Gemeinsame Schnittstelle und letzte Rückkehr

Für ein Vorwort u der Länge p, ein Nachwort v der Länge f und gemeinsamen ungeraden Schnittwert y verwende

    2^A(u) y ≡ B(u) mod 3^p
    3^f y+B(v) ≡ 2^A(v) mod 2^(A(v)+1).

Berechne aus **unabhängigen** Höhenschranken das gemeinsame Intervall [L,H]. Für die gemeinsame Klasse r mod M mit M=3^p·2^(A(v)+1) ist y₀=L+((r−L) mod M) der erste mögliche Wert. Ist y₀>H, entfällt die gesamte Familie. Ist H−L<M, gibt es höchstens einen Kandidaten. Sonst alle Kandidaten oder symbolische Familien behalten. Überlappende Vor- und Nachwörter müssen auf gemeinsamen Positionen exakt übereinstimmen.

Ergänze die beiden affinen Gleichungen für eine Schließung ab N,

    2^A(u) y = 3^p N+B(u)
    2^A(v) N = 3^f y+B(v).

Die zweite Zeile verwendet v in Vorwärtsordnung ab y. Setze den gleichen N und den gleichen y in beide Defekte ein. Werden die Höhen bloß aus einer Gleichung umgerechnet, gilt der Redundanztest aus Runde 42. Eine erneute CRT-Rechnung ohne zusätzliche unabhängige Beschränkung liefert dann keine neue Auflösung.

Teste die Endmarke 2^aN mit P=(2^aN−1)/3, a≥2, 2^aN mod 9 in {4,7} und N<P≤M_odd. Prüfe für die davorliegenden Vorgänger jeweils Mindesthöhe, Maximalhöhe, exakte Zweierbewertung und Dreierfreiheit. Prüfe N, M_odd, den klassischen Höchstwert 3M_odd+1, 2N, 4N und die tatsächlichen höheren Marken. Nur die letzte Rohmarke verlangt einen ungeraden unmittelbaren Vorgänger. Bei enger Höhe frühere Resultate aus Runde 18 und 26 mit allen Zusatzannahmen einsetzen.

Für ein vollständiges Kandidatenwort mit A, k, B prüfe D=2^A−3^k>0 und den gekürzten Nenner D/ggT(D,B). Ist er größer als eins, entfällt die Familie. Ist er eins, kontrolliere N=B/D, alle Masken, Zwischenhöhen, frühere Wiederholungen und die Rotation zum Minimum. Die positive Abweichung DN−B>0 ist ein Abstieg beim tatsächlichen Wort. Bei DN−B<0 bleibt ein positiver Überschuss des Endwerts, damit keine Rückkehr an dieser Stelle. Bei Gleichheit ist jede Verwerfung ohne weiteren Grund unzulässig.

### P4 · Globales Budget und diskrete Belegung

* **Erster Schnitt.** Wende R41.scaled und R41.dichotomy an. Trenne ℓ<k mit positiver Lücke von ℓ=k mit Nullrest. Bei positivem Rest teste nicht nur die Mindestgröße, sondern sämtliche erlaubten Differenzen y−N im Niedrigband. Die letzte Tiefe des Präfixes und der erste Folgeschritt am Schnitt müssen dieselbe Höhe erlauben.
* **Drittelbilanz.** Mit S_i als Präfixsumme gilt cℓ=Bℓ/3^ℓ=(1/3)Σ_{i<ℓ}2^S_i/3^i. Verwende die freie Hülle, die Kosten fehlender Maximalstellen und R42.windows unter ihren Höhen- und Injektivitätsannahmen. Ein Defekt ist kein unabhängig addierbarer Preis, wenn er schon in derselben Hülle abgezogen wurde.
* **Vollumlauf.** Vergleiche die erforderliche Größe A log 2−k log 3 mit Σ log(1+1/(3x_i)). Nutze gleichzeitig die Ränge aus B3, die Werte aus lowRank und gridHeight sowie die tatsächliche Zahl der Bandbesuche. Vergleiche mit der Potenzschranke 1/9, der asymptotischen 3/32-Fasergrenze mit explizitem endlichem Rest und den geometrischen Schalen aus 42 und 44. Den Koeffizienten 3/32 niemals ohne Rest als endliche Schranke verwenden.
* **Reservierung.** Reserviere den niedrigen Punkt, seine erzwungenen Zwischenbilder und seinen Vorgänger gemeinsam. Entferne belegte Positionen aus den freien Kapazitäten. Identische Zeitpositionen zusammenführen, verschiedene Zeitpositionen innerhalb der primitiven Periode dürfen keinen Wert teilen. Bei gleichem ungeradem Schrittzähler s müssen die Kurzschrittbilder über Schalen hinweg die gemeinsame Injektivität einhalten. Fixiere dieselben Zustände für Vorzeichentest, Fehlergitter und den Transport gewichteter Teilsummen. Das Gegenbeispiel aus Signs verlangt eine diskrete Prüfung auch bei zulässigem konvexem Mittel.
* **Strenge Auswertung.** Vergleiche zunächst denselben Parametersatz (N,k,A,Anfangs- und Endklasse) unter Weglassen jeweils genau einer Bedingung. Die kleinste gültige Obergrenze ist zulässig. Eine schärfere gemeinsame Optimierung muss die simultane Belegung explizit beweisen. Rational abschätzen oder gerichtete Fehlerintervalle dokumentieren. Eine zu kleine Potenzlücke 2^A−3^k lässt sich durch Beschränkung der Pfade bei festem (k,A) nicht verändern. Nur die Menge der realisierbaren Paare und die obere Kompensation können sich ändern.

### P5 · Ausweichbedingungen und kleinste Konflikte

Jede Verbotsregel als Implikation mit vollständigem Geltungsbereich notieren. Die Negation eines Ausschlusses mit mehreren Voraussetzungen ist eine Disjunktion. Fehlende Information ist kein erfüllter Ausweichnachweis. Aus „kein Zeuge existiert“ entsteht ein Allquantor über sämtliche zulässigen Wortpaare.

Für jeden gefundenen Konflikt einen prüfbaren Widerspruch und für jede weggelassene Bedingung einen Modellzeugen der verbleibenden Bedingungen verlangen. Das zeigt Inklusionsminimalität, keine kleinste Kardinalität. Das reduzierte Modell muss ohne die betreffende Bedingung sinnvoll bleiben. Ein erfüllender Zeuge darf eine offene Teilbahn sein. Fordert man bereits vollständige nichttriviale Zyklen als Minimalitätszeugen, ist der Test zirkulär. Nutze das Beispiel N≡7 mod 9, a=2, dreierfreies P aus der Beratung als Positivkontrolle.

### P6 · Natürliche Zweige und Ausschlussgrenzen

Trenne das Verfeinern einer Progression vom Fortsetzen einer Bahn. Für jeden festen positiven Vertreter vermerke zusätzlich, ob die echte Suche unter der aktuellen Schwelle bestanden ist. Prüfe vorgeschlagene Rangfunktionen zuerst gegen R42.unbounded, R45.fixedPair, noFunctions, die Mehrstellenfamilie und die beiden Verzweigungsgegenmodelle aus Runde 43. Eine fallende Funktion aller offenen Restknoten ist unvereinbar mit den unendlichen formalen Zweigen. Für feste natürliche n ist eine Funktion „verbleibende Zeit bis zum ersten Treffer“ ohne unabhängigen Endlichkeitsbeweis unzulässig.

Als positive Teilfrage untersuche, ob eine bestimmte unendlich wiederholte Teilstruktur zu einem rationalen, aber nicht positiven ganzzahligen Grenzstart zwingt. Prüfe anschließend, ob die Restbedingungen diese Struktur tatsächlich erzwingen. Beliebig lange Vorkommen allein sind keine Periodizität. Bei K6 die abweichenden Voraussetzungen der unendlich injektiven Bahn verwenden. Behandle das Entweichen der Stufenminima ausdrücklich als globales Ziel gemäß R44.escapeIff.

## Lemmaplan mit Gegenprüfung

|Ziel und Status|Voraussetzung und Beweisidee|Widerlegungstest und Zirkularitätsgefahr|Gewinn und Lean-Anschluss|
|---|---|---|---|
|L1 Zwei Profile, endlich nachgerechnet|H≥7000, sieben Schritte. Wortmaske und affine Klassen vollständig auflisten.|Eine abweichende Zelle genügt. Die beobachtete Profilzahl nicht als Eingabe benutzen.|Reduktion auf ein fehlendes Rechteck. maskIff und certificate, neue endliche Listen mit Vollständigkeitssatz.|
|L2 Niedrigband, Papierbeweis B1|Zyklusminimum N≥7000, y≤21N/20. Präfixprodukt und sieben exakte Potenztests.|Bei größerem Band kann der fünfte Test kippen. Nie y als Komponentenminimum voraussetzen.|Restabhängige Ränge. OffsetMass.lowClass, lowRank, R43.cycleFree, neues Finset der 452 Reste.|
|L3 Besuchsbudget, Papierbeweis B2|Zwei Bandendpunkte, alle Zwischenwerte ≥N. Potenzvergleich, ganzzahlige Inversion, zyklische Summe.|Bei zu breitem Band p oder q negativ. Die formale Zerlegung ist kein Wortzerlegungssatz.|m≤8k−5A. Exponenten mit Nat-Potenzen vergleichen, lineare Schlüsse mit omega, zyklische Indizes über Fin oder periodische Erweiterung.|
|L4 Innere Lücke, Papierbeweis B3|ℓ<k, primitive Periode. Nächsten Gittervertreter berechnen.|Am Ende ist die Differenz null. Vergleich mit früherer niedriger Ranggrenze zwingend.|Stärkere Mindestkorrektur. R41.scaled, dichotomy und L2, integer rest vor rationaler Division.|
|L5 Unterbrechungskosten, offen|Bei gegebenen Randklassen E=0 oder E klein annehmen, kurze Übergänge durch exakte Schnittwerte koppeln.|Zulässige gemischte 12/17-Folgen gezielt suchen. Den positiven Preis nicht voraussetzen.|Nur bei striktem Gewinn zusätzliche Begrenzung von m. L3 plus Wortmasken, Finset-Summen und zählende Abbildung.|
|L6 Gemeinsame Kapazität, offen|Belegte Höhen und Bilder in einer einzigen endlichen Lockerung reservieren, unabhängigen Schalenrest ergänzen.|Fall ohne doppelte Belegung, Vergleich mit getrennten Maxima. H2 nicht als bewiesen importieren.|Mögliche Senkung des Budgets. R34.noWeightB, Pair38.lower, R42.cycleComp und finiteComp mit jeweiligen Voraussetzungen.|
|L7 Gleichheit, offen|ℓ=k, D teilt B, zulässige Marken und gemeinsame Belegung. Suche nach Familien mit erzwungenem Nenner >1 oder fehlender Rotation.|Trivialzyklus, rationale Schleifen, Wortpotenzen. Vollständige Ganzzahligkeit mit Widerspruch zu fordern wiederholt das Ziel.|Nur explizit getrennte Familien zählen. IntegerClosure, Return und die vorhandenen Cycle-Brücken.|
|L8 Natürlicher Pfad, Zieläquivalenz|Schließlich konstante positive Vertreter und echte Tests an jedem Horizont.|Nichtnatürlicher CRT-Zweig, Schwellenwechsel und spätere Nullziffern getrennt testen.|Keine neue Ausschlusskraft ohne unabhängigen Rang. R43.nested, intersection, R44.escapeIff, R45.refinedStage.|

## Lieferumfang nach Freigabe

1. Getrennte Berichte über K1/K2, K3/K4, K5/K6, Übertragbarkeit und die jeweilige vollständige Fehlerliste.
2. Exakte Profil- und Nachkommenzertifikate, ausgewählte Zeugen mit allen Zwischenschritten, Reproduktionsskripte und ein unabhängiger Prüfweg.
3. Satzbericht mit den drei Ebenen algebraische Notwendigkeit, endliche Modelltrennung und tatsächlicher globaler Schluss. Jeden Gewinn gegen die stärkste bereits gültige Vergleichsgrenze ausweisen.
4. Neue Lean-Module nur für tragfähige Sätze, ohne sorry, admit, eigene Axiome oder ungeprüfte numerische Annahmen. Sauberer Projektbau, transitive Axiomausgaben und nach Möglichkeit erneute unabhängige Exportprüfung. Bei rein endlichen Zertifikaten Berechnung und allgemeinen Korrektheitssatz trennen.
5. Gegenmodelle, offene Fragen, Entscheidung über Publikationswert und Übergabe. Auftrag und Status fortschreiben, Zwischencommits, Abschlussprüfung und verifizierter Git-Stand. Keine Veröffentlichung.

**Prioritäten bei begrenzter Zeit.** P0 und die Basiskontrolle von P1 zuerst. Danach P2, P3 und der Gewinnvergleich aus P4. Die Erweiterung auf weitere Fenster und weitergehende numerische Suchen kommen zuletzt. Wenn der Budgetansatz keine neue Trennung liefert, ist das präzise Gegenmodell das wichtigste Ergebnis. Die Vollständigkeit der Collatz-Vermutung bleibt ein getrenntes Ziel.
