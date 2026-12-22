# Forschungsauftrag Runde 47 – Ganzzahligkeit, erzwungener Höhenbedarf und globale Kompensationsunvereinbarkeit

**An Anti-Gravity Codex – autonome wissenschaftliche Forschungsrunde**

Hiermit wird Forschungsrunde 47 vollständig zur Durchführung freigegeben.

Die wissenschaftliche Forschungsberatung wurde durch die Projektleitung Stevan Menicanin und ChatGPT gemeinsam ausgewertet. Deine vorgeschlagene Forschungsstrategie wird übernommen und durch einen zusätzlichen mathematischen Ansatz von ChatGPT zur Verschärfung der geordneten Fensterzählung erweitert.

Du erhältst ausdrücklich die Möglichkeit, eigenständig mathematische Lösungsansätze zu entwickeln, Forschungsprioritäten dynamisch anzupassen und einen allgemeinen Beweis zu erarbeiten.

Eine weitere vorgeschaltete Forschungsberatung ist nicht erforderlich.

---

# TEIL A – Forschungsgrundlage und Zielsetzung

## 1. Übergeordnetes Forschungsziel

Das höchste Forschungsziel bleibt der allgemeine mathematische Ausschluss sämtlicher zusätzlicher positiver Collatz-Zyklen.

Die zentrale Forschungsfrage dieser Runde lautet:

**Erzwingt die Ganzzahligkeit eines hypothetischen Collatz-Zyklus so viele hohe Zustände, ausgelassene Niedrigbandbesuche und zusätzliche strukturelle Anforderungen, dass seine maximal verfügbare Kompensationskapazität für eine vollständige Rückkehr nicht mehr ausreicht?**

Gesucht wird insbesondere eine allgemeine mathematische Unvereinbarkeit der Form

\[
\boxed{
\text{Zwingender Mindestbedarf}
>
\text{Maximal verfügbare Kapazität}
}
\]

Die ursprüngliche Forschungshypothese der Projektleitung soll damit auf einer zusätzlichen mathematischen Ebene untersucht werden.

Die lokale positive Asymmetrie, die durch den Plus-eins-Operator entsteht, soll mit den arithmetischen Konsequenzen der Ganzzahligkeit und der Endlichkeit einer hypothetischen Zyklusstruktur verbunden werden.

---

## 2. Verbindliche Forschungsgrundlage

Berücksichtige vollständig die drei aktuellen Beratungsdokumente.

- `FORSCHUNGSBERATUNG_RUNDE_47.md`
- `COLLATZ_RUNDE47_STRATEGIEVORSCHLAG.md`
- `COLLATZ_RUNDE47_MATHEMATISCHE_ANLAGE.md`

Berücksichtige außerdem:

- sämtliche relevanten Ergebnisse der Forschungsrunden 1 bis 46,
- den vollständigen Bedingungskatalog,
- den mathematischen Abhängigkeitsgraphen,
- die vorhandenen Lean-Formalisierungen,
- sämtliche dokumentierten Gegenmodelle,
- die Ergebnisse des Gesamtaudits aus Runde 44,
- die adaptive Einmündungssperre aus Runde 45,
- den strukturellen Ausschluss elementarer Umläufe aus Runde 46,
- sämtliche bereits identifizierten methodischen Grenzen,
- die internationalen mathematischen Vorarbeiten und Literaturvergleiche.

Die bisherigen wissenschaftlichen Ergebnisse und Veröffentlichungspakete müssen vollständig erhalten bleiben.

---

# TEIL B – Strukturelle Zerlegung des Überschusses

## 3. P1 – Vollständiger Beweis der Zerlegung E = c + r

Überprüfe unabhängig deine während der Forschungsberatung entwickelte Herleitung

\[
\boxed{E=c+r}.
\]

Dabei bezeichnet

- \(E\) den strukturellen Gesamtüberschuss,
- \(c\) die Anzahl der durch die normierten Potenzverhältnisse erzwungenen 29er-Abstände,
- \(r\) die Anzahl ausgelassener tatsächlicher Niedrigbandbesuche aufgrund höherer Zweierpotenzstufen.

Rekonstruiere sämtliche Definitionen, Voraussetzungen und Übergänge vollständig.

Untersuche insbesondere:

1. Gilt die Zerlegung für jede hypothetische primitive positive Zusatzperiode?
2. Welche Mindesthöhe wird benötigt?
3. Welche Voraussetzungen sind lediglich technische Hilfsannahmen?
4. Kann die Zerlegung auf weitere Niedrigbandbreiten übertragen werden?
5. Welche Beziehungen bestehen zwischen \(c\), \(r\), \(E\), \(J\), \(m\), \(k\) und \(A\)?
6. Welche Variablen besitzen voneinander unabhängige mathematische Aussagekraft?
7. Kann \(r=0\) für sämtliche ganzzahligen Zusatzzyklen ausgeschlossen werden?
8. Kann eine streng positive allgemeine Untergrenze für \(r\) entwickelt werden?

Formalisiere die vollständige Zerlegung in Lean 4.

---

## 4. P2 – Vollständiger Beweis der drei normierten Erstwiederkehrtypen

Überprüfe die mathematische Herleitung, wonach nach Entfernung der Zweierpotenz-Höhenstufen ausschließlich folgende erste Rückkehrtypen verbleiben.

