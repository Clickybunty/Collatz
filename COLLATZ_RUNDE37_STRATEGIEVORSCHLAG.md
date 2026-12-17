# Strategievorschlag für Runde 37 · Welches Gedächtnis braucht der Produktvergleich?

Beratung vor Freigabe. Die [Stellungnahme](FORSCHUNGSBERATUNG_RUNDE_37.md) erläutert Kodierung, Literatur, Blöcke und natürliche Realisierbarkeit. Hier geht es um den Gegenbeleg und den daraus folgenden Prüfauftrag.

## 1 · Aussage M und ihre Reichweite

Gemäß [Runde 36](COLLATZ_RUNDE36_FEHLENDES_LEMMA.md) gelten die [H-Eingaben](COLLATZ_RUNDE36_HYPOTHESE_H.md). Für alle $k\ge2$, primitiven positiven Tiefenwörter w der Länge k mit Summe A und ungeraden $N>1$, $3\nmid N$, gelte
$$3^k<2^A\le(3+1/N)^k,\qquad h=\lfloor k/8\rfloor,\quad L=\lceil\sqrt k\rceil.$$
In Minimumsrotation müssen h exakte Schritte vorwärts und rückwärts am Anker N stimmen, mit den verlangten Tiefen, ganzen ungeraden dreierfreien Zuständen, innen mindestens N+2 und paarweise verschiedenen Randwerten bis auf die Rückkehr. Für h=0 ist beidseits N verankert. Fixiere je Wort die [V2-Listen](COLLATZ_RUNDE35_V2_VERANKERUNG.md) X samt B-Hüllen, Richtungsresten, exakten Endstücken und $X_k=X_0=\{N\}$. Keine Y-Bereinigung. Entferne Wörter mit leerer Liste oder ohne exaktes Paar auf irgendeiner Kante. Die Paare dürfen ihre Zeugen wechseln.

Identifiziere Präfixe bei gleichem k,A,N, gleichen Endstücken, gleicher Position j, gleicher Summe $S_j$, gleichen Eingangs- und Ausgangstiefen und gleichen letzten $\min(j,L)$ Tiefen. Bei k ist der Ausgang wieder $a_0$. Für jedes verbleibende Wort setze
$$I(w)=[\prod_{i<k}(3+1/\max X_i),\ \prod_{i<k}(3+1/\min X_i)].$$
M verlangt für **jede nichtleere Endklasse** E, dass $2^A\notin[\min_{w\in E}\inf I(w),\max_{w\in E}\sup I(w)]$.

Dabei ist das Bildungsverfahren für X gemeinsam, die numerischen Listen gehören zum jeweiligen Wort. Das entspricht der vorgeschlagenen Gegenprobe mit verschiedenen Vergangenheiten. Verlangt man stattdessen als weiteres Gleichheitsfeld identische vollständige X, bestimmt jedes nichtleere $X_i$ bereits $a_i=v_2(3x+1)$ für jedes seiner Elemente. Dann enthält die Klasse nur ein Wort. Diese Einzelwortbehauptung bleibt offen. Ebenso verschieden wäre eine Klassifikation nach der ganzen Folge früherer Signaturen.

## 2 · Gegenbeleg zur Endklassenfassung

Nur der bekannte Engpass aus dem [Schichtprotokoll](research/round36/dynamic.json) wurde nachgeprüft. Setze $k=29,A=46,N=103,h=3,L=6$. Die beiden Zeilen geben Einzeltiefen in Leserichtung an.

~~~text
w−  11211123112121111111211123532
w+  11211123112121111112111123532
~~~

29 ist prim und beide Wörter sind nicht konstant. Der Anfang lautet $103\to155\to233\to175$ mit 112, das Ende $3893\to365\to137\to103$ mit 532. Die sieben verschiedenen Randwerte erfüllen die Randbedingungen. $S_3=4,S_{26}=36$. Nur die Stellen 19 und 20 ab null tauschen 12 gegen 21. $S_{19}=25,S_{21}=28$. Beide enden auf 11123532, haben also dieselben sechs letzten Tiefen 123532 und am Ende denselben Übergang 2 zu 1. Schon an Stelle 26 stimmen die letzten fünf Tiefen überein, aber dort noch keine sechs.

