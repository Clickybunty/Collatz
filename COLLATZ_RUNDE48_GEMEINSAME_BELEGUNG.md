# P1 · Welche Werte wirklich konkurrieren

**Mathematisch hergeleitet.** Wir verwenden [Cycle](formal/lean/CollatzFormal/Definitions.lean), rotieren zum kleinsten Wert N und lesen alle Indizes modulo k. $U(x)=(3x+1)/2^{v_2(3x+1)}$. Es gelten $x_i>1$ ungerade, paarweise verschieden pro Grundperiode, $2^{a_i}x_{i+1}=3x_i+1$, $a_i>0$. Jeder Zielwert ist prim zu drei. Setze $A=\sum a_i$, $K=A\ln2-k\ln3$, $h_i=\lfloor\log_2(x_i/N)\rfloor$, $y_i=x_i/2^{h_i}$ und $\lambda=21/20$. Die virtuellen Treffer V erfüllen $y_i\le\lambda N$, die echten M erfüllen $x_i\le\lambda N$. Es gilt $M\subseteq V$, $r=|V\setminus M|$. Nach R47 ist $E=8k-5A-|M|=c+r$ mit c virtuellen 29ern. Ein zusätzliches c kostet nicht automatisch ein r.

## Vollständige Obermengen

Für festes k genügen alle ganzzahligen $k\le A<2k$ mit $K>0$ und alle positiven Kompositionen. Die Produktformel gibt $N<k/(3K)$. Aus $x_{i+1}+1\le3(x_i+1)/2$ folgt ab Index null $x_i\le(3/2)^i(N+1)-1$ für $0\le i<k$. Das ist eine endliche, grobe Obergrenze. Fixiere N, Wort und soweit nötig Stufen oder bilde Vereinigungen über nicht entschiedene Zweige.

Für i nehme alle ungeraden $x\ge N$ bis zu dieser Grenze, $3\nmid x$, mit passender Schale und Trefferlage, am Minimum nur N. Berechne die letzten p und nächsten f offenen Kanten nach [P5](COLLATZ_RUNDE48_MINDESTABSTAENDE.md). Schneide mit allen tatsächlich nachgewiesenen Intervallen, auch an Zwischenstellen. Prüfe den ältesten Vorgänger auf Dreierfreiheit. Minima und wiederholte Indizes im Weg sind konsistent zu identifizieren. Ohne Identifikation ist die Liste nur größer. Unmögliche Phasenverzweigungen durch die 46/47-Regel und Ersttreffertypen entfernen. Die Menge heißt $A_i$, der niedrige Teil $B_i=A_i\cap[N,\lambda N]$. Auf einem echten Umlauf bezeugt der wirkliche Weg die Mitgliedschaft. Bei fehlender Information stets erweitern. Ein Kandidat darf wegen einer globalen Bilanz nur dann gestrichen werden, wenn jede Fortsetzung scheitert.

## Exakte Schließung

Wähle genau einen Wert pro Zeile. Belege jeden Wert höchstens einmal. Erlaube zwischen i und i+1 nur Paare mit $3x+1=2^{a_i}y$, einschließlich Naht. Produkt, Q und Phasen sind daraus abgeleitete Schnittbedingungen. Gleichwertig kann man binäre Variablen $z_{i,x}$ mit Zeilensumme eins, Spaltensumme höchstens eins und $z_{i,x}\le z_{i+1,U(x)}$ verwenden, mit null für fehlende Ziele und falsche Tiefe. Dann ist jede Lösung ein Cycle. Bei festem Wort entscheidet einfacher die einzige mögliche rationale Anfangszahl $B_k/(2^A-3^k)$ mit anschließender vollständiger Prüfung. Beide Methoden sind pro k vollständig. Weder ergibt eine einheitliche obere Grenze für k noch darf die volle Fixpunktprüfung als lokaler Erfolg ausgegeben werden.

Schon drei Zeilen mit Kandidaten 7 und 11 bestehen sämtliche paarweisen Verschiedenheitsprüfungen, aber keine gemeinsame. Ein getrenntes Kantenbeispiel steht in [P7](COLLATZ_RUNDE48_KANTENDEFEKTE.md). Solche Lockerungen sind keine Zusatzzyklen.
