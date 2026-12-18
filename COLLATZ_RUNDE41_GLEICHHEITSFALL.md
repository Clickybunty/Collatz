# L2 · Exakte Schließung

Ist $\ell=k$, sind alle echten Anfangsstücke expansiv. Jeder positive rationale Fixpunkt steht damit am strikten Minimum dieser Rotation. Die Bedingung $B_k=D_kN$ bleibt auch nach Ausschluss jedes positiven Überschusses zu prüfen.

## Gemeinsame Ränder

Für $h=\lfloor k/8\rfloor$ setze das Wort aus u,v,w mit Randlängen h zusammen. Da $k>10\,\mathrm{bit}(N)$ gilt $h\ge\mathrm{bit}(N)$. Die vordere Klasse modulo $2^{A(u)+1}$ enthält höchstens einen so kleinen Start. Hinten ist $2^{A(w)}N\equiv B(w)\pmod{3^h}$ notwendig. Verlange denselben N, exakte Rückwärtsschritte, Dreierfreiheit einschließlich des hinteren Ankers, verschiedene Innenwerte über N und alle Präfixgrenzen. Für v mit Länge L und Tiefe S, vorderem Eintritt x und hinterem Austritt y gilt

$$B(uvw)=3^{L+h}B(u)+3^h2^{A(u)}B(v)+2^{A(u)+S}B(w),\qquad B(v)=2^S y-3^L x.$$

Einsetzen von $2^{A(u)}x=3^hN+B(u)$ und $3^h y=2^{A(w)}N-B(w)$ zeigt, dass die Division zur Isolierung von B(v) bereits aufgeht. Diese kleine Teilbarkeit liefert keinen neuen Test. Fehlende Offsets innerhalb des Intervalls können dagegen eine ganze Gruppe entfernen.

## Diskrete Lücke B

Bei u Einsen und v Zweien im Mittelstück (hier bezeichnen u und v Anzahlen, beide positiv) minimiert $1^u2^v$ den Offset, die umgekehrte Reihenfolge maximiert ihn. Ein Tausch 12 nach 21 kostet $2\cdot 2^p3^s$ bei vorheriger Tiefe p und s nachfolgenden Schritten, denn die lokalen Offsets sind 5 und 7. Jede andere Reihenfolge ist vom Minimum aus durch solche Tausche erreichbar, durch umgekehrtes Sortieren. Der erste kostet zwingend $J=2^u3^{v-1}$. Das offene Intervall $(B_{\min},B_{\min}+J)$ ist leer. Spätere Änderungen können diesen Betrag nicht kompensieren. Zusätzliche Präfix- oder Restbedingungen können die Lücke nur vergrößern.

**Unbeschränkte Kontrolle mit Teilrändern.** Setze $u=v=m\ge4$, $b=\lfloor m/4\rfloor$, $T=B_{\min}+6^{b+1}$. Es gilt $b+1<m$ und $b+1\le m-1$, also liegt T strikt in der Lücke. Wähle beliebig große ungerade dreierfreie x mit $3^{2m}x+T\equiv2^{3m}\pmod{2^{3m+1}}$. Dann ist $y=(3^{2m}x+T)/2^{3m}$ ungerade ganz und dreierfrei. Modulo $2^{b+1}$ bleibt die Gleichung des Minimalworts erhalten, also beginnen b echte Einser (nach Herauslösen des Anfangsoffsets bleibt ein ungerader Quotient). Modulo $3^{b+1}$ bleiben b inverse Zweier einschließlich dreierfreiem Anker erhalten. Die Stücke sind für große x disjunkt, denn $y/x\to(9/8)^m>(3/2)^b$ und die inversen Zweier steigen. [Kontrollen](controls41.py) für m=4 bis 200. Dies ist ein Satz über Mittelstücke mit wachsenden exakten Teilrändern. Ein gemeinsames äußeres Zyklusminimum mit vollständigen H2-Rändern wird dadurch nicht erzeugt.

## Tatsächliche Randkollision D

[7279](research/round39/collision.json) hat k=306, A=485, h=38 und beim vorgeschlagenen Wort tatsächlich ersten Schnitt 306. Die Anker sind 17063 und 13340496662713. Bei 125 Einsen und 105 Zweien liegt das Ziel strikt zwischen den Extremen, außerhalb der ersten offenen Lücke. Das sortierte Wort verlangt schon an Stelle drei fälschlich Tiefe eins. Die wahren ersten acht Tiefen lauten 1,1,2,1,2,1,2,3. Dies entfernt jede Anordnung mit diesem Alphabet. Die echte Bahn ab 7279 fällt am Schnitt 48 auf 961. Wort und Bahn sind zu trennen.

R39.run12 begrenzt Wiederholungen ab dem Minimum durch $30r<k$. Die [Blockteilbarkeit aus Runde 28](COLLATZ_RUNDE28_P3_TEILBARKEIT.md) nutzt Gleichheit ganzer Teilwörter. Die Sortierlücke verlangt keine Wiederholung, die [Fensterzählung](COLLATZ_RUNDE41_KOMPENSATION.md) erzwingt sie bei zu wenigen Defekten. Eine unbeschränkte Familie mit sämtlichen gemeinsamen äußeren Rändern und nachgewiesen innerem Ziel in der Sortierlücke bleibt offen.
