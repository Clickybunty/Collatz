# Runde 29 · Gemeinsame Stücke und Schnittgraph

Es gelten die [P1-Konventionen](COLLATZ_RUNDE29_P1_E08.md).

## Was aus Neutralität folgt

**MATHEMATISCH BEWIESEN.** Setze $m=h+z\ge1$. Die m zyklischen Abstände aufeinanderfolgender nichtneutraler Stellen summieren sich zu k. Der größte ist mindestens $\lceil k/m\rceil$. Im Inneren liegen daher mindestens $\lceil k/m\rceil-1$ Einsen und man erhält an zwei verschiedenen Stellen ein gemeinsames Wort der Länge
$$L=\max(0,\lceil k/m\rceil-2).$$
Bei L=0 ist dies das leere Wort. Für jedes solche Stück mit Summe S gilt gleichzeitig
$$2\max(2^S,3^L)\le M-N.$$
Die beiden Teile folgen aus dem Start- und Endabstand in P1. Die Länge ist höchstens $\lfloor\log_3((M-N)/2)\rfloor$ und die Summe höchstens $\lfloor\log_2((M-N)/2)\rfloor$. Wenn S die lokale Kontraktion $2^S>3^L$ liefert, ist der erste Test strenger. Aus den Zwischenabständen folgt sogar
$$2\max_{0\le i\le L} 3^i 2^{S-S_i}\le M-N,$$
wobei $S_i$ die Präfixsumme des gemeinsamen Stücks ist. Denn der Startabstand wird bis i mit $3^i/2^{S_i}$ multipliziert. Das Maximum kann im Inneren liegen, etwa bei 12 mit Faktoren 8,12,9. Dadurch wird der Test für neutrale Abschnitte wortabhängig schärfer.

**Rückprüfung P1.** Für eine vorgegebene obere Breite W verbietet jeder Index i mit $2\cdot3^i2^{S-S_i}>W$ den ganzen neutralen Lauf. Im Zweitrefferzweig mit $k\ge100$ liefert [P2](COLLATZ_RUNDE29_P2_HOEHEN.md) $m\le5$, also $L\ge\lceil k/5\rceil-2$. Der Endtest reproduziert die Längenschranke. Ohne Zusatzinformation über die Reihenfolge ist kein größerer Faktor garantiert, wie lauter Einsen zeigen.

## Disjunktheit und Überdeckung

**BEDINGT BEWIESEN.** Für die beiden Starts im Vorwärtsabstand $0<t<k$ bleiben auf dem Kreis zwei disjunkte identische Kanten der Länge $l=\min(L,t,k-t)$, sofern $l>0$. Hier meint disjunkt die Schritte, gemeinsame Randpunkte sind erlaubt. Bei Überlappung hat das längere Stück den entsprechenden kleineren Abstand als Wortperiode, weil die überlappenden Buchstaben übereinstimmen. Das erzwingt keine Periode des gesamten Wortes.

Schneide am ersten Start auf und verwende die Positionen 0 bis k mit k als Kopie von 0. Jede Kante $i\to j$ mit $i<j$ trägt die Summe H, $P=2^H$, $Q=3^{j-i}$ und den affinen Offset B des tatsächlichen Teilworts, also $Px_j=Qx_i+B$ in dieser Rotation. Erzwinge die Kanten $[0,l]$ und $[t,t+l]$. Vollständigkeit ist genau Erreichbarkeit von t ab l und k ab $t+l$ in den beiden Restintervallen. Leere Intervalle gelten als erreicht. Dies folgt durch Zerlegen und Verketten der gerichteten Pfade.

* Bei festem H muss H die Gesamtsumme teilen. Jedes Vielfache bis A muss als tatsächliche Präfixsumme vorkommen, die geforderten Kanten müssen zwischen aufeinanderfolgenden Vielfachen liegen und jede Pfadkante muss $Q<P$ erfüllen. Diese Bedingungen sind zusammen hinreichend und notwendig, da positive Tiefen den Folgeschnitt eindeutig machen. Rotiere den Pfad zum kleinsten Randwert und wiederhole den ersten Start nach dem letzten Block. Die Randindizes vor dem Schluss sind verschieden modulo k. Mit maximaler Länge d gilt $3^d<2^H$. Damit sind alle Voraussetzungen von [cycleBlocks](formal/lean/CollatzFormal/OffsetMass.lean) erfüllt (Lean-Parameter H−1 und d−1). Die beiden identischen Wörter widersprechen der Injektivität.
* Bei variablen Summen ist bereits die Existenz einer rein kontrahierenden Ergänzung exakt entscheidbar. Beide erzwungenen Kanten und jede nichtleere Restlücke müssen als Ganzes kontrahieren. Notwendigkeit folgt durch Multiplikation der Faktoren Q/P, Hinreichendheit durch eine Kante je Lücke. Für diesen Pfad oder eine feinere kontrahierende Unterteilung teste zusätzlich $\sum_{w\in\mathcal D} B(w)/P(w)\le2\min P$ mit den verschiedenen verwendeten Wörtern. Dann schließt der [variable Kostensatz](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md) eine ganzzahlige Wiederholung aus. Ein Fehlschlag für den gröbsten Pfad entscheidet die Kosten feinerer Pfade nicht.

**WIDERLEGT auf Wortebene.** Wiederholung allein impliziert keine solche Überdeckung. Im primitiven Wort 12212 mit $2^8>3^5$ liegen die beiden Stücke 12 disjunkt. Sie expandieren ($9>8$) und ihre Summe 3 teilt 8 nicht. Auch zwei gleiche kontrahierende Einzelstücke genügen nicht generell. In 1123 sind die beiden Einsen zwar gleich, aber expandierend. Für ein kontrahierendes Beispiel wähle 1222 mit zwei vorgegebenen Zweien. Deren Summe je Block ist 2 und die Gesamtsumme 7 ist ungerade. Das widerlegt den automatischen Schluss auf gleiche Summen. Für variable Summen lassen etwa die Zweien in 2123 die einzelne Eins als expandierende Lücke. Dies sind kombinatorische Gegenproben, keine behaupteten ganzzahligen Umläufe.

**OFFEN.** Es fehlt eine Garantie für eine geeignete Wahl der gemeinsamen Kanten samt Restpfaden und Kosten bei beliebigem Profil. Die geometrische Zwischenabstandsschranke braucht diese Überdeckung nicht.
