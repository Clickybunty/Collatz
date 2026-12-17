# Wissenschaftliche Beratung vor Runde 36

**An Stevan Menicanin und ChatGPT · Grundlage 81a4838ce37a2ffcc40dbd99fea3488637dfbedb**

Ich empfehle, zuerst die Nullklasse algebraisch zu bestimmen und danach zwei Fenster zu verketten. Für 66943 lässt sich aus dem vorhandenen Zertifikat ein kurzer Grund für die Lücke ablesen. Er benötigt nur zwei der fünf Indexgrenzen. Das ist der aussichtsreichste Einstieg in eine verallgemeinerbare Methode. Eine universelle Nichtnullheit folgt daraus bisher nicht.

Diese Beratung wertet die [vorhandenen Listen](research/round35/certificates.json) und [Beweise](formal/lean/CollatzFormal/Capacity.lean) aus. Sie enthält keine neue Wortsuche. [Lemma-Kandidaten, Prioritäten und Auftragsentwurf](COLLATZ_RUNDE36_STRATEGIEVORSCHLAG.md) ergänzen die Stellungnahme.

## P2 · Was bei 66943 die Null verhindert

Für eine Kante der Tiefe a setzen wir $D=2^a$ und $\epsilon=Dy-3x-1$. Im tatsächlichen Umlauf ist jeder Fehler null. Die [randkorrigierte Bilanz](COLLATZ_RUNDE35_V5_TEILBILANZEN.md) ist $D^*=C^*-F=-\sum\epsilon$. Ihre Projektion wird **vor** einer Vorzeichenforderung berechnet. Andernfalls wäre Null zusammen mit Nichtnegativität schon die exakte Rekursion.

| Anker | Tiefen | Stärkste unmittelbar sichtbare Trennung |
|---|---|---|
| 33019 | 2121 | $F_{\min}-C^*_{\max}=120$ bereits bei getrennter Optimierung |
| 73855 | 2112 | getrennte diskrete Summenmengen überlappen, gemeinsam ist $D^*\le-24$ |
| 66943 | 1221 | beide Vorzeichen erreichbar, der nächste Betrag ist 24 |

Beim ersten Wort ist die gemeinsame Schranke sogar $D^*\le-168$. Beim dritten sind die beiden Einzelhälften exakt möglich, aber die dokumentierten exakten Mittelwerte 358681 und 358585 verschieden. Schon der direkte Test erkennt dies. Die wissenschaftliche Frage ist, warum sogar die schwächere, vorzeichenfreie Nullsumme scheitert.

### Zwei verschiedene Gründe für die Zahl 24

Im lokalen Profil gelten $3x+1\equiv2^a\bmod 2^{a+1}$, y ungerade und $y\equiv(-1)^a\bmod3$. Daher ist $\epsilon$ durch $3\cdot2^{a+1}$ teilbar. Für Tiefen 1 und 2 sind das 12 und 24. Bei der Bindungsfolge e,g,g,e ist $D^*=-2(e+g)$ durch 24 teilbar. Die dritte Zweierpotenz kommt hier durch die Wiederholung der flacheren Kante hinzu. Jede beliebige Viererfolge ohne Bindungen liefert diese Begründung nicht.

Allgemein ist für nichtleere Fehlerkomponenten C mit Vielfachheiten $m_C$ und ganzzahligen Momentengewichten $w_i$ ein garantierter Teiler der gewichteten Fehlersumme
$$g=\gcd_C\left(\left|\sum_{i\in C}w_i\right|\operatorname{kgV}_{i\in C}(3\cdot2^{a_i+1})\right).$$
Für die einfache Summe steht $m_C$ statt der Gewichtssumme. Bei lauter verschwindenden Koeffizienten ist das Moment identisch null. Sonst liefert g eine bedingte Mindestweite. Gemeinsame Zustände können sie vergrößern. Ohne die genannten Klassen ist selbst 12 nicht begründet. Bei ganzzahligen Fehlern allein bleibt nur der Betrag mindestens eins für einen Nichtnullwert.

### Kurzes Zertifikat aus zwei inneren Grenzen