Mit $\tau_j=3^j/2^{S_j},\ \beta=310/309,\ P=175\tau_j/\tau_3,\ R=3893\tau_j/\tau_{26}$ wird für $3<j<26$ das geschlossene Intervall
$$[\lceil\max(105,103\tau_j,P,R/\beta^{26-j})\rceil,\ \lfloor\min(103\tau_j\beta^j,P\beta^{j-3},R)\rfloor]$$
verwendet. Auf allen Listen gelten ungerades x, $2^{a_{j-1}}x\equiv1\bmod3$ und $3x+1\equiv2^{a_j}\bmod 2^{a_j+1}$. Die folgende Tabelle enthält jeweils $\lfloor10^9 z/2^{46}\rfloor$ für die beiden Grenzen z. Das Abrunden erfolgt erst nach dem exakten Produkt.

|Wort|Untergrenze|Obergrenze|Vergleich des ganzen Intervalls|
|---|---:|---:|---|
|w−|999949871|999959945|strikt darunter|
|w+|1000010933|1000022133|strikt darüber|

Alle Kanten haben Unterstützung. Also enthält die Hülle das Ziel strikt im Inneren, selbst wenn weitere Wörter hinzukommen. **M ist in dieser Fassung falsch.** Auch L=8 hilft diesem Paar am Ende nicht. Neun Stellen trennen das Paar. Ob neun für alle Wörter bei 29 genügen, folgt daraus nicht.

### Reproduzierbare lokale Prüfung

Python 3 mit Standardbibliothek. Die ausgegebenen Zeugen sind je Kante die Eingangswerte. Die Ausgangswerte folgen durch exakte Division, deren Restfreiheit bereits der Zweierfilter sichert. Der Code überprüft genau zwei Wörter.

