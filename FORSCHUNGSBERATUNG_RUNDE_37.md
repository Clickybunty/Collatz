# Forschungsberatung vor Runde 37

Stevan Menicanin · ChatGPT · Codex | Entscheidungsgrundlage, keine Durchführung der Runde

**Empfehlung.** Die Zusammenfassung am Wortende muss geändert werden. Zwei Wörter des bereits bekannten Falls 29 widerlegen M bei wortweise gebildeten V2-Listen. Das Problem entsteht beim Auffüllen einer Lücke zwischen Produktintervallen. Schon die Kompatibilität zweier Kanten beseitigt beide Wörter. Die nächste Frage ist daher, wie viel Information eine Verzweigung **vor** dem Wortende braucht. [Gegenbeleg mit ausführbarer Nachrechnung, Lemmas und Versuchsplan](COLLATZ_RUNDE37_STRATEGIEVORSCHLAG.md).

## P1 · Welche Muster sind neu?

T halbiert gerade n und bildet ungerade n auf (3n+1)/2 ab. Wir lesen die Parität **vor** jedem Schritt. Für t Schritte, a Einsen an Stellen $0\le d_0<\dots<d_{a-1}<t$ und leere Summe null gilt
$$B_t=\sum_{i<a}3^{a-1-i}2^{d_i},\qquad 2^t T^t(n)=3^a n+B_t.$$
Beim Anhängen einer Null bleibt B, bei einer Eins wird daraus $3B+2^t$. Das Wort gilt genau für
$$n\equiv-3^{-a}B_t\pmod {2^t}.$$
Induktiv realisieren beide Hebungen einer Klasse dasselbe Präfix. Ihre Bilder unterscheiden sich um das ungerade $3^a$, genau eine Hebung liefert das verlangte nächste Bit. Die Gleichung folgt durch Einsetzen und bezeichnet genau diese eine Klasse. Für jedes ganze m mit positivem neuem Start verschiebt $2^t m$ am Eingang das Bild um $3^a m$.

