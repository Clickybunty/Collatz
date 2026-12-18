# P2 · Inverse Familien und wiederholte Vorgänger

Für ungerades positives y und $a\ge1$ gilt $P_a(y)=(2^ay-1)/3$. [parents](formal/lean/CollatzFormal/Synthesis42.lean) prüft in Lean die Äquivalenz der Existenz eines ungeraden Vorgängers exakter Tiefe a mit $2^ay\equiv1\bmod3$. Bei $3\mid y$ gibt es keinen, bei Rest eins alle positiven geraden und bei Rest zwei alle positiven ungeraden Tiefen. Der Quotient ist positiv und ungerade, der verbleibende Faktor y ist ungerade. Die Tiefe ist damit exakt. Größer als eine zulässige Tiefe um zwei liefert $4P_a(y)+1$, mit demselben U-Bild (sibling).

Sei $a_0$ minimal und $p_j=P_{a_0+2j}(y)$. Dann
$$p_j=4^jp_0+(4^j-1)/3,\quad p_{j+h}-p_j=2^{a_0+2j}y(4^h-1)/3.$$
Die Minimalabstände innerhalb dieser Liste sind durch h=1 gegeben. Bei y=7 entstehen 9,37,149,597,2389. Jedes dritte Glied ist durch drei teilbar und beendet den U-Ast. Verdopplungen bleiben klassische Vorgänger.

## Restklassen B

* $3^r\mid p_j$ genau bei $2^{a_0+2j}y\equiv1\bmod3^{r+1}$. Die Differenzformel gibt genau eine Periode $3^r$ mit allen Resten. Für $3\nmid h$ ist $(4^h-1)/3\equiv h\bmod3$. Beim Kubieren erhöht sich die Dreierbewertung um eins, da $v_3(u^2+u+1)=1$ für $u\equiv1\bmod3$.
* Modulo $2^r$ gilt ab $a_0+2j\ge r$ der konstante Rest $-3^{-1}$. Frühere Glieder direkt aus der Formel.
* Bei Primzahlen $p\ge5$ hat die Liste modulo $p^r$ die Periode der 4 modulo $p^{\max(0,r-v_p(y))}$, vereinbart eins für Modul eins. Eine geforderte Klasse wird genau bei lösbarer Gleichung $2^{a_0}y4^j\equiv3z+1\bmod p^r$ getroffen. Bei mehreren Potenzen müssen alle Indexklassen j nach dem verallgemeinerten CRT verträglich sein. Getrennte Treffer genügen nicht.

## Beliebige Wörter A/B

Für w in **Vorwärtsordnung** mit b positiven Tiefen, Summe S und $B_{j+1}=3B_j+2^{S_j}$ ab null liefert die Umkehr $z=(2^S y-B_w)/3^b$. Die Zielklasse lautet $y\equiv2^{-S}B_w\bmod3^b$. Für eine weitere U-Umkehr muss z dreierfrei sein, also ist zusätzlich die entsprechende Gleichheit modulo $3^{b+1}$ zu verbieten. Ein positives ganzzahliges Ergebnis ist bei $b>0$ ungerade, denn der Offset ist ungerade. [certificate](formal/lean/CollatzFormal/Synthesis42.lean) und [maskIff](formal/lean/CollatzFormal/Mask.lean) sichern alle Zwischenwerte und Bewertungen. Bei b=0 gilt z=y.

Rein rückwärts ab n verlangt Verkleinerung $(2^S-3^b)n<B_w<2^Sn$. Für $2^S\le3^b$ und $b>0$ genügt Positivität plus die Klasse. Für $2^S>3^b$ ist n zusätzlich nach oben beschränkt. [smaller1 und smaller2](formal/lean/CollatzFormal/Inverse42.lean) liefern $(2n-1)/3$ auf Rest 2 modulo 3 und $(8n-5)/9$ auf Rest 4 modulo 9. Im zweiten Fall ist die inverse Reihenfolge 2,1. Jeder Zeuge genügt im Rahmen einer globalen starken Induktion. Er ist allein noch kein Weg zur Eins.

## Unendliche Familie

Bei $3^h\mid n+1$ liefern h Rückschritte der Tiefe eins $z=2^h(n+1)/3^h-1$. Für n ungerade ist der Quotient vor Abzug der Eins positiv gerade. Die Zwischenwerte sind positiv, ungerade und streng kleiner als ihre Ziele. Der Fall $3\mid n$ zeigt dagegen, dass rein inverse Wörter ab n kein vollständiges Verkleinerungsverfahren auf den ungeraden Starts sein können. Die [seitliche Einmündung](COLLATZ_RUNDE42_BIDIREKTIONAL.md) ist eine echte Erweiterung.