Für cost_gaplink bei Index 103 lauten die fünf Werte
$$318719+12a,\quad478073+24b,\quad358561+24c,\quad268927+12d,\quad403385+24f.$$
Die Listenindizes beginnen bei null und enden bei 9,7,5,7,6. Schreibe die vier Fehler in Einheiten von 12 als E,G,H,J. Einsetzen ergibt
$$E=-1+4b-3a,\quad G=2+8c-6b,\quad H=2+4d-6c,\quad J=-1+4f-3d.$$
Aus $E=J$ folgt $a\equiv d\bmod4$, aus $G=H$ folgt $4d=14c-6b$. Mit $t=D^*/24=-(E+G)$ erhält man
$$4t=12a+8b-32c-4\equiv10(c-b)-4\pmod{48}.$$
Die Reduktion benutzt $12a\equiv12d\bmod48$. Nach Division durch zwei und Multiplikation mit dem Inversen 5 modulo 24 folgt
$$\boxed{c-b\equiv10(t+1)\pmod{24}}.$$
Bei $t=0$ wäre $c-b\equiv10\bmod24$. Das Intervall $[-7,5]$ enthält weder −14 noch 10 noch einen anderen Vertreter. **Die verbotene Restphase der Indexdifferenz im begrenzten Fenster erklärt die Null-Lücke.** Das innere Modulo 24 wurde aus der Elimination gewonnen. Die bloße äußere Teilbarkeit von $D^*$ durch 24 würde auch null erlauben.

Die beiden vorhandenen Zeugen $(e,g)=(-12,24)$ und $(180,-192)$ erreichen −24 und 24. Das beweist Schärfe. Die vollständige Menge $24\{-13,-8,-6,-1,1,4,6,13\}$ erfordert zusätzlich die anderen Grenzen. Die Kongruenz allein behauptet keine vollständige Erreichbarkeit. Sie stimmt mit allen 16 gespeicherten Wegen überein.

### Welche Bedingungen tragen wirklich?

* Die Grenzen für a,d,f und die Injektivität werden im Widerspruch nicht benutzt. Die fünf Zahlenintervalle sind ohnehin paarweise disjunkt. Gegenüber dem Lean-Satz gap35 entfällt auch die Schranke für a.
* Ohne $E=J$ liefert $(a,b,c,d,f)=(2,0,0,0,1)$ die Fehler $(-7,2,2,3)$ in Zwölfern. Ohne $G=H$ liefert $(1,0,0,1,0)$ die Fehler $(-4,2,6,-4)$. Beide Summen sind null. Damit sind beide Bindungen im vorzeichenfreien Modell wesentlich.
* Ohne die enge Differenzspanne kann die Phase getroffen werden. Beispielsweise liefert $(27,0,10,35,6)$ auf denselben unbeschränkten Gittergeraden $(-82,82,82,-82)$. Dies ist ein Gegenmodell zur reinen Kongruenzbehauptung ohne Box. Es ist kein V2-Zeuge für das Wort.
* Bei festem Gittermodell bilden die zwei Bindungen, die Forderung $t=0$ unter Bindungen bzw. allgemein $\sum\epsilon=0$ und die zusammengefasste Spanne $-7\le c-b\le5$ einen inklusionsminimalen Konflikt, wenn alle anderen Indexgrenzen entfallen. Beim Weglassen der Summenforderung genügt der Nullindexvektor. Die beiden Bindungsproben verwenden die allgemeine Summenforderung. Minimalität gilt relativ zu dieser Gruppierung.

Damit sind vier Ebenen getrennt. Es gibt keine positive universelle Untergrenze für den Betrag einschließlich Null. Die Wort- und Bindungsstruktur garantiert einen Teiler für Nichtnullwerte. Die konkrete Restphase mit den Grenzen beweist Nichtnullheit. Erreichende Zeugen bestimmen den exakten Abstand. Keine dieser Aussagen beweist einen stets positiven Rückkehrfehler.

## P1 · Welche Randprojektion soll verkettet werden?

Der [Vorschlag aus Runde 35](COLLATZ_RUNDE35_FEHLENDES_LEMMA.md) bleibt sinnvoll mit einer Präzisierung. Unterscheide am gemeinsamen Index j

* X als gemeinsames endliches Stellengitter aus beiden Richtungen,
* P als Randwerte exakter Wege,
* Z als Randwerte injektiver, gebundener Wege mit verschwindendem Teilmoment ohne Vorzeichen,
* Q als Randwerte injektiver, gebundener Wege mit nichtnegativen Fehlern ohne Momentforderung.

Bei gleichen Nebenbedingungen gilt $P\subseteq Z\cap Q$. Die Umkehrung kann verschiedene innere Zeugen verwechseln. Nur auf demselben Weg erzwingen beide Bedingungen Exaktheit. Bei Paaren müssen Rotation, Anker, Tiefen an der Naht, Hüllen und Werte übereinstimmen. Kreuzende Bindungen und innere Kollisionen dürfen bei einer notwendigen Außenprojektion vergessen werden. Ein positiver gemeinsamer Gegenzeuge muss sie einhalten, soweit sie zum behaupteten Vergleich gehören.

