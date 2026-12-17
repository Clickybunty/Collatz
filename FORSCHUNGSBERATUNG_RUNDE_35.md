# Strategische Forschungsberatung vor Runde 35

Für Stevan Menicanin und die Forschungskoordination · Bezugsstand [Abschluss Runde 34](COLLATZ_RUNDE34_ABSCHLUSS.md) · Beratung vor Freigabe

**Mein Votum.** Die wachsende beidseitige Prüfung bleibt erste Priorität. Ich würde dabei zwei Modelle am selben Fenster vergleichen. Das unveränderte Profil B besitzt eine bisher für die Planung unterschätzte Grenze. Je länger der Anfang wird, desto leichter kann ein kurzer innerer Weg in den alten Höhenintervallen Platz finden. Die exakt geprüften Randzustände sollten deshalb zusätzlich als neue Ausgangspunkte der Höhenschätzung dienen.

Die [mathematische Anlage](COLLATZ_RUNDE35_STRATEGIEVORSCHLAG.md) enthält sieben präzise Vorschläge mit Voraussetzungen, Vorrechnungen, Gegenproben, Formalisierungsanschlüssen und offenen Zielen. Die wichtigste neue Vorrechnung ist V1. Das erste offene Existenzziel ist V7.

## A · Zustimmung und Änderung des Versuchsplans

Ich unterstütze h=14, danach h=20 und als Fernziel wachsendes h. Beide alten Beispiele fallen schon bei h=14 weg. Ich unterstütze auch die Prüfung der linearen Asymmetrie, insbesondere in Verbindung mit der **Verteilung der hohen Zustände**. Die reine Summenidentität ist im Projekt schon bekannt.

Für ein Fenster mit r Schritten ab i beweist V1 unter $T_j=3^j/2^{S_j}\ge1$ bis einschließlich der Stelle nach dem Fenster und bei unverändertem Profil B eine hinreichende Bedingung für einen gemeinsamen Nullweg

$$i\ge 6+54\cdot3^r.$$

Bei r=4 sind das 4380. Für r bis zwölf gibt es ebenfalls eine einheitliche endliche Grenze. Ein solcher Nullweg beendet den L4-Versuch, selbst wenn der übrige Umlauf falsch ist. **Damit kann die alte Konstruktion mit durchgehend hoher homogener Lage und beschränkter Fensterlänge das Ziel für beliebig großes h nicht erreichen.** Diese Einschränkung ist bedingt. Die tatsächliche Mindesthöhe erzwingt die homogene Mindestlage nicht. Für h=14 oder 20 verbietet die Schranke die Suche nicht.

### Sechs Antworten zu P1

1. **Hindernisse.** Zuerst wachsen die Moduli der exakten Enden. Danach müssen die lokalen Intervallphasen, die tiefenabhängigen Restklassen und die positionsweisen Anstiegsbedingungen zusammenpassen. Für lange Wörter kann die alte Hülle zu breit werden. Die neue kann schon eine einzelne Hälfte ausschließen. Beides entwertet einen L4-Versuch.
2. **Progressionen.** Das Präfix fixiert eine Klasse modulo $2^{S_h+1}$. Das Suffix fixiert eine Klasse modulo $3^h$ mit zwei zulässigen Hebungen modulo $3^{h+1}$ für den ältesten dreierfreien Vorgänger. Dazu kommen feste Fenster- und Vergleichsmoduli. [V2](COLLATZ_RUNDE35_STRATEGIEVORSCHLAG.md) gibt die gemeinsame Schrittweite und erklärt die verschiedenen Translationsgeschwindigkeiten. Die alte Zweierprogression allein genügt nicht.
3. **Verschobene Frühfehler.** Vor der Auswahl einen getrennten Nachtest mit zusätzlich 1, 2, 4 und 8 Schritten je Seite festlegen. Protokolliere die ersten wirklichen Fehlstellen, auch wenn sie den gewünschten Treffer entwerten. Für eine Folge strebe als stärkere Zielmarke mindestens $h+\lceil\sqrt h\rceil$ bestandene Schritte auf beiden Seiten an. Jeder endliche Grenzwert bleibt ein methodischer Vergleich. Ein späterer Fehler ist damit nie grundsätzlich ausgeschlossen.
4. **Parametrik.** Die beiden Endklassen lassen sich sofort parametrisieren. V2 zeigt dies an einem ansteigenden Wechselmuster und einem rückwärtigen Zweierlauf. Die Fortsetzung aus Runde 34 muss neu bewiesen werden, weil lokale D03-Zeugen, die Suffixlage und beidseitig verankerte Intervalle bei Veränderung der Wortlänge nicht automatisch erhalten bleiben.
5. **Notwendig oder gewählt.** Exakte Übergänge, Dreierfreiheit, Injektivität innerhalb der primitiven Periode, Mindesthöhe, positive Bilanz, alle korrekt abgeleiteten D03-, M02- und Restbedingungen sind notwendig. Die Auswahl der Moduli 5 und 7, die zwölf bzw. h Testschritte, die Fensterlänge, der Kantenabstand drei und das Verlangen nach Zeugen in schwächeren Modellen dienen dem Vergleich. Die Laufgrenze sechs und $N>h+900$ sind Klassenbeschränkungen ohne hier bewiesene allgemeine Notwendigkeit. Für feste kleine h sind ältere Mindestwertresultate getrennt zu berücksichtigen.
6. **Offener Abschnitt.** Markiere alle benutzten exakten Kanten einschließlich Kontexten. Zwischen den Endblöcken und dem Fenster müssen auf jeder Seite ungenutzte Kanten verbleiben. Als stärkere Kontrolle jeweils mindestens zwei reservieren und nach allen verwendeten Projektionen zwei verschiedene lokale Belegungen eines inneren freien Zustands vorlegen. Ein nominell freier Schritt mit zwei schon fixierten Enden bietet keine echte Freiheit. D03-Zeugen bleiben getrennte Existenzprüfungen, keine heimliche Verkettung. Keine vollständige Offsetrechnung über die Lücken. Die Endreste werden nur als separate Filter geführt.