| Ungerade Schritte | Halbierungen | Multiplikativer Charakter |
|---:|---:|---|
| 12 | 19 | Wachstum |
| 17 | 27 | Schrumpfung |
| 29 | 46 | Schrumpfung |

Untersuche insbesondere die Beziehung

\[
29=12+17
\]

und

\[
46=19+27.
\]

Beachte ausdrücklich den Unterschied zwischen einer arithmetischen Parameterzerlegung und einer tatsächlichen Zerlegung eines Operationswortes.

Untersuche:

- sämtliche zulässigen Anschlussfolgen,
- verbotene Kombinationen,
- erzwungene Wiederholungen,
- Mindestabstände,
- maximale Wiederholungszahlen,
- zyklische Randbedingungen,
- gegenseitige Abhängigkeiten,
- erzwungene Höhenstufen,
- Auswirkungen auf die globale Kompensationsbilanz.

Beweise nach Möglichkeit die Vollständigkeit dieser drei normierten Erstwiederkehrtypen in Lean 4.

---

# TEIL C – Neuer gemeinsamer Forschungsansatz

## 5. P3 – Verschärfung der geordneten Fensterzählung durch tatsächliche Halbierungssummen

**Dieser zusätzliche Forschungsansatz wurde durch ChatGPT während der gemeinsamen Auswertung deiner mathematischen Anlage entwickelt. Er besitzt besonders hohe Forschungspriorität.**

Du hast folgende vorläufige Untergrenze für die Anzahl hoher Zustände entwickelt.

Sei

\[
u=\#\{i:x_i\geq2N\}.
\]

Dann gilt nach deiner bisherigen Herleitung für

\[
2^b\geq2N
\]

die Abschätzung

\[
\boxed{
u\geq\left\lceil\frac{k}{b+1}\right\rceil-1
}.
\]

Dein bisheriger Beweis verwendet bei der binären Maskenunterscheidung die Tatsache, dass innerhalb von \(b\) ungeraden Schritten mindestens \(b\) Halbierungen stattfinden.

Wir möchten untersuchen, ob diese Voraussetzung erheblich verschärft werden kann.

### 5.1 Zusätzliche Information aus der tatsächlichen Höhenbeschränkung

Betrachte ein vollständiges Operationsfenster der Länge \(b\), dessen sämtliche Zustände innerhalb des Bereiches

\[
N\leq x_i<2N
\]

liegen.

Für die kumulierte Halbierungssumme \(S_b\) und den positiven additiven Beitrag \(B_b\) gilt

\[
2^{S_b}x_b=3^bx_0+B_b.
\]

Wegen

\[
x_0\geq N,
\]

\[
x_b<2N
\]

und

\[
B_b>0
\]

folgt

\[
2^{S_b}>\frac{3^b}{2}.
\]

Damit erhalten wir die notwendige Bedingung

\[
S_b>b\log_2(3)-1.
\]

Für positive ganzzahlige \(b\) folgt insbesondere

\[
S_b\geq\lfloor b\log_2(3)\rfloor.
\]

Die tatsächliche Mindestanzahl der Halbierungen kann somit deutlich größer sein als die Anzahl ungerader Schritte.

Prüfe diese Herleitung unabhängig und untersuche ihre Verwendung innerhalb deines bisherigen Beweises über die geordneten Fenster.

### 5.2 Verschärfung der binären Maskenbedingung

Für zwei verschiedene ungerade Startwerte \(X,Y\) mit

\[
N\leq X<Y<2N
\]

gilt

\[
0<Y-X<N.
\]

Bei identischen tatsächlichen Tiefenwörtern der Länge \(b\) muss die entsprechende binäre Kongruenz erfüllt sein.

Untersuche deshalb, ob bereits die Bedingung

\[
2^{S_b}\geq N
\]

zur Erzwingung der Gleichheit beider Startwerte genügt.

Berücksichtige nach Möglichkeit zusätzlich die stärkere exakte Wortmaske modulo

\[
2^{S_b+1}.
\]

Prüfe, welche der folgenden hinreichenden Bedingungen tatsächlich verwendet werden kann:

\[
3^b\geq2N,
\]

\[
3^b\geq N
\]

oder eine noch schärfere, exakt hergeleitete Bedingung.

Überprüfe dabei sämtliche Voraussetzungen des Ordnungsarguments aus deiner Beratungsanlage.

Die Anzahl unterschiedlicher zulässiger Präfixsummenvektoren muss weiterhin mathematisch abgesichert sein.

### 5.3 Konkrete Vergleichsrechnung

Für die beiden rationalen Vergleichsmodelle aus der Beratung gelten

\[
k=47.468
\]

und

\[
A=75.235.
\]

Die untersuchten Minima liegen in der Größenordnung von

\[
N\approx1{,}044\cdot10^9.
\]

Die bisherige Abschätzung verwendet

\[
b=31
\]

und liefert

\[
u\geq1.483.
\]

Nun gilt bereits

\[
3^{19}=1.162.261.467
\]

und

\[
2^{30}=1.073.741.824.
\]

Daraus ergibt sich für ein entsprechend beschränktes Fenster

\[
S_{19}\geq30.
\]

Für die betrachteten Minima wäre damit möglicherweise bereits eine Fensterlänge von 19 ausreichend.

Hieraus ergäbe sich