**Korrektur meiner früheren Zielsetzung.** Aus disjunkten Z folgen disjunkte P. Gegen eine vollständige exakte Prüfung derselben Vereinigung kann es hier keinen zusätzlichen logischen Ausschluss geben. Ein Gewinn gegenüber beiden isolierten Fenstern ist möglich. Um einen wirklich diskreten Effekt der exakten Projektionen zu zeigen, sollten auch die Hüllen der P überlappen. Das ist eine deutlich strengere zweite Stufe. Bei nur einem exakten Wert je Seite ist sie mit Disjunktheit unmöglich. Ein einzelner Punkt auf nur einer Seite kann dagegen in einer Lücke der anderen Seite liegen.

### Arithmetische Vorprüfung

Ohne Injektivität und weitere Restbedingungen seien die Höhen jeweils Intervalle mit den einfachen gerichteten Klassen aus [V1](COLLATZ_RUNDE35_V1_GRENZEN.md). Für r exakte Schritte links von j und s rechts von j ist die gemeinsame Grundweite $M=3\cdot2^{a_j+1}$. Die linke exakte Endprojektion hat Schritt $M3^r$, die rechte exakte Startprojektion Schritt $M2^{a_{j+1}+\cdots+a_{j+s}}$. Dabei ist die Ausgangstiefe nach dem letzten rechten Schritt bekannt. Die linke Startweite wird mit dem homogenen Faktor des linken Weges multipliziert. Rechts gilt direkt die Startformel. Positive Steigungen schneiden die Parameter jeweils auf ein Intervall.

In der gemeinsamen Koordinate $(x_j-x_{\rm ref})/M$ bleiben koprime Schritte. CRT liefert eine gemeinsame Klasse mit Periode $3^r2^{\sum_{\ell=1}^s a_{j+\ell}}$. Überdeckt der Hüllenschnitt eine volle Periode, ist ein Treffer garantiert. Präzise testet man für die gemeinsame Klasse z modulo m und den Schnitt $[L,U]$ die Bedingung $z+m\lceil(L-z)/m\rceil\le U$. Bei allgemeinen Schritten müssen die Phasen zunächst modulo ihrem ggT übereinstimmen. Für zwei lückenlose Abschnitte desselben Gitters genügt schon Hüllenüberlappung. Auch bei geschachtelten Gittern genügt sie, wenn die gröbere Progression einen Punkt im Schnitt hat. Bei zusätzlichen Ausschlüssen ist die Zahl der CRT-Treffer mit der Zahl möglicher Löcher zu vergleichen.

Ein kleines abstraktes Gegenmodell liefern $\{0,3\}$ und $\{1,5\}$ mit Schritten 3 und 4. Ihre Hüllen überlappen, der erste gemeinsame nichtnegative Vertreter ist 9. Für Z sind mehrere freie Fehlerparameter möglich. Eine dicht gefüllte Progression darf dort erst nach einer Hebungsprüfung vorausgesetzt werden.

**Größe.** Eine Kante je Seite genügt für den elementaren CRT-Test. Zwei gemischte Kanten je Seite erlauben Auslöschung zweier freier Fehler. Drei Kanten erlauben eine wiederholte Tiefe und eine zweite Klasse. Vier je Seite sind minimal für zwei verschiedene, jeweils zweimal vorkommende Komponenten mit zwei gemischten Hälften. Ich würde 1+1 und 2+2 als Kontrollen und 4+4 als Hauptziel wählen. Als Familienziel zuerst eine feste gemeinsame Verschiebung aller neun Listen beweisen. Erst dann Wachstum der Randreserven beanspruchen.

## P3 · Was von der Staubkorn-Hypothese bleibt

Für $x>1$ sind $x-1,(x-1)/(4x),(x-1)/(3x)$ positiv. Die letzten beiden sind proportional. Mit $S_i=\sum_{\ell<i}a_\ell$ ergibt die exakte Rekursion im Zyklus
$$\sum_{i<k}\frac{2^{S_i}(x_i-1)}{4^{i+1}}=N(1-2^{S_k}/4^k).$$
Die rechte Seite ist bei $S_k<2k$ selbst positiv. Das ist verträglich mit $3^k<2^{S_k}<4^k$. Die rationale Schleife $19/5,31/5,49/5$ hat alle drei lokalen Positivitäten und schließt. Jede Begründung allein über reelle Positivität und diese Identitäten muss daher scheitern.

