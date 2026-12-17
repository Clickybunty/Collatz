# Runde 31 · Trennversuch

## Vor der Suche festgelegter Katalog

1. Positive primitive Tiefenwörter, Schnitt am eindeutigen rationalen Minimum >1. Alle Orientierungen nach den Rotationszählern. G03 separat. Keine Verwendung der Nichtteilbarkeit als Suchfilter.
2. Einzelmodell E je s=1,2. Alle maximalen Läufe mit gemeinsamem ungeradem vorzeichenrichtigem Faktor, exakter Zweierbewertung und jeder Bahnnullsumme. Grenze je Paar ist das Minimum aus rationaler Breite und Lemma B mit HH. Zusätzliche Variante E3 mit Dreierklasse aus dem letzten Eingang. Kopplung K fügt die Dreiecksgleichungen hinzu. K+ fordert auch globale Spanne, richtige Extrema und Injektivität des Potentials. Die Einzelmodelle fordern keine Variablen der anderen Verschiebung. Optional separat Spanne und Ordnung innerhalb der Einzelbahnen prüfen.
3. Stärkere Vergleichsstufen gesondert berichten. Für alle Verschiebungen lokale Laufkosten und M02 einschließlich Zwischenpositionen (segmentWidth mit gemeinsamem Kontext), D03 für jede Anstiegsphase einschließlich der Höhen an beiden Enden, cycleThree, cycleBlocks, Anstiegs- und Abstiegsbudget D06, Hin- und Rückweg K03, Strukturverbote einschließlich min900, früherer Perioden- und Mustergrenzen. Ein einziges Altverbot verhindert die Anerkennung als neuer Gesamtausschluss. Nicht geprüfte Tests gelten nie als bestanden.
4. Suchbeginn bei kleinen k mit kleinstem A und G positiv, danach längere Wörter. Regression 1111212232 außerhalb der Erfolgszählung. Unendliche Familien separat. Die volle affine Rückkehr gehört in keiner Variante zum Kopplungstest.

## Einzelne Wörter

**MATHEMATISCH BEWIESEN.** Bei 12113 sind die Rotationszähler $(287,437,331,503,761)$ und G=13. In E bestehen $(6,-2,4,6,-14)$ und $(4,6,10,-8,-12)$. Für s=2 erzwingen die HH-Intervalle in der ersten und letzten Spalte die Faktoren 1 und −1, die Nullsumme erzwingt die mittlere 10. Das einzige normierte Potential für s=2 ist $(0,2,4,8,14)$. Bei s=1 wäre die zweite Differenz positiv statt negativ. E3 scheitert schon separat, ebenso die vollständige Rangordnung bei s=2.

**Stärkere Trennung.** Bei 11112112113211323 sind sogar in E3 folgende zwei normierten Einzelpotentiale möglich, beide streng in der vollständigen Reihenfolge der Rotationszähler und mit korrekten Extrema.

| s | Potential ab Index 0 |
|---|---|
|1|0,48,120,228,390,368,420,498,488,516,558,402,380,432,510,234,158|
|2|0,12,72,120,234,164,300,402,392,540,546,246,176,336,474,150,74|

Es gilt $W=2900728086/5077565<572$. Bei s=1 hat der erste Lauf $(16,24,36,54)$ nach Rest und HH nur Faktor 3. Bei s=2 hat der Lauf ab 3 mit $(4,6)$ nur $a=5,11$. Die vollständigen Domänen sind über model(...)[3](s,True) in [suche_runde31.py](suche_runde31.py) nachrechenbar. Setze $d=d_4^1$, $d_5^1=4b$, $d_6^1=6b$. Die Dreiecke ergeben $162+d=4a$ und $d+4b=6a$, also $4b=162+2a$. Ungerades b lässt nur $a=5,b=43$ zu. Mit $f=d_7^1$, $(d_6^2,d_7^2)=(4g,6g)$ und $(d_8^1,d_9^1)=(4t,6t)$ folgt $258+f=4g$, $f+4t=6g$, also $4t=258+2g>258$. Das widerspricht $10t=d_8^2\le571$. [seventeenCut](formal/lean/CollatzFormal/Potentials.lean) prüft den ganzzahligen Schluss. Die beiden Einzelpotentiale müssen nur für ihre eigene Verschiebung die Laufintervalle erfüllen. Die volle affine Rekursion und D03 als exakte Klassenbedingung auf einem gemeinsamen N werden hier nicht vorausgesetzt.

