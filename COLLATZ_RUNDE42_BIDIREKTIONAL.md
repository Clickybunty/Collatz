# P3 · Exakte gemeinsame Überdeckung

## Affine Klassifikation A/B

Für das echte Vorwärtswort u der Länge i sei $2^A y=3^i n+C$. Für w der Länge b sei $2^S y=3^b z+B$. [affine](formal/lean/CollatzFormal/Inverse42.lean) eliminiert y ohne abgeschnittene Differenzen. Schreibe
$$P=2^S3^i,\quad Q=2^A3^b,\quad E=2^S C-2^A B\in\mathbb Z,\qquad Qz=Pn+E.$$
Die Vorwärtsklasse $3^i n+C\equiv2^A\bmod2^{A+1}$ fixiert die tatsächlichen Tiefen einschließlich ungeradem Ende. Der Rückweg verlangt $Pn+E\equiv0\bmod3^b$. Kürze $\gcd(P,3^b)=3^{\min(i,b)}$ nur bei Teilbarkeit von E. Übrig bleibt genau eine Klasse modulo $3^{\max(b-i,0)}$. Beide Klassen sind gemeinsam zu lösen. Für $b=0$ ist z=y.

Positivität bedeutet $Pn>-E$. Verkleinerung gilt exakt unter folgenden Bedingungen.

|Steigung|zusätzlicher Test|
|---|---|
|$P<Q$|$(Q-P)n>E$|
|$P=Q$|$E<0$|
|$P>Q$|$(P-Q)n<-E$|

Im mittleren Fall sind i=b und A=S, aber verschiedene Wörter können verschiedene Offsets haben. Ein echter Gleichsteigungsfall ist $n=7+4096t$ und $z=3+4096t$ für jedes natürliche t. Bei t=0 führen 11234 und 14222 mit jeweils fünf Schritten und Summe elf zur Eins. Durch Verschieben um $2^{12}t$ bleiben beide Tiefenwörter exakt erhalten und die Enden wachsen beide um $2\cdot3^5t$. Also gilt $z=n-4$. Für P>Q sind höchstens endlich viele Starts eines festen Paars möglich.

## Unbeschränkte Familie B

Für $n\equiv79\bmod128$ gilt das Vorwärtswort 1113 mit $64y=81n+65$. Alle vier Enden sind größer als n. Trotzdem mündet $z=(2y-1)/3=(27n+11)/32<n$ mit einer Einserkante ein. Beispiel $n=207,\ z=175$. Hier ist n durch drei teilbar und besitzt keinen eigenen ungeraden Vorgänger.

Die Familie verallgemeinert sich auf $1^{i-1}a$ mit ungeradem $a\ge3$ und $A=i-1+a$ derart, dass $1<3^i/2^A<3/2$. Es gibt unendlich viele i, denn $i\log_2(3/2)$ liegt modulo 2 unendlich oft im offenen Intervall $(0,\log_2(3/2))$ durch irrationale Rotation. Wähle $a-1=2\lfloor i\log_2(3/2)/2\rfloor$. Das letzte Ziel liegt wegen des ungeraden a in Rest 2 modulo 3. Daher ist der kleinere Einser-Vorgänger für alle genügend großen n der binären Klasse verfügbar. Die strikte obere Steigungsgrenze dominiert dann den festen Offset. Sämtliche kürzeren Präfixe steigen. Bei verschiedenen letzten Tiefenpositionen sind die Klassen disjunkt. Der Versuch, diese Einmündungen durch direkten Abstieg am selben Präfix zu ersetzen, scheitert. Eine Wahl mit z in jeder gewünschten Teilprogression folgt daraus nicht.

## Vollständiger Vergleich i,b bis sechs D

[research42.py](research42.py) klassifiziert alle ungeraden $n\ge7000$ nach Rest modulo $2^{10}3^6=746496$. [verify42.py](verify42.py) rechnet mit tatsächlichen Vorwärtsschritten und einer rekursiven Rückwärtssuche unabhängig nach. [Ergebnis](research/round42/families.json).

1. Bis zum ersten Abstieg bleibt jede Quelle mindestens n. Für ein nicht abgestiegenes Präfix der Länge j ist $2^{A_j}\le(3+1/n)^j$. Für $j=1,\ldots,6$ liegt $(3+1/7000)^j$ strikt unter der nächsten Zweierpotenz über $3^j$. Umgekehrt garantiert $2^{A_j}<3^j$ den strikten Anstieg relativ zum Start. Also genügen die 30 Wörter der Länge sechs mit jedem Präfix unter dem Exponentendach. Die größte Summe ist neun.
2. Für einen kleineren positiven z und $y\ge n$ gilt $2^S n\le2^S y<3^bn+B$. Aus positiven Tiefen folgt $B/2^S\le(3/2)^b-1$ durch Summation der geometrischen Reihe. Somit $2^S<3^b n/(n+1-(3/2)^b)$. Das Skript kontrolliert für jedes b bis sechs bei 7000 die nächste Zweierpotenz. Für größere n sinkt diese obere Grenze oder bleibt gleich. Alle Rückwörter sind damit erfasst, auch ohne künstliche Obergrenze für einzelne Exponenten.
3. Das Skript prüft die drei Steigungsfälle für jedes Paar. Für P<Q greifen die strikten Tests ab 7000. Für P>Q scheitert die Verkleinerung schon dort. Bei P=Q fehlt ein negativer kompatibler Offset. Die verbleibenden Klassen hängen nur von n modulo dem genannten Modul ab. Die Prüfung einzelner Vertreter dient zusätzlich der Kontrolle.
4. Die Nachrechnung nimmt einen vollen Modulbereich ab 7001. Beim Rückwärtsschritt ist $(P_a(y)+1)\ge2(y+1)/3$. Sind alle verbleibenden Schritte zu kurz für einen Abstieg, können sämtliche größeren Exponenten dieses Astes entfallen. Kein Wortgenerator aus der ersten Rechnung wird verwendet.

|Erste zutreffende Gruppe in der Testreihenfolge|ungerade Restklassen|
|---|---:|
|Direkter Abstieg bis sechs|326592|
|Zusätzlich rein rückwärts|21440|
|Zusätzlich seitlich|5122|
|Ohne Zeugnis im Fenster|20094|
|Gesamt|373248|

Die zusätzlichen seitlichen Paare (i,b) sind (4,1) mit 1182, (5,4) mit 1182, (6,1) mit 1576 und (6,5) mit 1182 Klassen. Die Zuordnung ist nach erster erfolgreicher Prüfung, keine Aussage über Eindeutigkeit. Von den offenen Klassen liegen je 4131 in den Resten 0,3,6,7 modulo 9 und 3570 in Rest 1. Keine offene Klasse ist als Gegenbeispiel ausgewiesen. Die [Sperre](COLLATZ_RUNDE42_EINMUENDUNGSLEMMA.md) überlebt beliebig vergrößerte feste Fenster.
