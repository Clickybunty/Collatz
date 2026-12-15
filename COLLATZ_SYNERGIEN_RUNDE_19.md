# Runde 19 · Gemeinsame Erfüllbarkeit

**OFFEN** ist die Existenz eines gemeinsamen vollständigen Zeugen. Die neue relative Lücke, die längeren Extremfenster und der lokale Resttest schränken verschiedene Teile desselben Problems ein.

## 1. Vom Wort zum gemeinsamen Zeugen

1. **Voraussetzungen.** Positives primitives Wort, $k>1$, $D=2^A-3^k>0$. Es definiert eine rationale Schleife mit $x_i=B_i/D$, wobei $B_i$ der volle Rotationszähler ist.
2. **Gegebenheiten.** Die zeitliche Rotation zum kleinsten Wert N fixiert die Lage m von M, den letzten Exponenten a und alle überlappenden Fenster. Der gemeinsame Nenner ist $q=D/\gcd(D,B_0)$. Eine Rotation ändert ihn nicht.
3. **Abhängigkeiten.** Unter $q=1$ ergeben sich die ungeraden ganzzahligen Kanten, die Rangordnung, die Phasen und die gewöhnliche Rückkehr über $2N$. Beim Test eines rationalen Wortes darf man jede notwendige Folgerung von $q=1$ durch Kontraposition als Ausschluss verwenden.
4. **Synergien.** Die relative Gegenannahme erzwingt die engen Klassen. Die längeren Fenster verschärfen dort die additive Schranke. Dadurch wird der endliche Teil der relativen Schranke stärker. Die Zählung mit Ausnahmen nutzt stattdessen die Längenforderung und dieselben ganzzahligen Fensterabstände für ganze Rangintervalle.
5. **Gemeinsame Erfüllbarkeit.** Die [innere Kongruenzfamilie](COLLATZ_RESTKLASSEN_RUNDE_19.md) erfüllt die ausgewählten Höhen- und Restklassenbedingungen. Sie belegt keine vollständige Realisierung.
6. **Ganzzahlige Schließbarkeit.** [Der neue Test](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_19.md) macht die notwendige und hinreichende Frage lokal. Die gleichzeitigen Ungleichungen $2^{a_i}\lfloor x_{i+1}\rfloor\ge3\lfloor x_i\rfloor+1$ an allen Kanten erzwingen bereits $q=1$. Dann gelten sie sämtlich mit Gleichheit.

## 2. Verwendung des Katalogs

Die Bereiche folgen dem [Katalog](COLLATZ_BEDINGUNGSKATALOG.md), dem [Register der 156 Zeilen](COLLATZ_LEAN_STATUS_156.md) und der [Anwendungsprüfung 18](COLLATZ_SYNERGIEN_RUNDE_18.md). Folgende Zuordnung umfasst den Bestand nach seiner Funktion. Sie ist keine erneute Verifikation aller Einzelbeweise.

| IDs | Funktion und Verbindung |
|---|---|
| 00–04, A01–A07, B01–B07 | Affine Wege und exakte Bewertungen. A04 gibt den letzten Eingang. B03 begrenzt das Alphabet. B04 und B07 testen dieselbe Wegzeit wie die Abweichungen. |
| C01–C08, D01–D07 | Dreierfreiheit, Fensterabstände, Richtungen und Lauflängen. Die vier Extremtests dürfen nur im bewiesenen binären Zweig mit genau zwei Alternativen arbeiten. |
| E01–E08, F01–F08 | Fensterbilanz E04 trägt die Kosten markierter Kanten. F03 erklärt die konstante Differenz der Schnittfehler. F05 kann am Endpunkt null werden. F07 liefert den Vergleich benachbarter Wörter unter geänderten Startdaten. |
| G01–G10, H01–H06, I01–I06 | Produkt, G03, Moment- und Packungsbedingungen. Die lokale Drift braucht nur $e_i<1/N$. Familiengrenzen ersetzen keine Einzelaussage. |
| J01–J09, K01–K06, L01–L05 | J06 beginnt den engen Zweig. J02–J04 und die Schnittzahlen gelten für dieselben sortierten Ränge. Die Nachbarschätzung ergänzt L05. K03 und K05 binden beide Wege an das Phasenbudget. |
| M01–M05, N01–N10 | Zweier- und Dreierklassen der Umgebungen. N03 trägt die untere Längenforderung. Im inneren Zweig sind die Bewertungen für M04 und N01–N02 verschärft. Rangmatrix und Kontextbedingungen bleiben aktiv. |
| O01–O04 | Die Widerlegungen O01 und O02 gelten in ihren Vergleichsmodellen. Die offenen Fragen O03 und O04 sind keine Prämissen. |
| P01–P10, Q01–Q10 | Überlappungen auf tatsächlichen Zeitstellen, Auswahl von Phasen, wiederholte Paare und belegte Schnitte. Q08 wird nur unter seiner engen Höhenannahme verwendet. |
| R01–R09 | Offene Realisierung mit wechselndem Start reicht nicht. R02–R05 testen Nenner an Abständen. R06 und R07 trennen endliche und asymptotische Breite. R08–R09 bleiben an die engen Talphasen gebunden. |
| S01–S07, T01–T09 | Minoren und Testwege nur bei den jeweiligen Voraussetzungen. S05–S07 und T04–T05 betreffen Fenstergruppen. T01–T03 tragen die formale Verschärfung. T06–T09 kontrollieren Nenner und Extremabstände unter ihren Bereichsbedingungen. |