## B · Wo ich widerspreche

* Die Richtung von $x_i-1$ allein begründet weder strikte Monotonie der Bahn noch die Unmöglichkeit der Rückkehr. Die Bezugsgröße $4x_i$ wird an jedem Schritt neu gewählt.
* Die Null bei Tiefe zwei in der Summenbilanz bedeutet keine lokal verlustfreie Operation. Gerade dort gilt für $x>1$ ein strikter Abstieg.
* Eine exakte zyklische Summenbilanz zusammen mit der Nichtnegativität **aller** Modellfehler erzwingt bereits deren vollständige Nullsetzung. Wer diese Kombination als eigenständigen entspannten Test zählt, überschätzt die Synergie.
* Die drei Vermutungen über k würde ich als Konsequenzen der vorgeschlagenen Summenrechnung verwerfen. Ihr logischer Status für hypothetische klassische Zusatzzyklen bleibt getrennt.
* Die Symmetrie bei 7 ist eine gute Rechenkontrolle. Eine eigene umfangreiche Suchlinie würde ich vorerst zurückstellen.

## C · Die gleichgerichtete lineare Asymmetrie

Es sind drei verschiedene Differenzen zu unterscheiden.

| Bezugsgröße | Ausdruck | Vorzeichen |
|---|---|---|
| lokale Vierfachreferenz | $4x_i-(3x_i+1)=x_i-1$ | positiv für $x_i>1$ |
| festes Vierfachziel | $4N-(3x_i+1)=N-1-3(x_i-N)$ | kann wechseln |
| tatsächlicher Rückkehrfehler | $x_k-N$ bzw. nach Skalierung $P_k-(2^A-3^k)N$ | bei Rückkehr genau null |

$F_i=(N-1)+(x_i-N)$ ist richtig. Die Beträge steigen bei Tiefe eins und sinken bei jeder Tiefe ab zwei. Schon $11\to17\to13$ gibt 10,16,12. Bei N=1001 ist 1000 exakt der Abstand zum ersten Vierfachziel. Daraus folgt keine Zahl später nötiger Additionen.

**Die gemeinsame Richtung ist mathematisch verwertbar.** Setze $z_i=2^{S_i}x_i/4^i$. Exakt gilt
$$z_i-z_{i+1}=\frac{2^{S_i}}{4^{i+1}}(x_i-1)>0.$$
Damit sind alle lokalen Beträge in einer gemeinsamen Skala addierbar. Bei Rückkehr ist aber $z_k=2^{A-2k}N$. Die positive Summe verlangt nur die passende Abnahme $N(1-2^{A-2k})$. Sie zeigt insbesondere $A<2k$. Gegenüber der Dreifachreferenz wächst dagegen $s_i=2^{S_i}x_i/3^i$ strikt. Die beiden Größen sind durch $z_i=(3/4)^is_i$ verbunden. Beide können dieselbe geschlossene Bahn beschreiben. Ein strikt monotones Potential, das einen Umlauf ausschließt, müsste am wiederkehrenden Zustand mit identischen Zusatzdaten denselben Wert haben. Weder i noch $S_i$ kehren automatisch zurück.