**NUMERISCH BESTÄTIGT.** [Exakte Zertifikate](zertifikate_runde31.py) für alle vier Wörter. Die beiden längsten haben ebenfalls streng geordnete Einzelpotentiale mit globaler Spanne und E3. Der Widerspruch folgt bereits durch wiederholte lokale Projektion nach P3. Die erste leere Dreiecksstelle ist 7 bzw. 23 (Nullindex, abhängig von der Prüfreihenfolge). Die optionale [Entdeckung](entdecke_runde31.py) benutzt SciPy ausschließlich für Vorschläge. Der Nachweis arbeitet mit ganzen Zahlen und Brüchen.

| Wort | k | $m_U,m_T,h$ | $\lfloor N\rfloor,\lfloor W\rfloor$ | größte Laufkosten, M02 | G03 Rest |
|---|---:|---|---|---|---:|
|12113|5|2,2,3|22,36|12,18|1|
|11112112113211323|17|4,7,16|41,571|1728,1728|1807902|
|11131112111112111333131113123|29|7,10,28|110,6797|4374,4374|742304529741|
|11212212211211211312222121111221112141133|41|12,19,40|448,7104|2916,1458|193424702324987819|

Die beiden längeren bestehen die lokalen Lauf- und Kontextkosten einschließlich der Zwischenlagen, der 17er scheitert daran. Für alle vier bestehen cycleThree, die offenen Anstiegshöhen $x_i\ge2^{l+1}-1$ und die Endidentität von D03, D06, B04, K03 sowie der Test auf wiederholte Blöcke nach cycleBlocks. Bei letzterem durchläuft man die Schnitte modulo A für jedes Budget bis A bis zur ersten Rückkehr, auch über mehrere Umläufe. Längere Budgets enthalten ein ganzes Wort und können bei Primitivität keine gleichen Blöcke haben. D03 als volle ganzzahlige Bewertung am rationalen Start ist keine bestandene Prüfung. Alle vier scheitern an min900. Weitere Strukturverbote wurden nach diesem entscheidenden Altverbot nicht als bestanden gewertet. Damit kein Gewinn gegenüber dem Gesamtkatalog.

**Regression 1111212232.** Schon s=2 benötigt 88 bei verfügbarer Breite unter 69. Die vier anfänglichen Einsen verlangen mindestens 31 bei $N=87049/6487$. Daher ausdrücklich bereits ausgeschlossen. [Runde 30](pruefe_runde30.py) und das neue Zertifikat prüfen das getrennt.

## Unendliche Trennfamilie für E3

**MATHEMATISCH BEWIESEN.** Für jedes $n\ge301$ verwende
$$w_n=(12113)^{n-1}12115,\quad k=5n,\quad A=8n+2.$$
Die einmalige 5 erzwingt Primitivität. Setze $p=243/256$, $P=287/13$. Der normale Block wirkt als $F(x)=P+p(x-P)$, der letzte als $F(x)/4$. Daher $N=P(1-p^n)/(4-p^n)$. Die Blockstarts wachsen strikt bis zum letzten Block. Die vier inneren Werte ab Start x sind $(3x+1)/2,(9x+5)/8,(27x+23)/16,(81x+85)/32$. Jeder liegt über x, der letzte ist der größte. Deshalb ist v=k−1. Für $1\le j<k$ beträgt der Extremvorsprung $5-a_{j-1}\ge2$, also $h=5n-1$, $m_U=m_T=2n$. Die letzte Gleichung gibt $W=(29N-1)/3$. Aus $p^{301}<1/100$ folgt $5<N<P/4$, somit $36<W<54$.