\[
u\geq
\left\lceil\frac{47.468}{20}\right\rceil-1
\]

und damit

\[
\boxed{u\geq2.373}.
\]

| Verfahren | Mindestanzahl hoher Zustände |
|---|---:|
| Erstes rationales Vergleichsmodell, tatsächlicher Wert | 0 |
| Zweites rationales Vergleichsmodell, tatsächlicher Wert | 1 |
| Bisherige Untergrenze aus deiner Beratung | 1.483 |
| Neue vorgeschlagene Untergrenze | 2.373 |

Dies entspräche einer Verschärfung um 890 Zustände beziehungsweise ungefähr 60 Prozent.

**Behandle diese Verschärfung zunächst als zu überprüfenden Lemma-Kandidaten.**

Versuche:

- einen vollständigen mathematischen Beweis,
- eine unabhängige Widerlegung,
- eine Untersuchung sämtlicher Grenzfälle,
- eine Verallgemeinerung auf beliebige Mindestwerte \(N\),
- eine weitere Optimierung der Fensterlänge,
- eine vollständige Lean-Formalisierung.

### 5.4 Alternative direkte Beweisidee

Untersuche zusätzlich folgenden möglicherweise kürzeren Beweisweg.

Bei zwei Startwerten mit identischem Tiefenwort gilt

\[
2^{S_b}(Y_b-X_b)=3^b(Y-X).
\]

Wegen der gemeinsamen binären Wortmaske ist \(Y-X\) durch eine entsprechende Zweierpotenz teilbar.

Bei Verwendung der vollständigen Maske ergibt sich für verschiedene Startwerte möglicherweise unmittelbar

\[
Y_b-X_b\geq2\cdot3^b.
\]

Beide Endwerte befinden sich jedoch innerhalb desselben Intervalls

\[
[N,2N).
\]

Damit müsste gleichzeitig gelten

\[
Y_b-X_b<N.
\]

Untersuche, ob daraus bereits bei

\[
2\cdot3^b\geq N
\]

ein Widerspruch folgt.

Prüfe, ob dieser Ansatz eine noch kürzere Fensterlänge und eine noch stärkere Untergrenze für \(u\) ermöglicht.

Untersuche insbesondere \(b=18\) für die vorliegenden Vergleichsmodelle.

Sollte diese Verschärfung zulässig sein, ergäbe sich möglicherweise sogar

\[
u\geq
\left\lceil\frac{47.468}{19}\right\rceil-1
=2.498.
\]

Verifiziere sämtliche Teilbarkeitsschritte und Randbedingungen unabhängig.

---

## 6. P4 – Verallgemeinerung auf mehrere Höhenstufen

Die bisherige Untersuchung verwendet die Höhenmarke

\[
2N.
\]

Die ursprüngliche Forschung der Projektleitung beschäftigte sich bereits mit den Rückkehrmarken

\[
2N,\;4N,\;8N,\;16N,\;32N,\ldots
\]

Untersuche deshalb eine Verallgemeinerung auf

\[
u_j=\#\{i:x_i\geq2^jN\}.
\]

Es gilt notwendigerweise

\[
u_1\geq u_2\geq u_3\geq\cdots.
\]

Untersuche, ob die geordnete Fensterzählung auf mehrere Höhenstufen übertragen werden kann.

Insbesondere:

1. Welche Mindestanzahl von Zuständen muss oberhalb von \(2N\) liegen?
2. Welche Mindestanzahl muss oberhalb von \(4N\) liegen?
3. Welche Mindestanzahl muss oberhalb von \(8N\) liegen?
4. Welche zusätzlichen Bedingungen entstehen für die jeweiligen Höhenübergänge?
5. Wie beeinflussen die Höhenstufen die Verfügbarkeit niedriger Zustände?
6. Kann eine erzwungene Folge zusätzlicher Höhenstufen entstehen?
7. Welche bisherigen Höhenschranken lassen sich damit gemeinsam verschärfen?

Prüfe ausdrücklich, ob das Ordnungsargument bei einem größeren Höhenverhältnis weiterhin gültig bleibt oder durch ein neues kombinatorisches Argument ersetzt werden muss.

Untersuche außerdem feinere Höhenintervalle als Zweierpotenzstufen.

---

# TEIL D – Gemeinsame Kompensationskapazität

## 7. P5 – Gemeinsame mathematische Unvereinbarkeit von Höhenbedarf und Kompensationskapazität

Überprüfe vollständig deine während der Beratung entwickelte Ungleichung

\[
\boxed{
\frac u4+\frac{19r}{84}
<
\frac{480k}{665}
-3N(A\log2-k\log3)
}.
\]

Definiere

\[
K=A\log2-k\log3
\]

sowie

\[
C_{\max}=\frac{480k}{665}-3NK.
\]

Bestimme eine möglichst starke unabhängige Untergrenze

\[
C_{\min}\leq\frac u4+\frac{19r}{84}.
\]

Das gewünschte Ausschlusskriterium lautet

\[
\boxed{C_{\min}\geq C_{\max}}.
\]

Da die verfügbare Kapazitätsgrenze strikt ist, würde bereits Gleichheit zum Widerspruch führen.

Untersuche insbesondere:

