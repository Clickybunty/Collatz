# Formale Ausschlusskette und verbleibende Fälle

[Beweise und numerische Reichweite](README.md) · [Kriterien mit Voraussetzungen](KRITERIEN.md)

## 1. Quantoren und Entscheidungsregel

Sei $\mathcal Z$ die Menge der primitiven Zusatzperioden, am kleinsten ungeraden Wert markiert. Zu einem Teilproblem $P$ sei $\mathcal Z(P)$ die Menge seiner tatsächlichen Vervollständigungen. Für jede Regel $R$ ist die Beweispflicht

$$
\forall Z\in\mathcal Z(P)\quad R(Z).
$$

**BEWIESEN.** Liegt für alle Vervollständigungen ein Verstoß vor, ist $\mathcal Z(P)=\varnothing$. Bei einer Verzweigung muss jede Vervollständigung mindestens einen Kindzweig erfüllen. Das Verwerfen eines einzigen möglichen Wertes streicht nur diesen Wert. Sind Randdaten unbekannt, darf nur mit sicheren Obermengen oder gerichteten Schranken gerechnet werden. Insbesondere widerlegt ein fehlendes Zertifikat keinen Kandidaten.

## 2. Reihenfolge der Prüfung

~~~text
Zusätzliche positive Rückkehr angenommen
  → erste Periode, Rotation zum Minimum, Tiefen und Paritäten festlegen
  → Mindesthöhe und Nachbarbruchintervall
  → Zweig A oder B
  → Phasen, Ersttreffer, Typen und zulässige Höhenstufen schneiden
  → Lasten, niedrige Fenster, Streuung und Gesamtbudget vergleichen
  → Präfixe, Endpaare, CRT-Klassen und Hall-Reservierungen fortpflanzen
  → kontrahierende Familien und Differenzzeugen prüfen
  → bekannte Teiler von D gegen C testen
  → abc-Qualität lediglich protokollieren
  → exakter Restoffset oder Division mit Rest am vollständigen Wort
       Verstoß gegen eine notwendige Bedingung → Widerspruch im Zweig
       Teilbelegung ohne Verstoß             → offen, weiter verzweigen
       vollständige positive Lösung          → echte Periode rekonstruieren
~~~

Die Prüfungen dürfen nach jeder Einengung erneut angewandt werden. Bei festem $k$ gilt $k\le s<2k$ aus $3+1/N<4$. Es gibt pro $s$ nur $\binom{s-1}{k-1}$ positive Tiefenwörter. Ein vollständiges Wort bestimmt höchstens einen Start $C/D$. Ein exakter endlicher Entscheider für ein vorgegebenes $k$ braucht deshalb weder Radikalfaktorisierung noch eine Suche über beliebig große Startwerte.

### Präfix- und Primteilerprüfung

Für Bereich A zeigt der [gemeinsame Teilertest bis 100 Millionen](TEILER_A.md) eine Höhenfamilie, die alle Restklassen modulo dem Produkt der gefundenen Primteiler erreicht. Die Kombination aus dem Größenintervall dieser Familie und 21 Präfixkanten schließt sie vollständig aus. Schon 25 festgelegte Präfixkanten schließen unter der Präfixdecke jede Fortsetzung mit diesen Exponenten aus. Der [Lean-Beweis](PrefixA.lean) benötigt dafür keine externe Abstiegsrechnung.

**BEWIESEN.** Für einen Schnitt nach $j$ Schritten mit Präfixoffset $B_j$ und Restoffset $B'$ gilt

