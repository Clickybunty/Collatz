# Überdeckungshypothese H

**Status.** Die hinreichende Implikation ist bewiesen. Zwei unabhängige ganzzahlige bzw. rationale Prüfungen bestätigen H für $2\le k\le41$. H in voller Allgemeinheit bleibt offen. Es wurde kein Gegenmodell gefunden.

## Aussage mit Quantoren

Wie im [Strategievorschlag](COLLATZ_RUNDE36_STRATEGIEVORSCHLAG.md) sei für jedes $k\ge2$, jedes primitive Tiefenwort $a\in\mathbb N_{>0}^k$ und jedes ungerade $N>1$ mit $3\nmid N$
$$3^k<2^A\le(3+1/N)^k,\qquad A=\sum_{i<k}a_i,\qquad h=\lfloor k/8\rfloor.$$
In der Minimumsrotation prüfe h exakte Schritte von N vorwärts und h von N rückwärts. Scheitern geforderte Tiefen, Ganzzahligkeit, Parität, Dreierfreiheit, Mindesthöhe $N+2$ an inneren Stellen oder gemeinsame Verschiedenheit, ist das Wort an diesem N erledigt. Sonst bilde die endlichen Listen X nach [V2](COLLATZ_RUNDE35_V2_VERANKERUNG.md) samt alten B-Höhen und den gerichteten Ein- und Ausgangsklassen, mit den exakten Endstellen als Singletons und $X_k=X_0=\{N\}$. Für h=0 sind beide Anker N.

Für jede innere Stelle j entferne aus $X_j$ alle y, für die nach Fixierung $x_j=y$ keine injektive Zuordnung der k Stellen existiert oder ein [K6-Zertifikat](COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md) mit beliebigen ganzen p,q und rationalem $B>1$ existiert. Das ergibt $Y_j$. Das wiederholte Ende k zählt nicht mit. Setze $Y_0=Y_k=\{N\}$. Fixierungen beziehen sich jeweils auf die ursprünglichen Listen.

**H behauptet** für alle obigen Daten mit bestandenen Endtests, dass mindestens eine Liste Y leer ist oder ein zusammenhängender Abschnitt $[u,v]\subseteq[h,k-h]$ mit
$$1\le v-u\le\min(\lceil\sqrt k\rceil,k-2h-1)$$
existiert, auf dem es keine injektive Belegung aus Y mit verschwindenden Teilbilanzen auf den folgenden Blöcken gibt. Zerlege ab u in Viererblöcke und höchstens einen kürzeren Schlussblock. Gleiche Tiefen bis Abstand drei innerhalb des Abschnitts haben gleiche Fehler, auch über Blockgrenzen. Vorzeichen werden nicht verlangt.

## Warum H genügt

In einem kleinsten positiven Zusatzumlauf sind die ungeraden Werte verschieden. Wähle eine Minimumsposition und rotiere. Ein Vielfaches von drei kann kein Nachfolger sein. Aus der Rekursion und der positiven Eins folgt die strikte untere Produktgrenze, aus $x_i\ge N$ die obere. Wäre das Tiefenwort periodisch mit echter kürzerer Periode, dann lieferte dieselbe affine Umlauffunktion ab zwei Positionen jeweils einen Fixpunkt. Ihre Steigung ist kleiner eins, ihr Fixpunkt eindeutig. Das widerspricht der Verschiedenheit.

Die tatsächlichen Werte bestehen die Endtests, gehören zu den Listen und bezeugen bei jeder einzelnen Fixierung Injektivität. Das Preislemma und beide Budgetgleichungen schließen ein strikt trennendes Zertifikat bei diesen Werten aus. Alle tatsächlichen Fehler sind null, daher gelten sämtliche Teilbilanzen und Bindungen. Jeder zugelassene Abschnitt hat Länge kleiner k, er enthält nie 0 und k zugleich. Das gilt auch bei h=0 und einem Abschnitt bis k. Seine Werte sind somit injektiv. Dies widerspricht beiden Alternativen von H. Für k=1 ergibt $(2^a-3)N=1$ nur N=1 und a=2. Die beschleunigte ungerade Bahn erfasst jeden positiven Umlauf, da reine Halbierung nicht schließen kann. Unbeschränkte Bahnen bleiben außerhalb dieser Aussage.

[Lean](formal/lean/CollatzFormal/Cover36.lean) beweist die Implikation ab einer abstrakteren Voraussetzung Cover. Sie erlaubt beliebige Y, sofern jede gemeinsame injektive Listenwahl mit beiden globalen Gleichheiten erhalten bleibt. Die Preisregel zeigt mathematisch, dass H diese Voraussetzung impliziert. Wenn die Endtests scheitern, gibt es keine solche Wahl und man darf alle Y leeren. Bei Erfolg liefert die Eindeutigkeit der Randrekursion dieselben Singletons. Die Übersetzung der vollständig quantifizierten konkreten Preissuche in Cover ist nicht in Lean automatisiert.

## Ein endlicher Überdeckungssatz

Es genügt für eine Widerlegung von H, dass alle erlaubten Abschnitte eigene Zeugen haben, nicht unbedingt dieselbe Gesamtbelegung. Insbesondere braucht **jede einzelne Kante** einen exakten lokalen Zeugen, denn ihre einzige Teilbilanz hat Länge eins. An den exakten Enden ist dies ohnehin verlangt. Für jede nichtleere Gesamtbox ist ferner notwendig
$$\prod_i(3u_i+1)\le2^A\prod_i u_i,\qquad \prod_i(3l_i+1)\ge2^A\prod_i l_i,$$
wobei $l_i=\min X_i,\ u_i=\max X_i$. Sonst entfernt ein reiner Produktpreis mit q gleich 1 oder −1 sämtliche inneren Werte. Diese Ungleichungen bleiben bei äußeren Obermengen notwendig. Hier dürfen an jeder Stelle sogar andere Extremalwerte verwendet werden.