- die bisherige Untergrenze für \(u\),
- die vorgeschlagene Verschärfung aus P3,
- zusätzliche Höhenstufen,
- den tatsächlichen Bedarf erhöhter virtueller Treffer,
- gemeinsame Fensterbelegungen,
- die Injektivität sämtlicher Zustände,
- Rangordnungen innerhalb der Höhenintervalle,
- die Nichtwiederverwendbarkeit belegter Positionen.

Verhindere sämtliche Doppelzählungen.

### 7.1 Konkrete Vergleichswerte

ChatGPT hat für die beiden rationalen Vergleichsmodelle mit den abgerundeten Mindestwerten folgende vorläufige Kapazitäten berechnet:

| Mindestwert | Rechte Seite |
|---:|---:|
| 1.044.289.613 | ca. 21,4425 |
| 1.044.278.632 | ca. 21,8025 |

Die jeweiligen ganzzahligen Mindestanforderungen wären:

\[
\frac{1.483}{4}=370{,}75,
\]

\[
\frac{2.373}{4}=593{,}25,
\]

beziehungsweise bei erfolgreicher weiterer Verschärfung

\[
\frac{2.498}{4}=624{,}5.
\]

Überprüfe diese Rechnungen mit exakter rationaler Arithmetik oder zertifizierten gerichteten Logarithmusintervallen.

Bestimme anschließend, welche vollständigen Parameterbereiche für dasselbe Paar \((k,A)\) dadurch ausgeschlossen werden können.

Untersuche ausdrücklich, ob ein Ausschluss auch für sämtliche anderen möglichen Mindestwerte desselben Parameterpaares erreichbar ist.

### 7.2 Allgemeine Ausschlussregionen

Entwickle eine mathematische Beschreibung der zulässigen und unzulässigen Parameterbereiche für

\[
(N,k,A).
\]

Untersuche:

- minimale und maximale zulässige Werte von \(N\),
- minimale und maximale zulässige Werte von \(k\),
- zulässige Potenzlücken,
- Abhängigkeit der Fensterlänge vom Minimum,
- asymptotisches Verhalten der gemeinsamen Schranken,
- mögliche Schnittpunkte der notwendigen Ungleichungen.

Gesucht wird insbesondere eine allgemeine Bedingung, unter der das zulässige Intervall für \(N\) leer wird.

Vergleiche jede neue Ausschlussregion mit den stärksten bereits gültigen Ergebnissen früherer Forschungsrunden.

---

## 8. P6 – Verschärfung der Kehrwertbilanz

Die globale logarithmische Zyklusbilanz erfüllt

\[
K=
\sum_{i=0}^{k-1}
\log\left(1+\frac1{3x_i}\right).
\]

Untersuche, ob die tatsächliche Höhenverteilung eine stärkere Obergrenze ermöglicht.

Bei bekanntem \(u\) ergibt sich zunächst die elementare Abschätzung

\[
K<
\frac{k-u}{3N}+\frac{u}{6N}.
\]

Untersuche entsprechende Verallgemeinerungen für mehrere Höhenstufen.

Berücksichtige zusätzlich:

- unterschiedliche ungerade Mindestabstände,
- Dreierfreiheit,
- erzwungene Restklassen,
- die Injektivität aller Zustände,
- gemeinsame Rangbedingungen,
- die 665er-Phasenverteilung,
- die bisherigen geometrischen Schalenabschätzungen.

Prüfe insbesondere, ob die logarithmische Abschätzung durch die Einbeziehung weiterer Taylor-Terme mit kontrolliertem Rest verbessert werden kann.

Ziel ist eine strengere gemeinsame obere Kompensationsgrenze.

---

# TEIL E – Normierte Phasen und arithmetische Belegung

## 9. P7 – Vollständiger Beweis der beidseitigen 665er-Phasenbedingung

Überprüfe und formalisiere die während der Beratung entwickelte Beziehung

\[
46k\leq665v\leq47k.
\]

Untersuche die daraus folgende beidseitige Schranke

\[
T-\left\lfloor\frac{47k}{665}\right\rfloor
\leq c
\leq
T-\left\lceil\frac{46k}{665}\right\rceil.
\]

Bestimme die Konsequenzen für

\[
E=c+r.
\]

Untersuche darüber hinaus:

1. Welche virtuellen Besuche können tatsächlich durch natürliche Zustände belegt werden?
2. Welche virtuellen Besuche müssen auf höhere Zweierpotenzstufen ausweichen?
3. Welche binären Wortmasken verhindern eine niedrige Belegung?
4. Welche Dreierrestklassen verhindern eine niedrige Belegung?
5. Können mehrere virtuelle Treffer gleichzeitig dieselben Höhenanforderungen erfüllen?
6. Welche zusätzlichen Beschränkungen entstehen durch überlappende 665er-Fenster?

Untersuche insbesondere deine Beobachtung, dass die Phasenmethode auf sämtliche Höhenstufen angewendet werden könnte.

Prüfe eine Verallgemeinerung auf weitere geeignete rationale Approximationen von
\[
\log_2 3.
\]

Ziel ist die Entwicklung einer möglichst vollständigen mehrstufigen Belegungsanalyse.

---

## 10. P8 – Untersuchung der lokalen Herkunft erhöhter Zustände

Übernimm den von dir vorgeschlagenen Lemma-Kandidaten L3.

Untersuche, welche lokalen Operationsfolgen zwingend eine zusätzliche Höhenbelastung erzeugen.

