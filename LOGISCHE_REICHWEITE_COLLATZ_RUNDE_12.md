# Runde 12 – Logische Reichweite des Widerspruchs

[Beweis von J06](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md) · [Prüfung der T3-Modelle](FALSIFIKATION_T3_RUNDE_12.md) · [Katalogaudit](COLLATZ_KATALOG_AUDIT_RUNDE_12.md)

## 1. Gemeinsamer Grundbereich

Betrachtet werden endliche Listen mit ausgezeichneten Extrempositionen, Rangdaten und Kantenetiketten. Alle Listen werden zum Minimum gedreht. Wenn Zahlenwerte verwendet werden, sind sie positive rationale Zahlen. Ganze Zahlen sind darin enthalten. Für Aussagen über eine Schnittmenge werden die Zahlen und Etiketten derselben Liste verwendet. Eine bloße Permutation ohne Zahlen ist nur eine Projektion einer solchen Liste.

* $Z$ besteht aus den echten zusätzlichen primitiven positiven ganzzahligen Collatz-Perioden. Die Etiketten sind ihre exakten Bewertungen.
* $T_{\rm ord}$ bezeichnet die Listen mit der in Runde 11 festgelegten Reihenfolge und den T3-Etiketten. $T_{\rm schw}$ bezeichnet die dortige Belegung mit den zusätzlichen freien ganzzahligen Größen- und Kongruenzforderungen.
* $T_{\rm hin}$ fordert zusätzlich zu $T_{\rm ord}$ die drei affinen Gleichungen vom Minimum zum Maximum. $T_{\rm aff}$ fordert zusätzlich die vier affinen Gleichungen des Rückwegs. Die zusätzlichen freien Ganzzahlklassen von $T_{\rm schw}$ gehören nicht zur Definition von $T_{\rm aff}$.
* $H$ sei die Klasse mit beliebiger Gesamtlänge, in der vom Minimum nach genau drei Schritten mit Etiketten $(1,2,1)$ über echte affine Kanten das Maximum erreicht wird. Damit ist $T_{\rm hin}\subseteq H$.

Schreibe $P(z)$ für $M(z)>2N(z)$, $Q(z)$ für $16M(z)=27N(z)+23$ und $L(z)$ für $N(z)\ge7$.

## 2. Zu prüfende Aussagen

| Aussage | Ergebnis | Begründung |
|---|---|---|
| $\forall z\in Z:\ P(z)$ | **BEWIESEN** | Der Extremwertbericht rekonstruiert J06 bis zum Teilbarkeitswiderspruch. |
| $\forall z\in Z:\ L(z)$ | **BEWIESEN** | Am Minimum ist $a_0=1$, also $N\equiv3\bmod4$. Ein interner Vorgänger liefert $3\nmid N$, mithin $N\equiv7,11\bmod12$. |
| $\forall t\in T_{\rm schw}:\ Q(t)$ | **WIDERLEGT** | Die freie Belegung im T3-Bericht erfüllt $P$ und $L$, also gerade nicht $Q$. |
| $\forall t\in T_{\rm hin}:\ Q(t)$ und $\forall t\in H:\ Q(t)$ | **BEWIESEN** | Elimination der beiden Zwischenwerte. Keine Ganzzahligkeit für diese Rechnung erforderlich. |
| $\forall z\in Z\cap T_{\rm ord}:\ Q(z)$ | **BEWIESEN** | Die Mitgliedschaft in $Z$ erzwingt die in $T_{\rm ord}$ noch fehlenden Kanten. |
| $Z=\varnothing$ | **OFFEN** | Die Prämissen des Hinwegs sind nicht als universell notwendig nachgewiesen. |

## 3. Exakter Schluss

Für jede Liste, auf der die Begriffe definiert sind, gilt
$$
P\land Q\ \Longrightarrow\ 32N<27N+23\ \Longrightarrow\ N<23/5.
$$
Mit $L$ ist das unmöglich. Die Schranke $N\ge7$ stammt in der Anwendung aus $Z$. Sie darf nicht beliebigen rationalen Modellen zugeschrieben werden. Die rationale T3-Lösung erfüllt sogar $P$ und $Q$ zugleich, denn $10613>2\cdot4663$ und $N=4663/1909<23/5$.

Angenommen, $z\in Z\cap H$. Aus $Z$ folgen $P$ und $L$, aus $H$ folgt $Q$. Deshalb
$$
Z\cap H=\varnothing,\qquad
Z\cap T_{\rm hin}=Z\cap T_{\rm aff}=\varnothing.
$$
Da $Z\cap T_{\rm ord}\subseteq T_{\rm hin}$ gilt, folgt außerdem
$$
\boxed{Z\cap T_{\rm ord}=Z\cap T_{\rm schw}=\varnothing.}
$$

Wählt man $T$ in der Aufgabenstellung als $T_{\rm hin}$, gilt die universelle Gleichung auf $T$. Wählt man $T$ als $T_{\rm schw}$, ist sie dort falsch. Der Ausschluss bleibt richtig, weil im Schnitt mit $Z$ die Kanten gelten müssen. Das ist der entscheidende Unterschied der Quantoren. Der umgangssprachliche Ausdruck „nur T3“ bezeichnet eine Reichweitenbegrenzung. Die Rechnung mit dem Hinweg schließt sogar jede Periode in $H$ unabhängig von ihrem restlichen Wort aus.

## 4. Warum daraus kein allgemeiner Zyklenausschluss folgt

Die bewiesene Folgerung lautet $\forall z\in Z:\neg Q(z)$. Für denselben Beweisweg wäre zusätzlich $Z\subseteq\{z:Q(z)\}$ hinreichend. Auch $Z\subseteq H$ oder $Z\subseteq T_{\rm ord}$ würde genügen. Keine derartige Überdeckung ist im geprüften Material bewiesen. Allgemein liefert die affine Verkettung nur $2^{S_d}M=3^dN+B_d$ mit der tatsächlichen Weglänge und den tatsächlichen Exponenten.

Aus $Z\cap H=\varnothing$ folgt $Z=Z\setminus H$, keine Aussage über die Größe dieser Restmenge. Insbesondere wäre nach dem bereits geführten Ausschluss eine universelle Zugehörigkeit zu $H$ logisch selbst äquivalent zu $Z=\varnothing$. Sie ist deshalb weder bewiesen noch durch das Fehlen eines bekannten echten Gegenbeispiels zu widerlegen. Die Annahme eines nichtleeren $Z$ ist eine Arbeitsannahme. Ein mathematischer Beleg für ein Element außerhalb von $H$ wäre bereits ein wirklicher weiterer Zyklus.

**Nicht umkehrbar ohne Zusatzdaten.** $P$ allein ist kein Existenzzeugnis. $Q$ allein beschreibt eine Endpunktrelation. Für eine vorgelegte ganze Liste sind die dazwischenliegenden Kanten gesondert zu prüfen. Die über beiden Modellen richtige Kontraposition $(P\land L)\Rightarrow\neg Q$ entscheidet ausschließlich die Unverträglichkeit der bezeichneten Relationen.