$$
C=3^{k-j}B_j+2^{S_j}B',\quad
C-DN=2^{S_j}(B'-(2^{s-S_j}N-3^{k-j}x_j)).
$$

Für jeden Teiler $f>1$ von $D$ ist $2$ invertierbar modulo $f$. Damit müssen sämtliche möglichen Restoffsets auf die Klasse

$$
B'\equiv -3^{k-j}B_j(2^{S_j})^{-1}\pmod f
$$

geschnitten werden. Fehlt die Klasse in einer sicheren Obermenge, ist der Zweig leer. Verschiedene Teiler müssen **denselben** Rest zulassen. Beispielsweise erfüllen die möglichen Werte $\{5,7\}$ getrennt eine Nullklasse modulo 5 und 7, aber keiner erfüllt beide. Bei vollständigem Wort genügt die Division durch $D$.

Auch ohne Faktorisierung gilt für eine ganzzahlige Linearkombination $L$ der Rotationszähler und einen entfernten Faktor $V\mid L$ mit $\gcd(V,D)=1$ die Implikation $D\mid C\Rightarrow D\mid L/V$. Ein Zeuge $0<|L/V|<D$ genügt. Null liefert keinen Zeugen. Ohne den ggT-Nachweis wäre die Regel falsch, etwa $D=V=L=5$.

### Warum abc kein zusätzliches Verbot liefert

**BEWIESEN.** $C=DN$ kürzt das Tripel auf $(3^k,D,2^s)$. Weil $\gcd(D,6)=1$, ergibt die [abc-Rechnung](../../COLLATZ_ABC_PRUEFBERICHT.md)

$$
q>1{,}0001\iff
\frac D{\operatorname{rad}(D)}>6(1-3^k/2^s)2^{s/10001}.
$$

Weder diese Ungleichung noch ihre Negation ist hier als notwendige Bedingung für Zusatzzyklen bewiesen. Insbesondere fordert $D\mid C$ keine wiederholten Primfaktoren allein aus der Form der Teilbarkeit. Schon $5\mid 15$ mit quadratfreiem Teiler zeigt die Grenze dieses abstrakten Schlusses. Unbekannte Faktorisierung bleibt unbekannt. Die triviale Schranke $\operatorname{rad}(D)\le D$ gibt nur eine untere Qualitätsgrenze. Ein kleinerer unterer Schätzwert beweist keine Unterschreitung.

**BEWIESEN als Implikation.** Unter der klassischen abc-Endlichkeitsaussage gibt es nur endlich viele primitive Tripel oberhalb jeder festen Qualität $1+\varepsilon$. Für festes Tripel sind $k,s$ fest und damit nur endlich viele Wörter möglich. Eine universelle feste Qualitätslücke würde also Endlichkeit liefern. In jeder hypothetischen unendlichen Folge verschiedener primitiver Zyklen müsste unter abc sogar $q\to1$ gelten, denn $q>s\ln2/(s\ln2+\ln6)$ und $s\to\infty$. Weder ein effektiver Grenzwert für die Ausnahmen noch deren Ausschluss folgt aus diesem Argument.

## 3. Restmenge nach den bewiesenen Vorfiltern

**A — OFFEN, endlich.** $k=190537$, $s=301994$. Die Intervalle, Treffer und Kosten aus Abschnitt 5 des Berichts sind gleichzeitig nötig. Für eine exakte weitere Suche setze $F_i=\lfloor is/k\rfloor$ und wähle nur Stufenfolgen

$$
h_0=h_k=0,\quad 0\le h_i\le F_i-i,\quad
h_{i+1}\le h_i+F_{i+1}-F_i-1.
$$

Dann ist $a_i=F_{i+1}-F_i+h_i-h_{i+1}\ge1$ und die Summe teleskopiert zu $s$. Die obere Schranke für $h_i$ folgt aus $S_i\ge i$. Die virtuellen Trefferpositionen sind bekannt. Mindestens 10735 Stufen müssen positiv sein. Weiterhin müssen die Rotationszähler $2^{h_i}C\le C_i<2^{h_i+1}C$ erfüllen.

**Fehlendes Lemma A.** Für jede so verbleibende Stufenfolge mit $C>D$ gibt es einen Teiler $f>1$ von $D$, für den

$$
\sum_{i<k}3^{k-1-i}2^{F_i-h_i}\not\equiv0\pmod f.
$$

Dies ist ein exakt begrenztes Teilbarkeitsziel. Ohne Einschränkung der erlaubten Teiler ist es eine Umformulierung des Restproblems. Ein unabhängiger Fortschritt wäre ein Nachweis bereits an echten Präfixen mit einer vorgegebenen Teilermenge und einer sicheren Obermenge der Restklassen.

**B — OFFEN, keine endliche globale Begrenzung nachgewiesen.** Positive $p,r$ mit $p+r\ge3$ in der Darstellung aus Abschnitt 3, insbesondere $k\ge269872$. Die ursprüngliche Produktbedingung muss erneut geprüft werden. Der Nachbarbruchbereich ist nur eine äußere Hülle. Bei $\gcd(k,s)=1$ und $kK<\ln2$ gilt wieder die mechanische Stufenregel. Im Komplement bleiben die allgemeinen 665er-, Schnitt- und Worttests gültig. Ein gemeinsamer Teiler von $k,s$ beweist keine Wortwiederholung.

**Fehlendes Lemma B, hinreichende Fassung.** Für jeden noch zulässigen Parameterzweig und jedes Minimum erzeuge aus gemeinsamen Masken vollständige Listen, die alle echten Lösungen enthalten. Zeige entweder einen Hall-Verstoß oder für jede verbleibende injektive Wahl eine Kostenuntergrenze

$$
L\ge kD_0-3Nk(\exp(K/k)-1).
$$

Bei fehlender Injektion ist der Zweig sofort leer. Andernfalls folgt der Widerspruch aus striktem Jensen für verschiedene Zustände und $Q\ge L$. Die uniforme Erzeugung solcher Konflikte ist offen. Eine Lockerung ohne gemeinsame zeitliche Kopplung kann zu schwach sein. Eine Liste, die bereits sämtliche echten Kanten und die Rückkehr voraussetzt, würde das Ausgangsproblem lediglich wiederholen.

**Schlussbewertung — OFFEN.** A ist der kleinste Bereich nach der Exponentensiebung. Eine absolut minimale Ausnahmeklasse nach sämtlichen Tests ist nicht nachgewiesen. Die beiden Lemmas wären zusammen hinreichend. Alternativ genügte ein universelles Teilbarkeitsargument für beide Fälle. Der abc-Weg bräuchte zusätzlich eine feste Qualitätslücke und einen separaten Ausschluss aller Ausnahmen. Aus der Länge eines endlichen Tests folgt keine Aussage über den unbeschränkten Zweig.