Entwickle eine mathematische Zuordnung zwischen:

- normierten Erstwiederkehrtypen,
- tatsächlichen Halbierungstiefen,
- binären Operationsmasken,
- erhöhten virtuellen Treffern,
- notwendigen hohen Zuständen,
- strukturellem Überschuss,
- verfügbarem Kompensationsbudget.

Untersuche insbesondere, ob sich für bestimmte Operationsabschnitte ein unvermeidbarer positiver Preis nachweisen lässt, der innerhalb einer vollständigen Periode nicht mehrfach für denselben Zustand angerechnet werden darf.

---

## 11. P9 – Weiterentwicklung der ursprünglichen Erweiterungshypothese

Die ursprüngliche Forschungsstrategie der Projektleitung wird ausdrücklich weiterverfolgt.

Die bisherige Beziehung

\[
E\geq J\geq\left\lceil\frac m{22}\right\rceil
\]

ist nach deiner Beratung bereits Bestandteil der Ergebnisse aus Runde 46.

Gesucht wird nun eine echte Verschärfung.

Untersuche die Arbeitshypothese:

> Jede notwendige Korrektur eines unzulässigen Wachstumsmusters könnte weitere mathematische Anforderungen erzeugen, deren gemeinsamer Ressourcenbedarf eine endliche geschlossene Zyklusstruktur übersteigt.

Untersuche insbesondere folgende mögliche Widersprüche:

\[
J_{\mathrm{erforderlich}}>J_{\mathrm{verfügbar}},
\]

\[
E_{\mathrm{erforderlich}}>E_{\mathrm{maximal}},
\]

\[
u_{\mathrm{erforderlich}}>u_{\mathrm{maximal}},
\]

\[
r_{\mathrm{erforderlich}}>r_{\mathrm{maximal}},
\]

oder allgemein

\[
\boxed{|X|\geq k+1\quad\land\quad|X|=k}.
\]

Untersuche dabei die Möglichkeit einer mathematischen Kettenreaktion

\[
C_1\Rightarrow C_2
\Rightarrow C_3
\Rightarrow\cdots
\]

bei der jede weitere Bedingung zwingend eine zuvor unbelegte Ressource benötigt.

Die entscheidende Anforderung ist der unabhängige Nachweis, dass diese Ressourcen nicht zyklisch wiederverwendet werden können.

Nutze bei Bedarf:

- Graphentheorie,
- kombinatorische Optimierung,
- Hall'schen Heiratssatz,
- Fluss- und Schnittargumente,
- ganzzahlige Optimierung,
- Rangfunktionen,
- Extremalprinzipien,
- unendlichem Abstieg,
- wohlfundierten Ordnungen,
- symbolischer Dynamik.

---

## 12. P10 – Allgemeiner Test der strukturellen Unvereinbarkeit

Übernimm deinen Lemma-Kandidaten L7 als übergeordnetes offenes Forschungsziel.

Untersuche, ob sich eine unabhängige untere Kapazitätsbelastung \(L\) konstruieren lässt, sodass für sämtliche zulässigen hypothetischen Zusatzperioden gilt

\[
\boxed{
L\geq
\frac{480k}{665}
-3N(A\log2-k\log3)
}.
\]

Entwickle eigene mathematische Methoden, um die linke Seite zu erhöhen oder die rechte Seite zu reduzieren.

Untersuche insbesondere, ob die bisher verwendeten Konstanten und Fensterbreiten optimal gewählt sind.

Falls die aktuelle Methode keinen universellen Widerspruch zulässt, konstruiere ein möglichst starkes Gegenmodell, das sämtliche verwendeten Bedingungen erfüllt.

Bestimme anschließend exakt, welche zusätzliche unabhängige Eigenschaft der Ganzzahligkeit diesem Gegenmodell fehlt.

Verfolge diese Eigenschaft als neuen Forschungsansatz weiter.

---

# TEIL G – Rückkopplung mit der ursprünglichen Asymmetriehypothese

## 13. P11 – Der mathematische Preis der Ganzzahligkeit

Die ursprüngliche Forschungsintuition der Projektleitung bleibt bestehen.

Für jeden ungeraden Zustand \(x>1\) gilt

\[
4x-(3x+1)=x-1>0.
\]

Die relative Abweichung gegenüber dem dreifachen Ausgangswert beträgt

\[
\frac{x-1}{3x}
=
\frac13-\frac1{3x}.
\]

Die normierte akkumulative Darstellung erfüllt
\[
z_i-z_{i+1}
=
\frac{2^{S_i}}{4^{i+1}}(x_i-1)>0.
\]

Die rationalen Gegenmodelle zeigen inzwischen, dass diese Eigenschaften alleine eine vollständige Kompensation zulassen.

Die neue gemeinsame Forschungsfrage lautet daher:

**Welchen zusätzlichen unvermeidbaren mathematischen Preis verlangt die Ganzzahligkeit für die Kompensation der permanenten lokalen Asymmetrie?**

Untersuche die Beziehungen zwischen:

- lokaler linearer Asymmetrie,
- akkumulativer multiplikativer Asymmetrie,
- strukturellem Überschuss \(E\),
- geometrisch erzwungenem Anteil \(c\),
- arithmetisch bedingtem Anteil \(r\),
- Anzahl notwendiger hoher Zustände \(u\),
- globaler Kompensationskapazität,
- tatsächlichem Rückkehrfehler \(\Delta\).