## 3. Gemeinsame quantitative Folgen

Sei $C=336555c$. Bezeichne r die Anzahl der Anstiege, d die der Abstiege und $e=\sum(a_i-2)_+$. Dann $A=2k-r+e$. Für den Weg ab M nach N sind mit den entsprechenden Teilzahlen
$$
d_-\ln(4/3)+e_-\ln2> \ln(2+C)+r_-\ln(3/2)
$$
wegen der positiven Suffixaddition. Das strengere rechte Glied folgt aus dem neuen universellen Satz. Im engen Zweig sind Anstiege isoliert und höchstens zwei Abstiege aufeinanderfolgend. Bei s Phasen je Richtung folgt $s=r=2k-A$. Die Anzahlen einfacher und doppelter Abstiegsphasen lauten $5k-3A$ und $2A-3k$. Der Rückweg endet mit einer doppelten Phase. Die vor dem letzten Anstieg zu M liegende einfache Phase ist eine andere. Beide Häufigkeiten sind daher positiv.

Schreibe $L=2^{1+\eta}$ und $p_0$ wie im [Zählsatz](COLLATZ_KONSTANTENSTRUKTUR_RUNDE_19.md). Für mindestens $p_0k$ Zustände gilt $x_i>LN$. Aus G01 folgen damit weiter
$$
A/k<(1-p_0)\log_2(3+1/N)+p_0\log_2(3+1/(LN)),
$$
$$
E<\frac{k}{3N\ln2}\left(1-p_0(1-1/L)\right).
$$
Die erste Schranke verschärft die an N allein gewonnene Produktgrenze. Oberhalb von $2N$ liegen mindestens $\lceil p_0 k\rceil$ Ränge. Nach J02 gleichen sich Auf- und Abwärtsquerungen des Schnitts aus. Viele belegte Ränge erzwingen für sich keine ebenso große Zahl von Querungen. Für die maximale zusammenhängende Zeit oberhalb des Schnitts wäre eine separate obere Grenze nötig, um so eine lineare Phasenzahl abzuleiten.

## 4. Ausschlussversuche

| Typ | Gesicherter Ausschluss | Verbleibende Möglichkeit |
|---|---|---|
| A · Teilbarkeit | Ein positiver Abrundungsfehler, ein nichtverschwindender Primrest oder ein sich kürzender Einheitsnachbar genügt für $q>1$. | Kein Beweis, dass einer dieser Fälle stets eintritt. |
| B · Kongruenz | Falsche Extremklassen im jeweiligen Höhenbereich schließen das Wort aus. | Die korrekten Klassen besitzen gemeinsame Hebungen. |
| C · Schranken | $M\le(2+C)N$ ist universell ausgeschlossen. Eine zu hohe Konzentration im beweglichen Intervall ebenfalls. | Größere und verteilte Höhen bleiben als Bereich offen. |
| D · Verteilung | Zu kleine Suffixsumme, falsche lokale Phasen oder fehlende Fenstertrennung widersprechen den Kanten. | Keine vollständige Klassifikation aller zulässigen Zeitordnungen. |
| E · Rückkehr | Zwei benachbarte kleine normierte Suffixabweichungen sind unmöglich. | Die letzte positive Abweichung kann lokal exakt auf null führen. |

Die präzise verbleibende Aufgabe ist, aus den noch zulässigen Wortordnungen mindestens eine Kante mit $2^{a_i}r_{i+1}\ge D+3r_i$ zu erzwingen, wobei $r_i=B_i\bmod D$. Alternativ genügt ein unabhängiger Ausschluss sämtlicher Wörter ohne solchen Sprung. Der Zusatz $q=1$ in den Hypothesen macht alle Sprünge null und verlagert die Beweislast auf den Widerspruch. Er kann ihn nicht ersetzen.