Diese Paritätskodierung ist klassisch. Siehe [Lagarias, The 3x+1 Problem and Its Generalizations, §2, Terras und Everett](https://web.williams.edu/Mathematics/sjmiller/public_html/1/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf) und für die unendliche Kodierung [Bernstein und Lagarias](https://websites.umich.edu/~lagarias/doc/bernstein.pdf). Es gibt beliebig lange neue Wörter über denselben zwei Zeichen. Jede endliche Bitfolge kommt vor. Eine feste endliche Liste verbotener Rohmuster kann deshalb aus Determinismus allein keinen Ausschluss ergeben.

**Kleine Kontrolle.** Bei t=10 bleiben für ungerade Starts neun freie Bits. Über die 512 Klassen ist das Maximum des jeweils ersten Primvertreters 20921 (Rest 441), das der jeweils ersten ungeraden zusammengesetzten Vertreter 2955 (Rest 907). 1 zählt zu keiner Gruppe. Damit gilt die gemeldete Vollständigkeit bei 100000 und 1000000. Schon 20921 ist die kleinste gemeinsame inklusive Schranke. Reproduktion ohne Durchlauf bis zur Million:

~~~python
from math import isqrt
def prime(n):
    return n > 1 and all(n%d for d in range(2,isqrt(n)+1))
def first(r,p):
    while r == 1 or prime(r) != p:
        r += 1024
    return r
def bits(n):
    b = 0
    for i in range(10):
        b += (n%2)<<i
        n = (3*n+1)//2 if n%2 else n//2
    return b
R = range(1,1024,2)
assert len({bits(r) for r in R}) == 512
for p in (True,False):
    print(max((first(r,p),r) for r in R))
~~~

**Wechsel zur Projektkonvention.** Ein U-Schritt zwischen ungeraden Zuständen mit Tiefe $a_i=v_2(3x_i+1)$ schreibt in T eine Eins und $a_i-1$ Nullen. Bei k Tiefen sind $S_j=\sum_{i<j}a_i$, $t=A=S_k$, $a=k$, $d_i=S_i$. Damit auch der letzte Quotient ungerade ist, muss man das Bit an Stelle A mitlesen. Das ergibt modulo $2^{A+1}$ eine Klasse und am Ausgang die Verschiebung $2\cdot3^k m$. Diese Rechnung steht für beschleunigte Wörter schon in [Runde 24](COLLATZ_BLOCKVERKETTUNG_RUNDE_24.md). Neu nutzbar ist vor allem das Verzweigen mitten in einem Tiefenschritt.

## P2 · Blöcke und Minimum

Für positives ungerades $N=2^r u-1$ mit u ungerade gilt bis einschließlich r nach Induktion $T^i(N)=3^i2^{r-i}u-1$. Genau die ersten r Eingaben sind ungerade. Danach kommt der positive gerade Wert $3^r u-1$. Für ganze $r,s\ge1$ ist der vollständige Block genau dann gegeben, wenn
$$u\equiv3^{-r}(1+2^s)\pmod {2^{s+1}}.$$
Dann ist der nächste ungerade Wert $(3^r u-1)/2^s$. Das fixiert N modulo $2^{r+s+1}$. Die U-Tiefen sind $1^{r-1},s+1$ in Laufschreibweise. Kontrollwerte sind 7 mit (3,1) über 26 nach 13, 5 mit (1,3) über 8 nach 1 und 1 mit (1,1) über 2 zurück zu 1.

Die Grammatik besteht aus beliebig vielen Paaren positiver Lauflängen, also Verkettungen von $1^r0^s$ mit abschließendem Kontrollbit 1. Für jede endliche Folge gibt es genau eine Klasse modulo zwei hoch Gesamtlänge plus einem weiteren Bit. Die gemeinsame Rand-Eins wird nur einmal gelesen. Ohne Höhen- oder Randauflagen sind alle Kombinationen möglich. In einem Zusatzzyklus beginnt der kleinste ungerade Wert nach einem Abstieg und steigt zunächst an. Blockenden genügen zur Minimumsprüfung, da die beiden Läufe monoton sind. Bereits am ersten Ende verlangt man
$$(2^{r+s}-3^r)N\le 3^r-2^r,$$
strikt an echten inneren Enden. Spätere Enden prüft man mit dem kumulierten B gegen das ursprüngliche N. Das spart Vergleiche. Eine eigene zusätzliche Gleichung entsteht nicht. Die Anzahl der lokalen Minima ist ein sinnvoller externer Parameter, siehe [Herchers Ausschluss von m-Zyklen bis 91 lokalen Minima](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html). Die kleinen Projektfälle prüfen Methoden. Sie begründen keinen neuen Längenrekord.

## P3 und P4 · Informationsverlust und binäre Phasen

Die [Definition von M](COLLATZ_RUNDE36_FEHLENDES_LEMMA.md) wird im Strategiedokument präzisiert. Der alte Befund bei 29 war eine zu breite dynamische Hülle, die sich mit vier weiteren Teilzuständen auflösen ließ. Vier Teilzustände messen keine Gedächtnislänge. Jetzt liegen zwei konkrete unterstützte Wörter mit identischer Endsignatur und entgegengesetztem Produkturteil vor. Der gemeinsame Schluss hat acht Tiefen. Bei festen letzten $h=\lfloor k/8\rfloor$ Tiefen liefert $L=\lceil\sqrt k\rceil$ am Ende spätestens für $k\ge81$ gar kein zusätzliches Feld mehr, denn $k/8-\sqrt k$ ist dort wachsend und größer eins. An inneren Schnitten kann L durchaus unterscheiden. Die Wurzel ist eine Versuchsschwelle.

**Automatische Kompatibilität.** Sobald $(2^t-3^a)N=B_t$ ganzzahlig erfüllt ist, folgt durch Reduktion genau die Startklasse. Bei ungeradem N liefert die Rückkehr selbst das zusätzliche Endbit. Für t positiv und mindestens eine Eins ist B positiv, ein positiver Kandidat verlangt positiven Nenner. Das reine Nullwort hat nur den Fixpunkt null. Pro Wort bleibt höchstens ein Start, dessen Klasse keinen zweiten unabhängigen Test liefert. Minimumsrotation und erste Rückkehr sind gesonderte Anforderungen. Bei variabler Rückkehrzeit darf man aus dem Scheitern eines einzelnen Horizonts nichts über spätere Zeiten folgern.

**Wo die Verknüpfung trägt.** Bei festem U-Wort verschiebt eine Änderung um $2^{A+1}m$ den j-ten Zustand um $c_jm$ mit $c_j=2^{A+1-S_j}3^j$. Wegen $2^{a_j}c_{j+1}=3c_j$ bleiben die affinen Fehler unverändert. Eine [K2-Phase](COLLATZ_RUNDE36_K2_ELIMINATION.md) verschwindet durch bloße gemeinsame Translation also nicht. Bei einer Projektion auf einige Zustände lassen sich externe Gitter $x_j+c_jm\equiv b_j\bmod d_j$ mittels ggT und CRT auf **denselben** Parameter m ziehen. Einzeln lösbare Kongruenzen können verschiedene Paritäten für m fordern. Zusätzlich schneiden Höhen die zulässigen m ein und Kollisionen entfernen einzelne Werte oder ganze Klassen. Nur unabhängig begründete Grenzen dürfen dabei festgehalten werden.

Auf positiven verschobenen Zuständen fällt jedes $3+1/(x_j+c_jm)$ strikt mit m. Bei einem vollständig exakten Wort teleskopiert das Gesamtprodukt zu $2^A x_k/x_0$. Sein Ziel ist dann wieder die Schließung. Echte Einsparung versprechen gemeinsame Parameter für Teilstrecken und äußere Produktgrenzen für den Rest, bevor das volle Wort bekannt ist. Für wechselnde Listen braucht man einen eigenen Monotoniebeweis.

Die Summe S allein verliert Reihenfolge. Die U-Paare 12 und 21 haben beide Summe 3, aber B gleich 5 bzw. 7. Beim belegten Tausch nach 19 Tiefen ändert sich B insgesamt um $3^8 2^{26}$. Die T-Klassen stimmen modulo $2^{26}$ überein und trennen sich modulo $2^{27}$. Ein festes N folgt höchstens einer davon. M erlaubt wechselnde Kantenzeugen. Darum ist dieser Informationsverlust dort möglich.

## P5 · Welche Schnitte bleiben gültig?

|Klasse|Dauerhaft für alle Fortsetzungen|Erst bei festem Ziel oder vollständigem Wort|
|---|---|---|
|A Minimum|Bereits erzwungene Unterschreitung, innere Wiederholung bei geforderter längerer primitiver Bahn|Ein Gleichstand kann selbst der gesuchte Schluss sein|
|B Reste|Unvereinbare notwendige Klassen auf demselben Präfix|Eine nur für eine bestimmte Endtiefe verlangte Phase|
|C Logarithmus|Alle zulässigen Restbudgets verfehlen die nötige Bilanz|Aktueller Quotient allein kann später die Seite wechseln|
|D Kapazität|Gesicherte Schranken für jede mögliche Ergänzung reichen nicht|Eine Rechnung mit nur einer angenommenen Ergänzung|
|E Produkt|Sämtliche möglichen Restprodukte liegen außerhalb des Zielbereichs|Ein bestimmtes Ziel $2^A$ bei noch variablem A|
|F Fenster|Leere Relation selbst in einer Obermenge sämtlicher späterer Belegungen|Verankerung durch einen austauschbaren Suffix|
|G Rest|Weiter verzweigen und die Gründe aller Schnitte speichern|Überleben ist kein Existenzbeweis|

Die Gründe dürfen überlappen. Für ein Präfix der Länge j mit b Einsen gilt $2^j(T^j(n)-n)=(3^b-2^j)n+B_j$. Bei negativem Steigungsanteil scheiden alle Klassenvertreter oberhalb $\lfloor B_j/(2^j-3^b)\rfloor$ aus. Liegt schon der kleinste erlaubte Vertreter darüber, entfällt der gesamte Ast. Eine Unterschreitung an einem geraden Wert setzt sich bis zum nächsten ungeraden Wert fort.

Bei festem Horizont sinkt die Restlänge. Für unbeschränkte Horizonte fehlt eine solche Rangfunktion. Ein endlicher Quotient braucht eine bewiesene Simulation aller echten Wege, für verlustfreie Zusammenfassung gleiche zulässige Fortsetzungen samt Budgetwirkung. Jede geschlossene Bahn liegt in einer stark zusammenhängenden Komponente. Dort könnten strikte Abnahmen auf mindestens einer Kante jedes Umlaufs bei sonst schwacher Abnahme Zyklen verbieten. Ein abstrakter Kreis allein belegt keine Realisierung. Für Wachstum müsste auch unbegrenztes Verweilen ohne Rückkehr behandelt werden. Beliebig lange Einsläufe verhindern einen einheitlich begrenzten Abstiegstest auf Präfixen. Wer als Zustand die gesamte Restklasse samt Wort behält, hat die ursprüngliche Suche umkodiert.

## P6 · Positive natürliche Starts im unendlichen Baum

Zu jeder unendlichen T-Bitfolge gehört genau eine 2-adische Zahl $\alpha=-\sum_i2^{d_i}/3^{i+1}$, summiert über alle Einsen. Das folgt durch Reduktion der endlichen Formel auf jede Zweierpotenz. Für die kleinsten nichtnegativen Vertreter $m_t$ gilt $m_{t+1}\in\{m_t,m_t+2^t\}$. Ein positiver natürlicher Start existiert genau bei schließlich konstantem positivem Vertreter, äquivalent zu beschränkter Folge mit mindestens einem positiven Glied. Äquivalent ist auch $m_t/2^t\to0$ bei derselben Positivität, da jeder Sprung den Quotienten am Folgeschritt auf mindestens 1/2 hebt. Maßgeblich sind die **dekodierten Startbits**.

Unendlich viele erzwungene Sprünge schließen einen Zweig aus. Für nur Einsen ist $m_t=2^t-1$, also $\alpha=-1$. Schließlich nur Nullen verlangen einen späteren Zustand null und sind für positive Starts unmöglich. Rein periodische Parität impliziert durch Eindeutigkeit einen 2-adischen Fixpunkt der Periodeniteration. Das Wort 10 gibt 1, 01 gibt 2, 11100 gibt $19/5$ mit ungeraden Zuständen $19/5,31/5,49/5$. Positivität und Ganzzahligkeit bleiben entscheidend. Schließlich periodische Parität eines natürlichen Starts führt in eine periodische Bahn. Eine unbeschränkte natürliche Bahn müsste aperiodisch bleiben.

Die frühere Linie der Runden 21–25 verbindet Realisierbarkeit, Höhe, Blockverkettung und [Flucht](COLLATZ_FLUCHT_100_PROZENT_RUNDE_25.md). Für unendliche U-Folgen verlangt die natürliche Realisierung Stabilisierung der Startvertreter. Eine divergierende Bahn hat strikte zukünftige Minima. Bei summierbaren Kehrwerten bleibt die logarithmische additive Korrektur wegen $\log(1+1/(3x))\le1/(3x)$ beschränkt, der multiplikative Gewinn muss dann gegen unendlich gehen. Die Summierbarkeit darf nicht vorausgesetzt werden. Gerade für die verbleibenden kritischen Masken fehlt der Nachweis unendlich vieler Sprünge. Ein Zyklusausschluss löst diese Aufgabe nicht.

## P7 · Primzahlen

Jede ungerade Startklasse ist teilerfremd zu ihrem Zweiermodul. [Dirichlets Satz über Primzahlen in Progressionen](https://ocw.mit.edu/courses/18-785-number-theory-i-fall-2021/mit18_785f21_lec18.pdf) liefert unendlich viele Primstarts. Durch CRT mit einem ungeraden Primteiler und Wahl größerer Vertreter gibt es ebenso unendlich viele zusammengesetzte Starts. Bei festem Muster kann man für eine vorgegebene Zwischenstelle einen Faktor $p\ge5$ erzwingen, da ihre Verschiebungssteigung aus Zweier- und Dreierpotenzen besteht. Verschiedene solche Primzahlen lassen sich gleichzeitig vorschreiben. Gemeinsame Primzahligkeit mehrerer Werte folgt daraus nicht. Dreierfreiheit auf Zyklusstellen, feste Faktoren in einer Progression und gekoppelte Primzahlpotenzreste sind direkt prüfbar. Relative Höhe und erste Unterschreitung folgen für das Präfix aus den affinen Ungleichungen. Die bloße Primkennzeichnung des Starts trennt keine endlichen ungeraden Rohmuster.

## P8 · Formaler Bestand und Priorität

Die 535 Sätze sind die Inventarangabe aus Runde 36. Hier wurden die einschlägigen Schnittstellen gelesen, kein neuer Build oder Axiomenscan durchgeführt.

* [Distribution](formal/lean/CollatzFormal/Distribution.lean) mit patternClass, classDensity, patternDensity sowie [Words](formal/lean/CollatzFormal/Words.lean) mit openPath tragen Klassen und affine Pfade der U-Darstellung. Eine eigenständige T-Bit-Bijektion mit frei endendem geradem Wert sollte explizit ergänzt werden.
* [ModelCheck](formal/lean/CollatzFormal/ModelCheck.lean) mit wordRealization behandelt primitive nichttriviale Wörter und die ganzzahlige Schließbarkeit. [Lifts](formal/lean/CollatzFormal/Lifts.lean) mit repSpec, classIff, nested, increasing, digit, stableIff, jumpsIff und lowJumps ist der direkte Anschluss für Realisierung und Sprünge. Bei T muss der Vertreter null gesondert behandelt werden.
* [GrowthMasks](formal/lean/CollatzFormal/GrowthMasks.lean) liefert longRise, riseClass, heightWindow und growthJumps unter den jeweiligen Hypothesen. Die offene globale Wachstumsschranke bleibt als Voraussetzung sichtbar.
* [Phase](formal/lean/CollatzFormal/Phase.lean) liefert modularCut, productDual, readBlock und cycle66943. [Cover36](formal/lean/CollatzFormal/Cover36.lean) liefert cycleBudget, coverExcludes, chainCut und wideGap. Zuerst die beiden konkreten M-Wörter mit Listenrundung und Produktvergleich prüfen, dann die vollständige Tabellenabdeckung bei 29 einschließlich Preisbrücke zu Cover. Parallel fachlich getrennt die Naht 25727 mit tatsächlichen Tiefen, Hüllen und Schnitt bis Cycle schließen. Danach erst weitere Tabellen. Ein gelesener Python-Datensatz allein belegt weder Vollständigkeit noch korrekte Rundung.