Für das vollständige Operationswort gilt

\[
D=2^A-3^k
\]
und
\[
\Delta=DN-B.
\]

Das ursprüngliche Ausschlussziel bleibt
\[
\boxed{|\Delta|>0}.
\]

Prüfe, ob die neuen ganzzahligen Höhenbedingungen erstmals eine unabhängige Untergrenze für diesen Rückkehrfehler ermöglichen.

Vermeide dabei jede Voraussetzung, die bereits zur Nichtexistenz eines Zyklus äquivalent ist.

---

## 14. P12 – Untersuchung der frühesten unvermeidbaren Operationsabweichung

Übernimm deinen Lemma-Kandidaten L6.

Für ein Kandidatenwort mit

\[
n=\left\lfloor\frac BD\right\rfloor
\]

gilt

\[
0\leq B-Dn<D<2^A.
\]

Eine vollständige Übereinstimmung des Operationswortes würde die exakte Schließung erzwingen.

Untersuche deshalb, ob sich unter den zusätzlichen Höhen-, Phasen- und Kapazitätsbedingungen eine früheste unvermeidbare Abweichung beweisen lässt.

Untersuche insbesondere:

- binäre Wortmasken,
- Dreierrestklassen,
- Präfixsummen,
- zyklische Rotationen,
- minimale und maximale Offsetwerte,
- gemeinsame Anfangs- und Endbedingungen,
- erzwungene Höhenstufen,
- tatsächliche Zustandsbelegungen.

Entwickle ausschließlich solche Ausschlussbedingungen weiter, die einen unabhängigen Erkenntnisgewinn gegenüber der ursprünglichen Schließungsgleichung liefern.

---

# TEIL H – Wissenschaftliche Absicherung

## 15. P13 – Vollständige Formalisierung der quantitativen Grenzen aus Runde 46

Formalisiere die bisher mathematisch hergeleiteten Ergebnisse in Lean 4.

Insbesondere:

\[
m\leq22J\leq22E,
\]

\[
4.625.740E>20.863k,
\]

\[
\boxed{E\geq35}
\]

und anschließend unter vollständiger Absicherung der zusätzlichen Voraussetzungen

\[
\boxed{E\geq141}.
\]

Berücksichtige die erforderlichen zyklischen Brücken, Größenannahmen, endlichen Zertifikate und Ergebnisse aus Runde 41.

Weise sämtliche noch nicht formalisierten Abhängigkeiten ausdrücklich aus.

Eine rechnerische Bestätigung darf nicht als vollständiger allgemeiner Lean-Beweis ausgewiesen werden.

---

## 16. P14 – Internationale wissenschaftliche Einordnung

Untersuche die internationale Literatur gezielt hinsichtlich:

- normierter Collatz-Phasen,
- der 665er-Phasenmethode,
- Höhenverteilungen hypothetischer Zyklen,
- gemeinsamer Kehrwertschranken,
- ganzzahliger Belegungsgrenzen,
- geordneter Operationsfenster,
- binärer Wortmasken,
- rationaler Vergleichszyklen,
- struktureller Erweiterungsargumente,
- entsprechender Lean-Formalisierungen.

Prüfe besonders, ob die verschärfte Fensterzählung und die Verbindung mit der Kompensationskapazität bereits in vergleichbarer Form veröffentlicht wurden.

Unterscheide zwischen:

- bekannter mathematischer Aussage,
- unabhängiger Wiederentdeckung,
- eigenständiger Verallgemeinerung,
- quantitativer Verbesserung,
- neuer Beweismethode,
- eigenständiger formaler Verifikation,
- ungeklärter internationaler Priorität.

Belege Literaturverbindungen durch konkrete Quellen und Satzangaben.

---

# TEIL I – Autonome wissenschaftliche Forschung

## 17. Eigenständige Lösungsbefugnis

Du erhältst ausdrücklich die Befugnis, über sämtliche vorgeschlagenen Forschungsansätze hinauszugehen.

Du darfst:

- neue Variablen und Invarianten entwickeln,
- eigene mathematische Methoden konstruieren,
- frühere Hypothesen widerlegen,
- neue Restklassenzerlegungen untersuchen,
- unterschiedliche mathematische Ansätze miteinander kombinieren,
- externe wissenschaftliche Arbeiten recherchieren,
- bestehende Lean-Formalisierungen untersuchen und sinnvoll integrieren,
- alternative Beweisstrategien entwickeln,
- bei neuen Erkenntnissen rückwirkend frühere Prioritäten erneut bearbeiten.

Sobald eine Erkenntnis einen möglichen allgemeinen Zyklusausschluss eröffnet, erhält deren Untersuchung automatisch höchste Priorität.

Arbeite iterativ und wissenschaftlich kritisch.

Falls ein Gegenmodell sämtliche bislang verwendeten Bedingungen erfüllt, erweitere die Untersuchung um eine zusätzliche unabhängige mathematische Bedingung oder dokumentiere präzise die Grenze der Methode.

Vermeide umfangreiche Wiederholungsrechnungen, wenn bereits mathematisch feststeht, dass sie keinen zusätzlichen Ausschlussgewinn liefern können.

**Du darfst ausdrücklich versuchen, den allgemeinen Zyklusausschluss selbstständig vollständig zu lösen.**