Die zugrunde liegenden Formeln stehen bereits in [Runde 25](COLLATZ_ASYMMETRIE_N_GROESSER_1_RUNDE_25.md) und [Runde 26](COLLATZ_PLUS_EINS_AKKUMULATION_RUNDE_26.md). Eine von der Endgleichung unabhängige Verschärfung entsteht, wenn ein erforderlicher Wert lokal außerhalb eines erlaubten Gitters liegt. [Runde 34, Fall B](COLLATZ_RUNDE34_L3_GITTERWEITEN.md) liefert genau einen solchen Mechanismus.

## D · Quadratische Mindestgesamtabweichung

Für aufsteigend sortierte Zustände $x_{(j)}$, beginnend bei j=0, gilt $x_{(j)}\ge N+2j$. Also
$$F=\sum(x_i-1)\ge k(N-1)+k(k-1)=k(N+k-2).$$
Die Herleitung ist vollständig korrekt und für die bloße ungerade Packung scharf. Bei k=1 ergibt sich $N-1$. Für Zusatzzyklen lässt sich schon ohne Wortsuche mehr sagen.

* **Dreierfreiheit.** [V3](COLLATZ_RUNDE35_STRATEGIEVORSCHLAG.md) summiert die ersten k Vertreter der Klassen 1,5 modulo 6 ab N. Der führende quadratische Koeffizient wächst von 1 auf 3/2.
* **Hohe Ränge.** Jeder Anstieg erzeugt einen eigenen Nachfolger ab $(3N+1)/2$ mit Rest 5 modulo 6. Mindestens $2k-A$ solcher Ränge sind sicher. Ein Abstieg der Tiefe a erfordert eine Quelle ab $(2^aN-1)/3$. Vollständige Läufe erlauben stärkere Endschwellen über D03 und D04.
* **Restklassen.** Tiefe 1 fixiert die Ausgangsklasse modulo 4, Tiefe 2 modulo 8, Tiefe 3 modulo 16. Bei längeren Zukunftswörtern wächst die Zweierweite. Zwei bzw. drei bekannte Eingänge liefern Klassen modulo 9 bzw. 27. Gerichtete Klassen modulo Primzahlpotenzen eines Ankerteilers können hinzukommen. Ihre Repräsentanten müssen aus einer bekannten Teilstrecke oder einem unabhängigen Resttransport stammen. Ein gemeinsamer Teiler allein bestimmt sie nicht.
* **Abstände und Höhe.** M02 verlangt Platz für wiederholte Kontexte. Für eine Summe darf man die Mindestspannen aller Anfangsteilmengen innerhalb einer sortierten Kontextklasse ab ihrer kleinsten zulässigen Lage verwenden. Überlappende Klassen nicht doppelt zählen. Mindestabstände und Lagegrenzen aus transportierten Differenzen können die Listen weiter verkleinern. Die Potentialdimension aus Runde 31 zählt Freiheitsgrade und liefert für sich keinen unteren Betrag.
* **Optimal im gewählten Modell.** Bei unabhängigen endlichen Stellenlisten und Injektivität ist die minimale gewichtete Zuordnung aus V4 die schärfste erreichbare Summenschranke. Bei zusätzlichen Paarbedingungen ist sie nur eine Untergrenze. Ein allgemeines Optimum über wirkliche Zyklen wäre ohne Existenzsatz keine sinnvolle Zielgröße.

**Zusätzlicher Vorschlag.** Die logarithmische Bilanz liefert eine zweite, von der Sortierung verschiedene Massengrenze. Schreibe $\Lambda=A\ln2-k\ln3$ und $f(x)=\ln(1+1/(3x))$. Wegen $f'(x)=-1/[x(3x+1)]$ und $f''(x)=(6x+1)/[x^2(3x+1)^2]>0$ folgt aus Jensen für verschiedene Zustände und $k>1$
$$F>\frac{k}{3(\exp(\Lambda/k)-1)}-k.$$
Bei sehr kleiner logarithmischer Lücke kann diese Schranke die Packung deutlich übertreffen. Bei einer unabhängig begründeten Obergrenze M lässt sich sogar $\Lambda\ge kf(\bar x)+f''(M)\sum_i(x_i-\bar x)^2/2$ verwenden, denn $f''$ fällt für positive x. Die Varianz ist mindestens $k(k^2-1)/3$ als **Summe** der quadrierten Abstände zum Mittelwert, durch die Paarabstände $2(j-i)$ und G07. Für genaue Prüfungen kann die erste Jensen-Grenze ohne Logarithmus durch Potenzvergleich bei vorgegebener ganzzahliger Summe getestet werden. Diese Rechnung ist eine Folgerung der Produktbilanz. Einen zusätzlichen Ausschluss muss ein Beispiel gegenüber der bisherigen Intervallprüfung zeigen.