~~~python
from fractions import Fraction as Q
from math import ceil,floor,prod
from itertools import accumulate
for st in ('11211123112121111111211123532','11211123112121111112111123532'):
 w=list(map(int,st)); S=list(accumulate(w,initial=0));k=len(w)
 assert k==29 and S[-1]==46 and S[26]==36
 x=[103]
 for a in w[:3]:
  y,r=divmod(3*x[-1]+1,1<<a); assert not r;x.append(y)
 z=[103]
 for a in w[-1:-4:-1]:
  y,r=divmod((z[-1]<<a)-1,3); assert not r;z.append(y)
 print(st,w[19:21],w[21:],x,z)
 fix=x+z[1:];assert len(set(fix))==7 and min(fix)==103 and all(i%2 and i%3 for i in fix)
 T=[Q(3**j,2**s) for j,s in enumerate(S)];B=Q(310,309)
 assert 1<1/T[-1]<=B**29
 X=[]
 for j in range(k):
  if j<=3:l=r=x[j]
  elif j>=26:l=r=z[29-j]
  else:
   P=T[j]*x[3]/T[3];R=T[j]*z[3]/T[26]
   l=ceil(max(105,103*T[j],P,R/B**(26-j)))
   r=floor(min(103*T[j]*B**j,P*B**(j-3),R))
  G=[s for s in range(l,r+1) if s%2 and (s*2**w[j-1]-1)%3==0 and (3*s+1)%2**(w[j]+1)==2**w[j]]
  assert G
  X.append(G)
 print('sizes',[len(g) for g in X])
 print('witness',[next(a for a in X[j] if (3*a+1)//2**w[j] in X[(j+1)%k]) for j in range(k)])
 for u in (-1,0):
  V=prod(Q(3*g[u]+1,g[u]) for g in X)/2**46
  print(floor(10**9*V))
 print('twofail', [j for j in range(28) if not any((3*a+1)//2**w[j] in X[j+1] and (3*((3*a+1)//2**w[j])+1)//2**w[j+1] in X[(j+2)%k] for a in X[j])])
~~~

### Weshalb H unberührt bleibt

In beiden Fällen sind $X_{16}=\{1067,1079\}$, $X_{17}=\{1607,1619\}$, $X_{18}=\{2399,2411,2423\}$. Bei Tiefe 1 bleibt links nur $1079\to1619$, rechts nur $1607\to2411$. Jede Kante allein besitzt einen Zeugen. Ohne gemeinsamen Mittelwert genügen beide. Bei gemeinsamer Belegung verlangt H auf [16,18] gleiche Fehler und Summe null, also zwei exakte Schritte. Das scheitert bereits auf X und damit auf jeder Teilmenge Y. Der Abschnitt liegt im zulässigen Inneren und hat Länge zwei. Auch der [reine Preis](COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md) genügt je Wort mit $p=0$, $q=1$ links bzw. $q=-1$ rechts, allen $V_s=1$ und den Zeilenmaxima von $((3s+1)/(3s))^q$ als $U_i$. Division des Produkts und Ziels durch $3^{29}$ liefert genau die dortige Normierung.

Damit bleibt der bisherige endliche Befund zu H bis 41 bestehen. Das Beispiel prüft die Zusammenfassung einer Relaxation. Es gibt weder zwei reale Bahnen ab 103 noch ein Gegenmodell zu H. Eine frühere Suche, die beide Wörter vor der Endklasse trennt oder entfernt, kann korrekt entscheiden.

## 3 · Lemmas für die nächste Runde

### M1 · Exakte Mindestlänge für die Endentscheidung

Für jede endliche nichtleere Familie unterstützter Wörter gleicher Länge k mit allen übrigen Endfeldern gleich und Ziel $D=2^A$ gilt folgendes. Enthält ein Einzelintervall D, versagt jede Suffixlänge. Andernfalls markiere jedes Wort mit der Seite seines Intervalls. Ohne gegensätzliches Paar reicht Länge null. Sonst ist die kleinste erfolgreiche Länge
$$L_* = 1+\max_{u,v\text{ auf verschiedenen Seiten}}\operatorname{gemeinsameSuffixlänge}(u,v).$$
Denn genau eine gemischte Klasse überbrückt das Ziel. Das längste Konfliktpaar beweist Notwendigkeit und seine Maximallänge die Hinlänglichkeit. Ein gemeinsamer Suffix der Länge k wäre dasselbe Wort. Die beiden Zeilen oben testen die strikte Eins mehr. Lean über endliche Listen, take auf reverse und Intervallordnung. Das ist eine exakte Speicherdiagnose am Ende. Ein zusätzliches Seitenbit reicht dort bei vorher bewiesener Einzeltrennung. Seine Berechnung während des Aufbaus ist die offene Aufgabe.

### M2 · Schnitt nach zulässigen Restprodukten

Für jeden festen Schnitt mit positivem Ziel D, endlicher Menge von Vorgeschichten p und endlichen Fortsetzungen f seien $I_p=[l_p,u_p]$ und $J_f=[b_f,c_f]$ positive rationale Außenintervalle. Jede echte Vervollständigung müsse durch ein zugelassenes Paar $(p,f)$ mit diesen Faktoren abgedeckt sein. Dann darf p entfallen, falls
$$I_p\cap\bigcup_{f\text{ zugelassen für }p}[D/c_f,D/b_f]=\varnothing.$$
Beweis durch Division. Bei identischen zugelassenen Fortsetzungen können Präfixintervalle vereinigt und überlappende Komponenten verschmolzen werden. Für denselben Entscheidungstest genügt sogar pro p die Menge der f, deren Quotientenintervalle getroffen werden. Gleiche solche Mengen sind für diese Ja-Nein-Frage austauschbar. Für weitere Verzweigung müssen die f einzeln identifizierbar bleiben. Bei Präfixabhängigkeit der Restkosten sind $J_{p,f}$ nötig. Testfall D=10, Präfixpunkte 4 und 6, Restpunkt 2. Die Hülle erfindet 5. Lean über positive rationale Division und Finset, Kostenabschätzung über productDual. Keine Gleichsetzung einer Intervallüberlappung mit einem Weg.

**Adaptive Variante.** Trenne zunächst nach offenen Schnittwerten, noch lebenden Fehlerbindungen und reservierten Werten, die in zukünftigen Listen wieder vorkommen können. Bei variablen Tiefen muss die Menge dieser möglichen Werte alle Fortsetzungen umfassen. Speichere vergessene Kosten als Intervallvereinigung je kompatibler Signatur. Breite und Restphase dienen zur Wahl der nächsten Verfeinerung. Beispielsweise ist bei $u_pc_f<D$ oder $l_pb_f>D$ kein zusätzliches Gedächtnis für das Paar nötig. Andernfalls zuerst an einer Lücke mit einem getroffenen Quotienten verzweigen. Vergleiche L=0, 1, 2, $\lceil\log_2 k\rceil$, $\lceil\sqrt k\rceil$, h und die adaptive Variante. Ein vollständiger Fortsetzungsvektor kann exponentiell sein. Die zentrale zu prüfende Hypothese ist, ob eine kleine Zahl getrennter Komponenten für die tatsächlich erreichbaren Schnittsignaturen genügt.

### M3 · Zwei gleiche Tiefen als sichere Vorprüfung

Für jedes H-Wort mit bestandenen Rändern und zulässiger Abschnittslänge mindestens zwei und jedes $h\le i<i+2\le k-h$ mit $a_i=a_{i+1}$ gilt auf einem Zweierabschnitt mit H-Bindung und Nullsumme zwingend $e_i=e_{i+1}=0$. Sind Bild der ersten und Urbild der zweiten exakten Kante in der mittleren Liste disjunkt, ist H für dieses Wort erfüllt. Beweis wie bei 103. Bei verschiedenen Tiefen können entgegengesetzte Fehler die Summe aufheben. Ohne die Gleichheit genügt algebraisch das Paar (1,−1). Für tatsächliche Zyklen bleibt exakte Komposition immer notwendig. Lean über ganzzahlige lineare Arithmetik, chainCut und die Abschnittsdefinition. Diese lokale Prüfung sollte vor jeder teuren Produktverzweigung stehen.

### M4 · Gemeinsame Hebung mit Kollisionsprüfung

Für jedes positive U-Wort und alle ganzzahligen m, für die der gehobene Start positiv bleibt, gelten die in der Beratung angegebenen $x_j+c_jm$. Bei endlich vielen festen ganzzahligen Intervallen und Resten mit positiven Moduln ist die zulässige Parametermenge leer oder eine Progression in einem Intervall, abzüglich höchstens eines Punktes je gefordertem ungleichen Paar, sofern keine zwei entsprechenden Geraden identisch sind. Identische Geraden bei geforderter Verschiedenheit schließen alles aus. Beweis durch lineare Division, Kürzen mit ggT, allgemeinen CRT und Differenzbildung. Gegenprobe sind einzeln lösbare Forderungen $m\equiv0,1\bmod2$ an denselben Parameter. Bei beweglichen Hüllen müssen die Differenzen neu untersucht werden. Lean über openPath, patternClass, crtStop und modulare Schnitte. Das verbindet die binäre Hebung mit den gemeinsamen Bindungen aus Runde 36.

### M5 · Sprungzertifikat für ganze unendliche Klassen

Für jeden Baum endlicher T-Muster mit positiven möglichen Starts und jede Folge von Schichten $t_i\uparrow\infty$ gelte auf **jedem** überlebenden Zweig für jedes i mindestens ein Sprung des kleinsten Startvertreters zwischen $t_i$ und $t_{i+1}$. Dann realisiert keine positive natürliche Zahl einen unendlichen überlebenden Zweig. Es reicht auch eine zweigabhängige Folge. Beweis durch Unbeschränktheit, Gegenkontrolle bei periodischem 10 mit stabilem Vertreter 1. Unbegrenzt viele Sprünge irgendwo im Baum genügen nicht. Lean über nested, digit, stableIff, jumpsIff nach Übersetzung der Kodierung. Offen ist die Sprungerzwingung aus schwächeren Höhen- und Budgetbedingungen. Für Zyklen müssten alle Wiederholungen eines hypothetischen Zusatzworts im Baum erhalten bleiben, für Wachstum alle relevanten divergierenden Verläufe. Das sind getrennte Vollständigkeitsbeweise.

## 4 · Prioritätenmatrix und Entscheidung

H, M und G bedeuten hoch, mittel und gering. Neuheit bezieht sich auf den Projektbestand. Unabhängigkeit bewertet zusätzliche Einschränkungen gegenüber den bereits verfügbaren Tests. Risiko meint eine versteckte Verwendung des angestrebten Ausschlusses.

|Rang und Ansatz|Tragfähigkeit|Neuheit|Unabhängigkeit|Transfer|Lean-Prüfbarkeit|direkter Ausschluss|Risiko|
|---|---|---|---|---|---|---|---|
|1 M1 und Beleg 29|H|H|M|H|H|G|G|
|2 M3 und Naht 25727|H|M|M|H|H|H|G|
|3 M2 mit Restbudgets|H|H|M|H|H|M|M|
|4 M4 gemeinsame Phase|H|M|M|H|H|M|G|
|5 T-Kodierung und Blocktest|H|G|G|H|H|M|G|
|6 M5 und rekursive Überdeckung|M|M|H|H|M|G|H|
|7 Primstart als Musterfilter|G|G|G|G|H|G|G|

M1 klärt den Defekt vor der nächsten Suche. M3 liefert einen kurzen nachprüfbaren Ausschluss. M2 kann falsche Verbindungen ohne vollständige Wegrekonstruktion vermeiden, seine Kosten sind offen. M4 lohnt sich bei extern gebundenen Parametern. M5 hat die größte Reichweite und die schwerste offene Voraussetzung.

## 5 · Zwölf Antworten an die Projektleitung

1. Die stärkste Verbindung ist der gemeinsame Hebungsparameter in Kombination mit den noch erreichbaren Restprodukten am Schnitt.
2. Falsch sind M in der Endklassenlesart und die Erwartung eines unabhängigen binären Resttests nach ganzzahliger Schließung.
3. Paritätsbijektion, affine Extrapolation, Laufzerlegung und 2-adische Kodierung sind bekannte Grundlagen.
4. Projektintern neu sind das explizite Konfliktpaar, die Untergrenze neun für dieses Paar und die genaue Charakterisierung der terminalen Speicherfrage.
5. Überschätzt werden reine Mustervollständigkeit und die Aussagekraft einer einzelnen konvexen Produkthülle.
6. Unterschätzt wird der Informationsverlust durch wechselnde Kantenzeugen. Zwei Schritte reichen hier zur Korrektur.
7. Eigener Vorschlag ist die rückwärtige Einteilung nach getroffenen Restproduktintervallen mit gemeinsamer Phasenbindung.
8. M1 ist als allgemeiner Teilsatz unmittelbar beweisbar. M2 bietet die beste Aussicht auf eine weiterführende Kompressionsaussage.
9. Zuerst Gegenbeleg und Schnittregel verifizieren, dann die Brücke zu Cover und Cycle schließen, danach adaptive Kompression vergleichen.
10. Mindestziel ist ein Lean-geprüfter Gegenbeleg zur präzisen M-Fassung samt allgemeiner korrekter Ersatzregel und dem kurzen H-Ausschluss beider Wörter.
11. Für Überdeckung fehlen eine korrekte Abstraktion über alle Längen und ein Beweis, dass jede verbleibende Klasse ausscheidet oder sich wohlfundiert reduziert. Eine endliche Tabelle ersetzt beides nicht.
12. Gemeinsamen Nutzen haben die Realisierungskriterien, abgesicherte Mindesthöhen und erzwungene Sprünge. Periodische Rückkehr und unbeschränktes Wachstum verlangen eigene Schlussargumente.

## 6 · Vorgeschlagener Auftrag nach Freigabe

1. M, Einzelwortvariante und Produktvereinigung separat definieren. Die zwei Wörter unabhängig mit ganzzahligen Kreuzprodukten prüfen. Die Listen aus den Hüllen herleiten. Zu jedem Beleg einen absichtlich fehlerhaften Grenzwert als Negativkontrolle testen.
2. M1 bis M3 formalisieren. Die vollständige k=29-Tabelle aus den Randbedingungen abdecken und die Naht 25727 mit den konkreten Daten aus [K4](COLLATZ_RUNDE36_K4_RANDKONFLIKTE.md) bis Cycle führen. Build und transitive Axiome prüfen. Die beiden Einzelwörter ersetzen die Tabellenprüfung nicht.
3. An den vorhandenen Daten bis 41 zuerst echte Einzelintervalle, Vereinigungen und Hüllen vergleichen. Für jede Zusammenfassung nachweisen, welche vollständigen Wege sie enthält. Zahl der Zustände, Komponenten, Kanten, maximalen Bitlängen, Zeit und Zertifikatsgröße getrennt messen. Gegen direkte exakte Fortsetzung und die bisherige dynamische Prüfung vergleichen.
4. Erst danach als Pilot k=42 bis 50 mit allen durch die H-Schranken möglichen A,N und realen Randtests. Vorab beispielsweise je k eine Million Übergänge und 30 Minuten auf einem Kern vereinbaren, beim ersten Limit mit offenem Restprotokoll stoppen. Ein Einzelwort mit Ziel im Intervall ist zuerst gegen M3, dann gegen Injektivität, K6 und sämtliche H-Abschnitte zu prüfen. Erfolgloses Finden eines Preises beweist keine Preisverträglichkeit.
5. M4 auf tatsächlich verbleibende Schnittparameter anwenden. Für M5 eine präzise Teilklasse mit erzwungenen Sprüngen oder einen stabilen Gegenast angeben. Falls die adaptive Darstellung vollständige Wörter speichert, diese Kosten ausweisen. Keine Behauptung einer allgemeinen Überdeckung ohne Beweis über sämtliche k.

Diese Schritte sind ein Vorschlag. Die Vorprüfung beschränkte sich auf die kleinen Musterkontrollen und den bekannten Fall 29. Es wurden keine Lean-Module geändert.
