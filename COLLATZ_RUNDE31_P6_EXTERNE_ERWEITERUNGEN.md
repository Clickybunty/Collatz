# Runde 31 · Abstiegsstellen und Komponenten

## Definitionen vor dem Vergleich

[Hercher, JIS 2023, Definitionen 1 und 6](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf) benutzt den halbierten T-Schritt. Zwischen zwei aufeinanderfolgenden T-Minima liegen l ungerade und b gerade Eingänge, $l,b\ge1$. Ein solches Stück ist im eigenen Modell $1^{l-1}(b+1)$. Somit sind die Minima seine Starts. Die Transformation auf das nächste Minimum y ab x ist
$$2^b y+1=(3/2)^l(x+1).$$
Sie folgt durch l Anwendungen der ungeraden T-Regel und anschließende Halbierung. Insbesondere $v_2(x+1)=l$, weil $2^b y+1$ ungerade ist. Im Fall l=1 liegt kein Anstieg im ungeraden Modell vor. Die von Hercher betrachtete Zahl der Minima ist daher $m_T$, nicht durchweg $m_U$. Summation gibt $\sum l=k,\sum b=A-k$. Diese Herleitung nutzt keinen numerischen Rekord.

[Brox 2000](https://matwbn.icm.edu.pl/ksiazki/aa/aa92/aa9229.pdf) und die [positive Lean-Fassung](https://github.com/ericmerle3789/one-obstruction-three-faces-lean/blob/cd92689908fabd161d06ffdb04b43bb83a5894e0/brox2000/Brox2000/Brox_Enonces.lean) zählen ungerade Stellen mit geradem T-Nachfolger, genau $d=m_T$. Nach [Quellen- und Axiomprotokoll der Voruntersuchung](COLLATZ_EXTERNE_LEAN_FORSCHUNG.md) würde die explizite Fassung für positive kleinste Periode bei $k\ge2^{1500}$ die Bedingung $d\ge2\ln k$ liefern. **BEDINGT BEWIESEN als Übertragung**, kein eigener Neubau. Im aktuellen Webabruf waren die beiden älteren PDF-Direktlinks und Alicks Rohdatei nicht erneut zugänglich. Die eigenen Argumente in P2 und hier sind vollständig angegeben. Herchers externe Rechenannahmen, Alicks bedingter 101-Satz und die im Vorbericht dokumentierte offene Eingabe des Google-Projekts werden nicht als Ausschluss verwendet. Für eine Zählgrenze allein wäre der folgende räumliche Schritt weiterhin nötig.

## Exakte räumliche Formel

**MATHEMATISCH BEWIESEN.** Für $D_r=\{1,\ldots,r\}$ mit $1\le r<k$ liste je vorkommender Tiefe a die zyklischen positiven Abstände g aufeinanderfolgender Vorkommen, bei einem einzigen Auftreten k. Dann
$$c(D_r)=\sum_a\max(1,\#\{g\text{ bei a}:g>r\}).$$
Jede zulässige Kante lässt sich entlang ihres gerichteten kurzen Bogens in Nachbarkanten derselben Tiefe zerlegen. Umgekehrt sind alle solchen Nachbarkanten mit Länge bis r vorhanden. Schneidet man den Kreis dieser Vorkommen an allen längeren Lücken, erhält man die Formel, auch bei zwei Vorkommen mit zwei gegenläufigen Bögen. Der Dimensionsgewinn beim Schritt von r auf r+1 ist somit die Anzahl neu geschlossener Lücken, je Tiefe höchstens bis zur letzten Komponente. Das verfeinert eine reine Kantenzählung.

Für die Tiefe 1 im gemischten Wort gibt es $m_U$ Einsenblöcke und ebenso viele Abstiegsblöcke. Jeder einzelne isolierte Abstieg schließt bei r=2 eine Lücke, höchstens $m_U-1$ davon senken den Rang des Lösungsraums. Da höchstens $d-m_U$ Blöcke mehr als einen Abstieg enthalten, sinkt die Dimension mindestens um
$$\min(m_U-1,\max(0,2m_U-d)).$$
Allgemeiner enthalten höchstens $\lfloor d/r\rfloor$ dieser Blöcke mindestens r Abstiege. Damit bleiben bei den Einsen höchstens $\max(1,\lfloor d/r\rfloor)$ Komponenten. Bei nur zwei Tiefen 1 und a gilt die analoge Aussage mit $k-d$ für die andere Farbe. Dies ist ein räumlicher Zusammenhang zwischen den beiden Minima-Zahlen und P1, unabhängig vom externen Größenrekord.

**WIDERLEGT** ist eine mit m allgemein wachsende Zusatzrangforderung für r=2. Die primitiven Wörter $(11222)^{n-1}112222$ haben $G>0$, $m_U=n$, $d=3n+1$ und keine einstellige Lücke zwischen gleichfarbigen Blöcken. Die einmalig längere Zweiergruppe erzwingt Primitivität. Der Beleg betrifft die Wortgeometrie, keine Existenz ganzzahliger Zyklen. Dagegen hat die P5-Familie $c(D_1)=4n$, $c(D_2)=2n+1$. Alle Einsen verbinden sich und die übrigen Positionen bleiben isoliert. Der Gewinn $2n-1$ erreicht die Untergrenze exakt.

**Offen.** Bei wachsendem d kann eine lange Gruppe die meisten Abstiege aufnehmen. Eine Schranke für d allein kontrolliert weder diese Konzentration noch die Kosten der verbleibenden ganzzahligen Richtungen. Die Verteilung der Hercher-Längen l und b zusammen mit den Kapazitäten benachbarter Läufe ist die präzisere Eingabe.