Der neue Hebel ist eine **arithmetische Einschränkung der möglichen Kompensation**. In der Rechnung zu 66943 wirkt die Eins auf die konstanten Terme der vier Fehler und auf die erlaubten Klassen. Ihre Größenordnung erzwingt die Lücke nicht. Bei Änderung des Zuschlags müssen auch die Klassen neu berechnet werden. Eine globale Folgerung verlangt einen Zwang zu einer verfehlten Phase, einer unzureichenden Kapazität oder einem unvereinbaren Verbund.

| Ansatz | Urteil |
|---|---|
| Höhere Primzahlpotenzen und gemeinsame Gitter | bevorzugt, wenn sie einen begrenzten Indexbereich tatsächlich ausschöpfen oder verfehlen |
| Mehrere Momente | wertvoll bei gleichem Zeugen und kleinem Rang. Voller Spaltenrang im Fehlerraum rekonstruiert dort die Exaktheit |
| Additive und logarithmische Bilanz | Auf geschlossenen exakten Wegen folgen beide aus der Rekursion. In einer Relaxation mit denselben Zustandsvariablen können sie verschiedene falsche Zeugen entfernen |
| Blockpotential | nur aussagekräftig mit derselben Randnormierung bei Rückkehr und bewiesener Abnahme über alle zulässigen Übergänge |
| Ganzzahlige Optimierung | sinnvoll nach Kongruenzreduktion. Eine konvexe Relaxation allein erkennt 66943 nicht |
| Weitere positive Normierungen ohne Rückkehrinvarianz | zurückstellen. Auch höhere Momente ohne unabhängige Rang- oder Restinformation liefern zunächst weitere Identitäten |

## P4 · Mehr als zwei Fenster

Sei $R_i\subseteq X_i\times X_{i+1}$ die jeweilige Randrelation. Die boolesche Matrixmultiplikation komponiert über denselben Zwischenwert. Ein geschlossener Weg erfordert einen Diagonaleintrag im Produkt, bei festem Minimum speziell $(N,N)$. Auf einem offenen Pfad genügt Vorwärtspropagation erreichbarer Mengen mit Rückwärtsprüfung. Auf einem Ring muss der Startwert erhalten bleiben.

**Gegenmodell.** Drei Schichten mit jeweils zwei verschieden etikettierten Werten. Zwei Relationen behalten das Bit, die dritte kippt es. Alle Paare sind erfüllbar, sogar jeder Wert hat Unterstützung in beide Richtungen. Das Produkt kippt das Bit und besitzt keinen Fixpunkt. Verschiedene Zahlencodes je Schicht vermeiden innere Wiederholungen. Dies ist ein Relationsmodell, kein Collatz-Wort. Für monotone exakte Abbildungen wäre ein Bit-Tausch unzulässig. Schon die streng steigende partielle Abbildung $u\mapsto u+1$ auf Schichtindizes 0 bis 3 liefert bei drei identischen Übergängen paarweise Wege und keinen geschlossenen, allerdings ohne volle lokale Unterstützung.

Am Schnitt müssen neben dem konkreten Wert die noch aktiven Fehlerkomponenten und gemeinsam benutzten Innenwerte gespeichert werden. Für Injektivität genügt die Menge früherer Werte, die überhaupt noch in zukünftigen Listen vorkommen. Für Ringbindungen ist die Startsignatur mitzuführen. Bei Überlappungen zählt jede Kante in der Bilanz nur einmal. Getrennte Restbilder dürfen verschiedene Zeugen haben. Ein leerer äußerer Automat ist beweiskräftig, ein überlebender Restpfad verlangt eine Hebung.

Ich empfehle dünn besetzte Relationen und dynamische Programmierung für kleine Schnittmengen, ganzzahlige Nebenbedingungen bei vielen Fernbindungen und modulare Automaten als Vorfilter. Ein gewöhnlicher Graphzyklus kann mehrere Perioden durchlaufen und beweist keinen Fixpunkt nach genau einem Wort. Bei vollständigen Zuständen und exakten Kanten über den gesamten Umlauf führt die Methode die deterministische Rekursion erneut aus. Ein struktureller Gewinn verlangt wiederverwendbare Relationen für ganze Phasenklassen oder einen Widerspruch auf einem echten Teilstück mit offenem Rest.