Für $2\le k\le41$ sind schon diese schwächeren Anforderungen gemeinsam unmöglich. Die Prüfung umfasst auch nichtprimitive Wörter. Weder ein vollständiger Mitteloffset noch alle Kanten auf derselben Belegung werden verlangt.

1. Das Minimum und die erste unterstützte Kante erfordern $a_0=1$, also $N\equiv3\bmod4$, da ab Tiefe zwei der Nachfolger kleiner wäre. Mit Dreierfreiheit ist $N\ge7$. Alle $A<2k$ mit $3^k<2^A$ werden durchlaufen, alle N bis zur exakten monotonen Grenze $2^A N^k\le(3N+1)^k$. Für die erste Implementierung genügt auch die gröbere obere A-Grenze aus N≥5. Es ergeben sich 471 Tripel $(k,A,N)$ vor der Vorwärtsprüfung.
2. [Dynamische Prüfung](dynamik_runde36.py) bildet Schichten nach j, Tiefensumme, lokaler Tiefe und aktueller Gitterliste. Der exakte Anfang bis h wird fixiert. Ab h zunächst nur die vom Vorderanker abgeleitete Höhe. Jede mögliche nächste Tiefe bis zum Restbudget wird einbezogen. Für einen Übergang müssen die Progressionen $3X+1$ und $2^aY$ einen gemeinsamen Wert besitzen. Der CRT-Test ist exakt. Eine Stelle darf beim Eintreffen einen anderen Zeugen verwenden als beim Verlassen. Das ist eine sichere Relaxation.
3. Pro Schlüssel reichen kleinstes und größtes bisheriges Produkt von $(3x+1)/x$. Die Multiplikation mit dem nächsten positiven Extremum erhält die Ordnung. Durch Zusammenfassung können Lücken verloren gehen, niemals echte Wege. Über alle Schichten entstehen 104219 Zustände mit Mehrfachzählung über getrennte Eingaben. Nur sechs Ankerfälle bleiben nach der ersten Preisprüfung.
4. Vom Ziel N aus die letzten h Schritte exakt invertieren. Eine mögliche Suffixbelegung liefert die zweite Ankerhöhe. Für jeden Suffixfall wird die dynamische Rechnung auf den verengten Listen erneut ausgewertet. Für die letzte offene Produkthülle trenne rückwärts nach Vorgängerschlüssel, solange das verbleibende Produktintervall $2^A$ noch umfasst. Vier weitere Teilzustände genügen, keine vollständige Wahl bleibt. Beim Teilen werden nur Produktgrenzen mitgenommen. Die lokale Einzelschrittbedingung wird nicht zu einer exakten Gesamtbahn verschärft.

| k | nach erster Produkthülle verbleibende N | Suffixvarianten | nach V2 |
|---|---|---:|---|
|29|103|2|eine zusammengefasste Hülle|
|34|31,47|4|keine|
|41|167,223,251|41|keine|

Bei 29 gilt $A=46$, $q=26$, $S_q=36$, $x_q=3893$ für den verbleibenden Fall. [Schichtprotokoll](research/round36/dynamic.json). Die Zusammenfassung verschiedener Vergangenheiten war hier zu grob.

Der [unabhängige Prüfer](pruefe_h36.py) importiert keine Projektmodule. Er bestimmt die Übergänge durch die Zweierklasse des Folgewerts, invertiert 3 modulo der zusammengefassten Zweierpotenz und ergänzt erst dann den Dreierrest. Er rechnet mit rationalen Produkten, bewahrt eingehende Kanten und verzweigt bei der Rückwärtsprüfung unmittelbar über die noch offenen Produktintervalle. Alle 471 Eingaben wurden geprüft, 1236045 Rückwärtszweige nach den lokalen Filtern, kein Restfall. Kein Ergebnis für diese Längen wird aus einem abgebrochenen Tiefensuchlauf gefolgert.

## Belastungsproben außerhalb des bewiesenen Bereichs

Die ersten [schwachen](research/round36/H.json) und [verankerten](research/round36/anchors.json) Tiefensuchen liefen teilweise an die Grenze von 300000 Knoten. Die dynamische Prüfung ersetzt sie bis 41. Für 42 bis 306 wurde zusätzlich nur die erste notwendige Vorwärtsbedingung erfasst. Bei 306 bleiben von 16710 möglichen Anker-Summen-Paaren noch 114 nach 38 Schritten. Diese sind keine Zeugen für H oder gegen H. Die 306er-Nahtbeispiele benutzen andere h und verfehlen bereits die 38 Schritte. Ihre ersten Fehler lagen nach 22 oder 28 Schritten.

Breite Innenlagen, Lücken zwischen Wiederholungen und verschiedene lokale Zeugen sind in der endlichen Graphprüfung zugelassen. Die obere Abschnittslänge wird dort nur über die Zulässigkeit von Länge eins genutzt. Für die [wachsenden Vergleichsfamilien](COLLATZ_RUNDE36_K7_TRANSFER.md) ist die Prüflänge unabhängig von k und das Produkt zu klein. Somit ist weder eine asymptotische Überdeckung noch ein Gegenmodell gewonnen. Für größere k müsste ein Gegenmodell selbst nach beidseitiger Verengung und differenzierter Produktprüfung erhalten bleiben und anschließend die vollständige Preis- und Abschnittsprüfung bestehen. Ein bloßes Überlappen zweier Extremwerte beweist das nicht. Es gibt keinen Anlass, H wegen eines vermeintlichen Gegenmodells durch H2 zu ersetzen.
