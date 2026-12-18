# Eine Grenze für Restklassenpotentiale

**A · [noMono](formal/lean/CollatzFormal/Potential41.lean).** Sei $f:\mathbb N\to\mathbb R$ mit $f(Ux)<f(x)$ für ungerade x, sofern x und Ux über M liegen. Für jedes $m>0$ ist f auf den ungeraden $x>M$ mit $m\mid x+1$ weder monoton wachsend noch monoton fallend, auch in der nichtstrikten Bedeutung. Jede höhere Schwelle kann erneut als M gewählt werden.

* Mit $s=m(M+1)$ führt ein Schritt von $4s-1$ nach $6s-1$. Die Werte steigen innerhalb der Klasse, f fällt.
* Schreibe $m=2^eq$ mit ungeradem q. Setze $Q=3^{e+1}q$. Euler liefert $2^h=Qt+1$ mit $t>0$. Wähle $b=2^e(M+1)$, $y+1=2Qb$, $s=ty+2b$, $x+1=2^{e+1}qs$. Beide Enden liegen in der Klasse, $x>y>M$ wegen $s>y$. Nach e Einsern ist $z+1=2\cdot3^eqs$. Da $Qs=2^hy+1$, folgt $3z+1=2^{h+1}y$. Alle Zwischenwerte bleiben über M. Damit $f(y)<f(x)$ trotz $y<x$.

Das schließt insbesondere Polynome und rationale Funktionen je fester Restklasse aus, soweit sie schließlich definiert sind. Ihre Ableitungen haben schließlich festes Vorzeichen oder verschwinden. Variable Modultiefen, Pfadgedächtnis und nur für ganze Blöcke verlangte Abnahmen bleiben möglich. Der Beweis verlangt Abnahme auch auf den konstruierten Pfaden und darf nicht auf eine enger gefilterte Kandidatenklasse übertragen werden.