## E · Gewichtete Bilanz und die Rolle der Tiefe zwei

Die beiden Identitäten sind richtig. Summieren liefert $\sum D_ix_{i+1}=3\sum x_i+k$. Nach Umordnung folgt
$$k=\sum(D_i-3)x_{i+1},\qquad F=\sum(4-D_i)x_{i+1}.$$
Die Koeffizienten 2,0,−4,−12,−28,−60 stimmen. Die erste Gleichung steht ausdrücklich als Spezialfall h=1 von [G04](COLLATZ_BEDINGUNGSKATALOG.md). Die zweite ergibt sich durch Subtraktion von der Zustandssumme. Das Projekt kennt ferner die verschobene lokale Rekursion und eine anders gewichtete Tiefenbilanz aus Runde 25. In der begrenzten Literaturprüfung habe ich für genau die zweite Schreibweise keinen belastbaren Prioritätsnachweis gefunden. Die übliche Zyklusrekursion in der ungeraden Darstellung findet sich etwa bei [Brox, Collatz cycles with few descents, S. 181](https://doi.org/10.4064/aa-92-2-181-188). Aus einer abweichenden Schreibweise leite ich keine Neuheit ab.

### Welche Information bleibt nach Gruppierung?

Setze $n_a=\#\{i:a_i=a\}$ und $Y_a=\sum_{a_i=a}x_{i+1}$. Die Kapazität ist $2Y_1-\sum_{a\ge3}(2^a-4)Y_a$. Mit bekannten Stellenhüllen $L_j,U_j$ ist eine sichere Obergrenze
$$2\sum_{a_i=1}U_{i+1}-\sum_{a_i\ge3}(2^{a_i}-4)L_{i+1}.$$
Bei zyklischem Index ist $x_k=N$ fest. Für eine untere Grenze tausche L und U. Eine engere Obergrenze verwendet die größten verschiedenen zulässigen Anstiegsziele und die kleinsten verschiedenen schweren Abstiegsziele unter **gemeinsamer** Belegung aller Ränge. Wird selbst diese Kapazität kleiner als eine unabhängige Untergrenze von F, ist das Profil ausgeschlossen.

Tiefe zwei hat $4(y-1)=3(x-1)$. Nach t Zweien gilt $4^t(y-1)=3^t(x-1)$, insbesondere $4^t\mid x-1$ und $3^t\mid y-1$. Die Kette fixiert Nachbarschaften, verbraucht Plätze und liefert negative Koeffizienten in der Differenz $C-F$. Ihr Verschwinden in C ist ein Effekt der gewählten Referenz.

Zusätzlich gilt
$$n_1-\sum_{a\ge3}(a-2)n_a=2k-A=\sum_i\log_2\frac{4x_i}{3x_i+1}.$$
Die rechte Seite liegt für verschiedene Zustände strikt zwischen den aus Minimum und Maximum gebildeten k-fachen Einzelwerten. Das verbindet die Klassenhäufigkeiten mit der bekannten logarithmischen Lücke. Die Gruppensummen vergessen die Reihenfolge. Die [Teilbilanz V5](COLLATZ_RUNDE35_STRATEGIEVORSCHLAG.md) behält Randwerte und erlaubt gezielte Gewichte. In Lean würde ich zuerst die endliche Teleskopsumme mit beliebigen Gewichten und dann das kurze Zuordnungszertifikat V4 prüfen. Einen weiteren isolierten Beweis von G04 würde ich nur als Folgesatz aufnehmen.

## F · Wie viele Multiplikationen sind nötig?

Die Hypothesen $k=N$, $k\ge N$ und $N\mid k$ folgen weder aus der Summenidentität noch aus ihrer Kombination mit den folgenden lokalen Daten.

**Gegenmodell zur Relaxation.** Verwende die zyklische Liste (47,59,173) und Tiefen (1,1,3). Die Zustände sind verschiedene positive ungerade dreierfreie Zahlen, die Ausgangsbewertungen und eingehenden Dreierreste stimmen. $2^5>3^3$. Es gilt $-59-173+5\cdot47=3$ und $F=C=276$. Dennoch ist $k=3<N=47$ und $47\nmid3$. Die Fehlerfolge (−24,168,−144) summiert sich zu null. Es ist kein echter Zyklus. Sie verletzt die Positivität und auch die enge Produktabschätzung für dieses N. Damit ist die Ableitung aus den genannten schwächeren Bedingungen widerlegt. Für klassische zusätzliche Zyklen bleibt die logische Möglichkeit vakuoser Wahrheit bestehen.

Bei N=1 erfüllt der primitive bekannte Zyklus alle drei Aussagen. Für positive ganze k impliziert H3 bereits H2 und H1 impliziert beide. Die Summenbilanz modulo N gibt lediglich $k\equiv\sum(D_i-3)(x_{i+1}-N)\bmod N$. Null müsste zusätzlich begründet werden.

**Belastbare schwächere Beziehungen.** Wegen $2^A-3^k\ge1$ und der Produktformel gilt
$$1/(3^k+1)\le\ln(1+3^{-k})\le\Lambda<k/(3N).$$
Damit $3N<k(3^k+1)$, insbesondere eine logarithmische Untergrenze für k. Stärker liefert Rhins Abschätzung mit $A<2k$
$$(2k)^{-13.3}\le\Lambda<k/(3N),\qquad k>(3N/2^{13.3})^{1/14.3}.$$
Für hinreichend große Exponenten ist 7.616 anstelle von 13.3 verfügbar. Der Schwellenwert wird hier nicht numerisch eingesetzt. Siehe [Waldschmidt, Abschnitt 12, Seite 106](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/LIL.pdf#page=106) und die [Übertragung aus Runde 20](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md). Die im Projekt formalisierte [Matveev-Abschätzung](formal/lean/CollatzFormal/Logarithms.lean) ist davon zu unterscheiden. Eine lineare Untergrenze folgt aus diesen Abschätzungen nicht. Die konkrete Lücke $A-k\log_2 3$ und zulässige ganzzahlige A sind oft informativer als ein reiner Potenzexponent.

## G · Weitere Ansätze und Einordnung von P6 bis P10

### P6 · Feste additive Konstante

Für ungerades $c>0$ skaliert die Abbildung $(x,c)\mapsto(tx,tc)$ bei ungeradem positivem t exakt und erhält jede Tiefe. Für c=N hat N die sofortige Rückkehr über Tiefe zwei. Für c=1 geschieht dies nur bei 1. Division einer $3x+c$-Bahn durch c ergibt eine rationale $3x+1$-Bahn mit ungeraden Nennern. Die Verbindung mit primitiven Zyklen ist klassisch, siehe [Lagarias, The set of rational cycles for the 3x+1 problem](https://doi.org/10.4064/aa-56-1-33-53).

Es gilt $\gcd(x_{i+1},c)=\gcd(3x_i,c)$. Bei $3\nmid c$ bleibt der ggT konstant. Bei einem Umlauf kann er nie wachsen, also ist er auch dort konstant. Alle Dreierfaktoren von c müssen dabei im gemeinsamen Teiler sitzen. Nach Kürzung sind alle Zähler zum verbleibenden c teilerfremd. Eine gemeinsame Zählerteilung teilt wegen der Rekursion auch c. Diese arithmetische Primitivität ist von der kleinsten Wortperiode zu unterscheiden.

Für $G=2^A-3^k>0$ liefert das ganze Wort $GN=cP$. Mit $g=\gcd(G,P)$ ist $(N,c)=t(P/g,G/g)$. Der kleinste zulässige positive Faktor c ist für das normierte Wort $G/g$, und $c=1$ genau bei $G\mid P$. Das ist die bekannte Nennerfrage. Ein **lokales** Kriterium ist die gemeinsame Restklasse aus V6. Bei 19,31,49 gelten $62=2\cdot31,\ 98=2\cdot49,\ 152=8\cdot19$ für c=5. Trotz streng positiver Abstände $x_i-5$ schließt die Schleife. Dies ist ein Gegenbeispiel zur reinen Vorzeichenintuition im skalierten System. Die Kontrollschleife liefert kein Gegenbeispiel im klassischen Ganzzahlbereich.

### P7 · Rückkehrpositionen und offene Lücken

Für ungerades $N>1$ mit $3\nmid N$ und einer unabhängigen Höhe M definiere
$$R_M(N)=\left\{(2^aN-1)/(3N):a\ge2,\ 2^aN\equiv1\bmod3,\ 2^aN\not\equiv1\bmod9,\ 2^aN\le3M+1\right\}.$$
Ohne M entfällt die letzte Bedingung. Die Parität von a ist gerade bei N gleich 1 modulo 3 und ungerade bei Rest 2. Die Integralklasse liefert einen ungeraden Vorgänger. Für a=2 ist $d=(N-1)/3$, allgemein $d=((2^a-3)N-1)/3$. Die Position ist $1+d/N$. Für zwei Tiefen a und a+2 beträgt der Abstand der relativen Positionen genau $2^a$. Einzelne Werte können durch die Neunerbedingung entfallen.

Setze $\tau=\inf\{j>0:U^j(N)<N\}$, bei leerer Menge unendlich, und $E(N)=\{U^j(N)/N:0\le j<\tau\}$. Bei N als möglichem Zusatzminimum bedeutet ein Treffer in R genau eine Rückkehr vor dem Abstieg. Mit Höhenlimit muss M für die fragliche Bahn bewiesen sein. N=1 ist getrennt zu behandeln. Die Äquivalenz zum Treffertest ist im Projekt durch [markHit](formal/lean/CollatzFormal/FourMark.lean) vorbereitet.

Für ein festes Wort äußere E nur durch notwendige Hüllen abschätzen. An einem Schnitt die V2-Intervalle, Zweier- und Dreierklassen, gerichtete Primzahlpotenzen und Mindestabstände schneiden. Ein leeres Gitter schließt die Verbindung aus. Überlebt es, die gemeinsamen Fehlerzweige von L4 prüfen. Eine Aussage über alle Wörter benötigt die Vereinigung über alle zulässigen Tiefen und Längen. Das [Beispiel mit 7 aus Runde 34](COLLATZ_RUNDE34_100_PROZENT.md) belegt eine innere Lücke bei vier unausgerechneten Schritten. Der Transfer L5 benötigt bei zwei Hüllen die neue Driftprüfung.

### P8 · Der Mittelpunkt bei 7

Unter der Voraussetzung, dass der erste ungerade Schritt Tiefe eins hat, ist der zweite Rohwert $(9N+5)/2$. Die Abstände zum Ziel $4N$ sind $N-1$ und $(N+5)/2$. Gleichheit ergibt eindeutig N=7, tatsächlich mit erster Tiefe eins. Bei größerer Anfangstiefe liegt bereits der nächste ungerade Zustand unter N und damit auch sein Rohwert unter $4N$.

Für beliebige zwei Rohwerte gilt
$$ (3x_i+1)+(3x_j+1)=2^{a+1}N\quad\Longleftrightarrow\quad x_i+x_j=2(2^aN-1)/3.$$
Sie flankieren also einen arithmetisch möglichen Vorgänger. Dieser Mittelpunkt muss nicht auf der Bahn liegen. Bei 7 sind 7 und 11 symmetrisch um 9, das wegen Dreierteilbarkeit als Zyklusvorgänger ausscheidet. Bei festgelegten Teilwörtern werden beide Zustände affine Funktionen von N. Einsetzen ergibt eine lineare Gleichung, bei verschwindendem Koeffizienten ist die konstante Seite zu prüfen. Das eignet sich als Zusatzzeile bei bewiesener Symmetrie. Eine Pflicht zur Symmetrie gibt es bislang nicht.

### P9 · Welche Kombination trägt?

A ist unter Mindesthöhe automatisch. B ist beim Fehleransatz genau die lokale Forderung $1+e_i>0$, für ganze Fehler also dieselbe Vorzeicheninformation wie D. D besitzt darüber hinaus gemeinsame Zustände, Transport und Gitter. C ist im exakten Zyklus eine Summenfolge. Die vier Ebenen liefern daher keine vier unabhängigen Vorzeichen.

Die schärfere Frage ist, ob eine unabhängig gewonnene Rang- oder Momentenbedingung einen bisher zulässigen gemeinsamen Lift entfernt. Bei Fehlerprojektionen die zugehörigen Zustände mitführen. Ein Fehlervektor kann mehrere Lifts mit verschiedenen Summen haben. V5 erklärt, wie eine Teilsumme mit Rand echte Schranken liefert. Bei einer reinen Projektion müssen alle Lifts eines Tupels ausgeschlossen sein.

**Zweites Moment als Kontrolle.** Beim Gegenmodell aus F ist $\sum D_i^2x_{i+1}^2=275016$, aber $\sum(3x_i+1)^2=322248$. Das zweite Moment trennt gegenüber dem ersten. Schon die Vorzeichenprüfung trennt ebenfalls. Kein Zusatzgewinn gegenüber L4 ist damit belegt. Höhere reine Momente stehen bereits in G04, Varianz in G07, gewichtete Änderungsquadrate in J05 und L04 des [Katalogs](COLLATZ_BEDINGUNGSKATALOG.md). Bei e ungleich null treten für das zweite Moment die Terme $2(3x_i+1)e_i+e_i^2$ auf. Sind alle Fehler nichtnegativ, erzwingt die exakte zweite Momentengleichung wieder null. Ich würde gemischte lokale Momente, insbesondere Summen von Rangabständen in festgelegten Tiefenklassen, vor weiteren globalen Potenzen testen.

### P10 · Ausweichen und Überdeckung

| Wer diese Prüfung überlebt | muss zugleich | nächste Gegenprüfung |
|---|---|---|
| exakte Endstücke | dieselbe Ankerklasse und kompatible Höhen besitzen | beidseitige V2-Intervalle und gerichtete Klassen |
| M02 und lokale D03 | ausreichend viele verschiedene Plätze für Läufe haben | V3-Ränge und Zuordnung V4 |
| große Tiefe | eine hohe Quelle und eine enge Ausgangsklasse zulassen | Höhenbudget, negative Kapazität und Rückwärtsgitter |
| lange Folge von Zweien | $4^t$ am Eingang und $3^t$ am Ausgang nach Verschiebung um eins tragen | engere Restklassen und Platzbedarf |
| L2 | nichtleere beidseitig gerundete Intervalle behalten | bei fixierter Mitte L3 mit verschobenen Weiten |
| L4 | einen gemeinsamen nichtnegativen Lift besitzen | gemeinsame Rangkosten, Teilbilanz und Restzweige |
| Rückkehrposition | mindestens einen zulässigen Vorgänger und passende Suffixkette besitzen | gemeinsames Schnittgitter mit offener Lücke |

Große Tiefe schafft stärkere Restweiten, fordert aber hohe Quellen. Wenige schwere Abstiege entlasten die negative Kapazität, können lange Zweierläufe und deren Teilbarkeit erzwingen, falls die Phasenzahl begrenzt ist. Konkret liefern $n_2$ Zweien zwischen $k-n_2>0$ übrigen Schritten einen Zweierlauf von mindestens $\lceil n_2/(k-n_2)\rceil$. Ohne eine solche Häufigkeitsgrenze ist diese Alternative schwach.

Ein sinnvoller Klassifikationsbaum trennt nach homogener Lage, Restweite relativ zur Hüllenbreite, Phasenlänge und Vorhandensein gemeinsamer Komponenten. Für jeden Ast ist entweder ein Ausschluss oder eine explizite Restklasse zu dokumentieren. Besonders wichtig sind kurze gemischte Wörter ohne lange gleiche Läufe, Fenster mit $T_j$ knapp unter eins und Fälle, in denen eine einzelne Zustandsmenge zwar breit, ihre gemeinsame Zuordnung aber eng ist. Überlebt ein Ast lokal, liefert das noch keine globale Bahn. Eine vollständige Überdeckung ist offen.

## H · Höchste Priorität und eigene Gewichtung

Zuerst V1 unabhängig gegenprüfen und den Grundfall formalisieren. **Mein erstes offenes Ziel ist V7**, ein trennendes neu verankertes Fenster bei h=14 mit positivem Nullzeugen im alten Modell. Danach V4 an Kandidaten testen, die das neue lokale Modell überleben. Das ist aussagekräftiger als ein erneuter isolierter Summenbeweis.

Die Skala 1 bis 5 bewertet bei den ersten fünf Kriterien den Nutzen, bei Aufwand und Risiken die Belastung. T steht für Tragweite, I für unabhängigen Gewinn, Z für Nähe zum Zyklusausschluss, V für Verallgemeinerbarkeit und L für formale Prüfbarkeit. R und M bezeichnen Rechen- und Theorieaufwand, D und K Redundanz- und Zirkelschlussrisiko. Es sind Planungsurteile, keine Messdaten.

| Priorität | Ansatz | T | I | Z | V | L | R | M | D | K | Synergien |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
|1|V1 und V2, Reichweite und neue Hüllen|5|5|4|5|4|2|4|2|2|P1, P7, L5|
|2|V7, kontrollierter L4-Vergleich|5|5|4|4|4|4|4|2|3|L2, L3, gerichtete Gitter|
|3|V3 und V4, Rangkosten und Zuordnung|4|4|4|5|4|3|3|3|2|M02, D03, P4|
|4|Rückkehrpositionen und Suffixklassen|4|3|4|4|5|3|3|3|4|P1, V2, V6|
|5|V5, Teilmomente und Fehlerbudget|4|3|3|5|4|3|4|4|5|V4, L3|
|6|Familien mit wachsendem h|5|4|4|5|2|4|5|3|3|V1, V2, L5|
|7|V6, lokales c|3|3|2|4|4|2|3|4|4|Nenner, L4|
|8|Symmetrische Rohwerte|2|1|1|3|5|1|1|5|2|markHit, Kontrollbeispiele|

Lean begleitet die ersten drei Prioritäten von Beginn an. Den allgemeinen Potentialsatz, eine Großsuche nach Symmetrien und eine Publikationsfassung würde ich vorerst zurückstellen. Am meisten unterschätzt erscheinen mir ganzzahlige Zuordnung mit prüfbaren dualen Schranken, die normierte Breite der exakten Startklasse und die getrennte Prüfung der Hüllensteigungen. V1 kann zahlreiche chancenlose Suchfenster vor jeder Fehlerenumeration erkennen.

## I · Vorschlag für den später freizugebenden Auftrag

1. **Vergleich einfrieren.** Beide 306er-Wörter und die Kontrollen 7, 47 und 19/5 reproduzieren. Vor der Suche endliche Anker- und Wortbereiche, Fensterlängen, Kosten, Abbruchregeln und unabhängige Nachtests festschreiben. Die alten Beispiele als negative Endkontrollen behalten.
2. **Eingangsfilter.** Für h=14 und danach 20 fordere mindestens $k>2h$ mit Platz für Fenster, Kontexte und offene Lücken, $N>h+900$, positive primitive Tiefen, $1<2^A/3^k\le(1+1/(3N))^k$, exakte Endstücke oberhalb N, ungerade dreierfreie Rückwärtszustände, Maximalrun sechs, die [globale M02-Variante](COLLATZ_RUNDE34_VERGLEICHSGRUNDLAGE.md) sowie direkte Endreste modulo 5 und 7. Bei jeder maximalen Einsenphase der Länge r muss ein gemeinsamer Start x mit $v_2(x+1)=r+1$ und Ende $(3/2)^r(x+1)-1$ in den beiden jeweiligen alten B-Intervallen liegen. Am Minimum gilt exakt N, an bereits geprüften Stellen gilt deren Wert. Kreuzende Kontexte und freie Lücken protokollieren.
3. **Hauptversuch.** V1 als Vergleich beweisen. Ursprüngliches Profil und V2 mit unveränderten Restregeln getrennt auswerten. V7 zuerst, daneben jeden vollständigen L4-Treffer mit bestandenem Budget erfassen. Beide Arten der Vorzeichentrennung zulassen. Fehlertupel, Zustandszeugen, Weglassproben und direkte Kosten vollständig liefern. Neu verankerte D03 als weitere, getrennte Verschärfung ausweisen.
4. **Unabhängiger zweiter Versuch.** V3 und V4 auf verbleibende Kandidaten anwenden. Ziel ist ein Ausschluss bei nichtleeren Stellenlisten, bestandener bloßer Packung und bestandener getrennter Summenschranke. Zusätzlich testen, ob schon die exakte erste Momentenprojektion den Befund erklärt. V5 nur mit korrektem Rand und echter Gegenprobe anwenden.
5. **Übertragung und Grenzen.** Erst nach einem Treffer die Progression und die Steigungen beider Hüllen nachweisen. Bei Misserfolg Bereich, Engpass, kleinste Gegenmodelle und notwendige Änderungen dokumentieren. Kein Schluss von einer endlichen Stichprobe auf alle h. Tragende Sätze in Lean, unabhängige Zertifikatsprüfung und aktualisierter Katalog nach Freigabe.

Diese Vorlage enthält keine Durchführung der Runde 35. Für eine allgemeine Lösung fehlen weiterhin die Überdeckung aller Zusatzzyklen und separat die Behandlung unbeschränkter nichtperiodischer Bahnen.