Verfolge keine Hypothese allein deshalb weiter, weil sie von der Projektleitung oder ChatGPT vorgeschlagen wurde.

---

# TEIL J – Formale Verifikation und Qualitätssicherung

## 18. Lean 4 und unabhängige Kernelprüfung

Für sämtliche tragfähigen neuen Hauptsätze gelten folgende Anforderungen.

- Keine Verwendung von `sorry`
- Keine Verwendung von `admit`
- Keine zusätzlichen unbegründeten Axiome
- Keine zirkulären Beweisannahmen
- Keine ungeprüften numerischen Voraussetzungen
- Vollständige transitive Axiomprüfung
- Überprüfung der Übereinstimmung zwischen mathematischer und formaler Aussage
- Sauberer Neuaufbau des gesamten Projekts
- Unabhängige Kernelprüfung mit Nanoda
- Negative Axiomkontrollen
- Unabhängige mathematische Rekonstruktion
- Gezielte Widerlegungsversuche
- Vollständige Dokumentation der Gegenmodelle

Die zulässigen Standardaxiome bleiben entsprechend dem bisherigen Projektstandard:

- `propext`
- `Classical.choice`
- `Quot.sound`

Bei einem möglichen Durchbruch überprüfe zusätzlich sämtliche Definitionen, Quantoren, Größenannahmen, Periodendefinitionen und Übergänge zur tatsächlichen Collatz-Funktion.

Ein allgemeiner Beweis darf ausschließlich bei einer vollständig geschlossenen Argumentationskette ausgewiesen werden.

---

# TEIL K – Verbindliche Abschlussfragen

## 19. Wissenschaftliche Entscheidungsmatrix

Beantworte zum Abschluss ausdrücklich:

1. Ist die Zerlegung \(E=c+r\) vollständig bewiesen?
2. Sind die drei normierten Erstwiederkehrtypen vollständig klassifiziert?
3. Kann \(r=0\) für ganzzahlige Zusatzzyklen ausgeschlossen werden?
4. Ist die vorgeschlagene Verschärfung der Fensterzählung mathematisch korrekt?
5. Ist eine Fensterlänge von 19 ausreichend?
6. Ist sogar eine Fensterlänge von 18 ausreichend?
7. Welche stärkste allgemeine Untergrenze für \(u\) wurde erreicht?
8. Welche Rolle spielen zusätzliche Höhenstufen?
9. Welche Parameterbereiche \((N,k,A)\) wurden erstmals ausgeschlossen?
10. Können die beiden rationalen Gegenmodelle durch unabhängige ganzzahlige Bedingungen ausgeschlossen werden?
11. Welche zusätzlichen mathematischen Kosten verursacht die Ganzzahligkeit?
12. Kann eine universelle Unvereinbarkeit von Höhenbedarf und Kompensationskapazität bewiesen werden?
13. Welche Bedeutung besitzt die ursprüngliche Asymmetriehypothese nach dieser Runde?
14. Kann eine zwingende Erweiterung jeder endlichen Kandidatenstruktur bewiesen werden?
15. Wurden die Grenzen \(E\geq35\) und \(E\geq141\) vollständig formalisiert?
16. Welche neuen Ergebnisse wurden in Lean 4 verifiziert?
17. Welche Ergebnisse wurden unabhängig mit Nanoda geprüft?
18. Welche Ergebnisse stellen einen tatsächlichen zusätzlichen Ausschlussgewinn dar?
19. Welche Ergebnisse besitzen eigenständigen wissenschaftlichen Publikationswert?
20. Welche eigenen neuen Forschungsansätze wurden entwickelt?
21. Welche bisherigen Hypothesen mussten verworfen werden?
22. Ist der allgemeine Ausschluss zusätzlicher positiver Collatz-Zyklen gelungen?
23. Falls weiterhin offen, welches exakt formulierte mathematische Lemma fehlt?
24. Welche konkrete Forschungsrichtung besitzt anschließend die größte mathematische Aussicht auf einen allgemeinen Beweis?

---

# TEIL L – Dokumentation und Versionsverwaltung

## 20. Verbindlicher Lieferumfang

Erstelle mindestens folgende Dokumente:

- `COLLATZ_RUNDE47_FORSCHUNGSAUFTRAG.md`
- `COLLATZ_RUNDE47_ARBEITSSTATUS.md`
- `COLLATZ_RUNDE47_ZERLEGUNG.md`
- `COLLATZ_RUNDE47_12_17_29_STRUKTUREN.md`
- `COLLATZ_RUNDE47_FENSTERZAEHLUNG.md`
- `COLLATZ_RUNDE47_FENSTERVERSCHAERFUNG.md`
- `COLLATZ_RUNDE47_HOEHENBEDARF.md`
- `COLLATZ_RUNDE47_HOEHENSTUFEN.md`
- `COLLATZ_RUNDE47_KOMPENSATIONSKAPAZITAET.md`
- `COLLATZ_RUNDE47_KEHRWERTBILANZ.md`
- `COLLATZ_RUNDE47_PARAMETERBEREICHE.md`
- `COLLATZ_RUNDE47_PHASEN665.md`
- `COLLATZ_RUNDE47_GANZZAHLIGKEIT.md`
- `COLLATZ_RUNDE47_ERZWUNGENE_ERWEITERUNG.md`
- `COLLATZ_RUNDE47_ASYMMETRIE.md`
- `COLLATZ_RUNDE47_OPERATIONSABWEICHUNG.md`
- `COLLATZ_RUNDE47_GEGENMODELLE.md`
- `COLLATZ_RUNDE47_SYNERGIEN.md`
- `COLLATZ_RUNDE47_LEAN_PRUEFUNG.md`
- `COLLATZ_RUNDE47_WIDERLEGUNGSPRUEFUNG.md`
- `COLLATZ_RUNDE47_NEUHEITSPRUEFUNG.md`
- `COLLATZ_RUNDE47_FEHLENDES_LEMMA.md`
- `COLLATZ_RUNDE47_ABSCHLUSS.md`
- `UEBERGABE_AN_CHATGPT_RUNDE_47.md`

