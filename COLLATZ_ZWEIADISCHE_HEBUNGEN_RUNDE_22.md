# Runde 22 · Stabilisierung und beliebig lange Pausen

## Quantoren und Grenzwert

Sei $M_k=2^{S_k+1}$ wie im [Klassenbericht](COLLATZ_VERSCHACHTELTE_RESTKLASSEN_RUNDE_22.md). Die Klassen sind geschachtelt und $S_k\ge k$. Sie bestimmen genau ein ungerades Element $\xi$ von $\mathbb Z_2$, explizit
$$
\xi=-\sum_{j\ge0}\frac{2^{S_j}}{3^{j+1}}.
$$
Denn das Abschneiden vor j gleich k ergibt $-B_k/3^k$. Der nächste Summand ist modulo $2^{S_k+1}$ gleich $2^{S_k}$, alle weiteren verschwinden dort. Das reproduziert die geforderte Klasse. Die Reihe konvergiert 2-adisch, da die Summandenbewertungen mindestens j sind. Eine reelle Summation wurde nicht benutzt.

**ÄQUIVALENZ, formal im diskreten Modell geprüft.** Ein positiver ungerader Start existiert genau dann, wenn $m_k$ schließlich konstant ist. Bei Realisierung durch n gilt $m_k=n$ für $M_k>n$. Umgekehrt realisiert der konstante Wert jedes Präfix durch Wahl eines hinreichend späten Index. Monotonie und Ganzzahligkeit liefern die Äquivalenz zwischen Nichtstabilisierung, Unbeschränktheit und unendlich vielen echten Hebungen. [`stableIff` und `jumpsIff`](formal/lean/CollatzFormal/Lifts.lean) prüfen die Realisierung und die Sprungaussage. Das 2-adische Reihenargument erfolgt außerhalb von Lean.

Bei $S_k\le\beta k$ ist $a_0=1$, also kann 1 kein Realisierer sein. Folglich ist
$$
\forall a\in\mathbb N_{>0}^{\mathbb N_0}:\quad
(\forall k,\ S_k\le\beta k)\Longrightarrow
(\forall K\ \exists k\ge K:\ m_{k+1}>m_k)
$$
**exakt äquivalent zur Collatz-Vermutung**, formal geprüft als `lowJumps`. Das entscheidet weder die Wahrheit noch die Falschheit der universellen Hebungshypothese.

## Was Kompaktheit leistet

Die zulässigen Wörter bilden einen endlich verzweigenden Baum, da für jeden Schritt die verbleibende Budgetgrenze endlich ist. Es gibt unendlich lange Äste, etwa nur Einsen. Das König-Lemma liefert ebenfalls einen Ast aus der Existenz beliebiger Tiefen. Für jeden einzelnen Ast liefert die Kompaktheit der 2-adischen Zahlen einen Punkt. Schon beim Einsenwort ist $m_k=2^{k+1}-1$ und $\xi=-1$. Dies widerlegt den Schluss von verträglichen endlichen positiven Lösungen auf einen gemeinsamen positiven Start für diesen Ast.

Eine präzise zusätzliche Voraussetzung wäre ein festes X, sodass in jeder Tiefe mindestens ein zulässiges Wort mit $m_k\le X$ existiert. Unter den endlich vielen möglichen Vertretern käme einer in unbeschränkt vielen Tiefen vor. Sein deterministisches Wort erfüllt dann alle Präfixbedingungen. Umgekehrt liefert jedes Element von E ein solches X. Es fehlt gerade die einheitliche Beschränktheit, wenn man aus endlicher Besetztheit auf Existenz schließen will.

## Gegenkonstruktion zur beschränkten Wartezeit

**WIDERLEGT** ist eine einheitliche obere Grenze für die Anzahl aufeinanderfolgender Nullhebungen über alle niedrigen unendlichen Wörter. Sei L beliebig positiv, $l=2^{2L}$, und verwende l Einsen, L Zweien, danach ausschließlich Einsen. Die Budgetbedingung gilt überall. Der größte Mittelwert ist $(l+2L)/(l+L)\le3/2<\beta$, da $l\ge L$ und $(10/3)^2>8$.

Nach den l Einsen ist der kleinste Vertreter $m_l=2^{l+1}-1$. Wegen $U(x)+1=3(x+1)/2$ auf diesen Schritten ist $y_l=2\cdot3^l-1$. Aus $3^2\equiv1\bmod8$ und wiederholtem Quadrieren folgt $3^{2^{2L}}\equiv1\bmod2^{2L+2}$. Somit ist $y_l\equiv1\bmod2^{2L+1}$. Die nächsten L Exponenten stimmen nach der Klassenformel mit denen der 1 überein. Daher
$$
m_l=m_{l+1}=\dots=m_{l+L}.
$$
Nach dieser Pause erzwingt der unendliche Einsenschwanz wieder unendlich viele echte Hebungen. Sonst müsste ein positiver ungerader Zustand unendlich viele Einsen realisieren, also sein Nachfolger im Sinne von $x+1$ durch jede Zweierpotenz teilbar sein. Das ist unmöglich.

Die Konstruktion liefert beliebig lange Pausen auf jeweils passend gewählten Ästen. Sie liefert keinen Ast mit letzter echter Hebung. Die offene Aussage benötigt nur unendlich viele Hebungen mit möglicherweise unbeschränkten Zwischenzeiten.