**Einzelzeugen.** Wiederhole pro Block die Differenzen
$$s=1:\ (6,-10,4,6,-6),\qquad s=2:\ (20,30,10,-24,-36).$$
Die Formeln der inneren Werte und $x_{\rm nächst}\le F(x)$ sichern die Vorzeichen, auch am Schnitt. Die erste Zeile hat am Paar 2,3 den Faktor 1 zu $(4,6)$, sonst einzelne Zweierkoeffizienten 2. Die zweite hat die Faktoren 5,5,−3 zu $(4,6),(2),(8,12)$. Alle Endbewertungen stimmen auch am Sonderblock. Die Eingangsreste je Block sind $(-1,-1,1,-1,-1)$ modulo 3 und geben genau die angegebenen Differenzreste. Beide Summen sind null. Für gerades n trifft jede Zweierbahn jede Blockphase gleich oft, da 5 ungerade ist. Dies sind Zeugen für E3, keine global injektiven Potentiale.

**Kontrolle der HH-Intervalle.** Schreibe $u=\rho^{1/k}$, $\rho=4(256/243)^n$. Es gilt $u<81/80$, denn $(81/80)^{5\cdot301}>4(256/243)^{301}$ und $(81/80)^5>256/243$. Aus $\lfloor jA/k\rfloor>jA/k-1$ folgt $H_{HH}>1/(6(u-1))>40/3$. Für jede obere Position j ist $U_j=2^{A-S_j}/3^{k-j}\ge1024/243$, durch die fünf möglichen nichtleeren Endsuffexe des Sonderblocks und weitere volle Blöcke (gleichwertig die letzte Länge 1 bis 5 und danach je fünf weitere Schritte rückwärts). Für die normalen Endphasen mit zusätzlichen vollen Blöcken multipliziert sich der entsprechende Wert mit $256/243$. Ferner $T_i\le(81/32)p^{\lfloor i/5\rfloor}$. Bei $i\ge11\cdot5$ ist $L_i\le3/2$. Bei i=0,1 gilt das ebenfalls. Damit $H_{HH}(U_j-L_i)>(40/3)(1024/243-3/2)>36$. Für übrige i liegen beide Stellen unter 57, also $U_j\ge(1024/243)(256/243)^{n-12}$ und $L_i\le81/32$. Auch dort reicht das Intervall.

**Kopplung.** Schreibe an den Stellen 2,3 eines Blocks $d^1=(4c,6c)$ mit c positiv ungerade. Aus dem Dreierrest $4c\equiv1$ und $10c=d_2^2<54$ folgt $c=1$. Aber $d_1^1<0$ und $d_1^2=6e>0$ erzwingen $6e=d_1^1+4<4$. Das ist unmöglich. [fiveCut](formal/lean/CollatzFormal/Potentials.lean) prüft diese Reduktion. Weder G03 noch die Injektivität wurden benutzt.

**Verschärfung ohne Dreierklassen.** Selbst in E ist die Kopplung unmöglich. Schreibe pro Block die erste Zeile als $(A,-B,4c,6c,-D)$ mit positiven Größen und die zweite als $(4e,6e,10c,-8f,-12f)$ mit positiven ungeraden c,e,f. Die Dreiecke liefern $B=4c-6e>0$, $A=4c-2e$, $D=6c+8f$ und $A_{\rm nächst}=6c-4f$. Aus $10c<54$ folgt $c=1,3,5$. Die erste Wahl verletzt B>0. Bei c=5 erzwingt $D<54$ schon f=1, also $A_{\rm nächst}=26$, während jeder Block $A\le18$ hat. Es bleibt überall c=3 und somit e=1, A=10. Die letzte Gleichung verlangt f=2, unmöglich. Dieser zweite Beweis nutzt nur die obere Breite, beide Vorzeichenprofile und Laufarithmetik. Die Dreierklasse verkürzt ihn auf ein einzelnes Dreieck.

**Grenze des Ergebnisses.** Schon der leere M02-Kontext für 5n Stellen übersteigt 54, ebenso scheitert min900. Die Familie trennt die beiden Einzelmatrizen von ihrer Kopplung, auch bei unbeschränkten h und m. Eine Familie, die alle älteren Verbote übersteht, bleibt offen. Der Engpass ist eine hinreichend große Breite für die vielen verschiedenen Zustände bei gleichzeitig engen lokalen Faktormengen.