Ergänze sämtliche erforderlichen Lean-Module, Python-Prüfroutinen, maschinenlesbaren Datensätze und mathematischen Zertifikate.

Erstelle ein vollständiges ZIP-Archiv der Forschungsrunde einschließlich SHA-256-Prüfsumme.

Aktualisiere den Forschungsstatus, den Bedingungskatalog, den Abhängigkeitsgraphen und die relevanten Projektübersichten.

---

## 21. Schutz vor Token- und Zeitunterbrechungen

Da frühere Forschungsrunden durch Tokenlimits unterbrochen wurden, ist eine fortlaufende Sicherung zwingend erforderlich.

- Speichere den vollständigen Forschungsauftrag vor Beginn.
- Führe eine fortlaufende Statusdatei.
- Dokumentiere abgeschlossene und offene Teilaufgaben.
- Sichere mathematische Zwischenergebnisse unmittelbar.
- Erstelle sinnvolle Zwischencommits und übertrage sie auf GitHub.
- Hinterlege eindeutige Wiederaufnahmepunkte.
- Dokumentiere fehlgeschlagene Ansätze.
- Verhindere, dass eine unterbrochene Forschungsrunde fälschlich als abgeschlossen ausgewiesen wird.

Priorisiere bei begrenztem verfügbarem Kontext die mathematischen Hauptergebnisse und deren Verifikation.

---

## 22. GitHub-Verifikation

Führe verbindlich Git-Commit und Git-Push durch.

Verifiziere anschließend:

- lokalen Commit-Hash,
- `origin/main`,
- direkt abgefragten entfernten GitHub-Commit,
- Vollständigkeit der versionierten Forschungsdateien,
- Integrität sämtlicher erstellter Archive,
- Übereinstimmung der Prüfsummen.

Bestehende fremde Änderungen, lokale Löschungen und unversionierte Dateien bleiben unangetastet.

Dokumentiere sämtliche Fehler transparent.

Keine externe wissenschaftliche Einreichung ohne gesonderte Freigabe.

---

# Abschließende Forschungsdirektive der Projektleitung

Seit Beginn dieses Forschungsprojekts verfolgen wir die Hypothese, dass die einzigartige Selbstreproduktion der Eins und die für sämtliche größeren ungeraden Zahlen auftretende Asymmetrie eine mathematisch beschreibbare Unvereinbarkeit mit weiteren geschlossenen Zyklen erzeugen könnten.

Runde 46 hat bereits eine vollständige unendliche Klasse hypothetischer Zyklusstrukturen ausgeschlossen.

Die Forschungsberatung zur Runde 47 hat zusätzlich herausgearbeitet, dass rationale Gegenmodelle die bisherigen lokalen Asymmetrien und globalen Kompensationsbedingungen erfüllen können.

Damit konzentrieren wir uns jetzt auf die mathematische Wirkung der Ganzzahligkeit.

Wir verfolgen drei miteinander verbundene Ausschlussziele.

### I. Numerischer Rückkehrfehler

\[
\boxed{|\Delta|>0}
\]

Eine exakte Wiederherstellung des Ausgangswertes wäre unmöglich.

### II. Struktureller Fehlbestand

\[
\boxed{|X|\geq k+1\quad\land\quad|X|=k}
\]

Eine endliche abgeschlossene Zyklusstruktur wäre unmöglich.

### III. Unvereinbarkeit von Mindestbedarf und Kapazität

\[
\boxed{C_{\min}\geq C_{\max}}
\]

Die zwingend erforderliche mathematische Belastung wäre mit der strikt begrenzten Kompensationskapazität unvereinbar.

Alle drei Ansätze sollen unabhängig und gemeinsam untersucht werden.

Die entscheidende Forschungsfrage lautet:

**Kann ein hypothetischer zusätzlicher Collatz-Zyklus seine lokale Asymmetrie zwar innerhalb einer rationalen Zahlenstruktur vollständig kompensieren, während die zwingend erforderliche Ganzzahligkeit dieselbe Kompensation aufgrund eines unvermeidbaren zusätzlichen strukturellen Bedarfs grundsätzlich verhindert?**

Versuche diesen Zusammenhang mathematisch herzuleiten, kritisch zu widerlegen oder vollständig zu beweisen.

**Runde 47 ist hiermit zur vollständigen, autonomen wissenschaftlichen Durchführung freigegeben. Beginne unmittelbar mit der Ausarbeitung. Eine weitere Freigabe ist nicht erforderlich.**
