# Versuch einer globalen Nichtteilbarkeit

## Determinante eines Schnitts

Für zwei nichtleere Wörter X und Y setze s=2^A(X), r=3^k(X), b=2^A(Y), a=3^k(Y), C=B(X), E=B(Y), H=s−r, J=b−a. Für X^mY und u=s^m, v=r^m gilt

    B=a C Fₘ+u E,     D=u b−v a,
    H B−C D = u K,    K=H E−J C.

Das folgt aus HFₘ=u−v. Da u eine Zweierpotenz ist und D ungerade, erhält man

    ggT(D,K)=ggT(D,H B)=g ggT(q,H).

Somit teilt g den von m unabhängigen Betrag |K|. Bei K≠0 und D>|K| ist q>1. Für s>r gilt D=s^m(b−a(r/s)^m)→∞, sodass alle bis auf endlich viele m ausgeschlossen sind. Bei s<r bleibt D nur für endlich viele m positiv. Bei K=0 stimmen die rationalen Fixpunkte überein. Bei positivem Gesamt-D sind dann beide Teilnenner positiv. Nach gemeinsamem Kürzen liefert die exakte Dynamik dieselbe periodische Tiefenfolge, also sind beide Wörter Potenzen desselben Grundworts. Ein solcher Schnitt kann das primitive Problem nicht entscheiden.

Für X^mY^n ergibt Elimination in beiden Richtungen H B−C D=s^m Fₙ(b,a)K und J B−E D=−a^n Fₘ(s,r)K. Damit g∣K ggT(Fₘ,Fₙ). Der zweite Faktor kann groß sein. Der quantitative nächste Schritt benutzt gemeinsame Blockparameter.

## Unabhängige Kontrolle von S01-B bei zwei Läufen

Falls s=b und r=a, schreibe T=Fₘ₊ₙ, h=ggT(m,n), G=Fₕ. Es gilt B=CT+s^m Fₙ(E−C), D=HT. Aus Fᵢ₊ⱼ=s^j Fᵢ+r^i Fⱼ und Teilerfremdheit von Fᵢ zu r folgt durch Euklid ggT(T,Fₙ)=G. Ebenso ggT(T,s)=1. Also

    ggT(T,B)=G ggT(T/G,E−C),      (T/G)/ggT(T/G,E−C) ∣ q.

Bei m+n≥3 ist m+n−h≥2 und T/G≥s^(m+n−h). Verschiedene X,Y haben verschiedene Zähler, da B−3^(l−1)=2^a₀ B(Rest) mit ungeradem B(Rest) die erste Tiefe und dann rekursiv alle bis auf die durch A₀ festgelegte letzte bestimmt. Die Hülle aus S01-B liefert 0<|E−C|<s². Also scheitert die Teilbarkeit schon am Faktor T. Diese Rechnung benutzt keine Annahme über ganzzahlige Grenzwerte.

## Grenzfall m=n=1

X=(1,1,1,3,2,1,3), Y=(3,3,1,1,1,1,2) haben l=7, A₀=12 und C=3611, E=16177. E−C=2(4096+2187). Der Faktor F₂ teilt B tatsächlich. Trotzdem q=1909. Das zeigt, warum der Ausschluss über F allein zwei Blöcke nicht generell abdeckt.

## Verbleibende Richtungen A–Q

|Weg|Gesicherter Schritt|Erste fehlende Folgerung|
|---|---|---|
|A, D|Ein einziger Primzahlpotenzteiler von D, der B nicht teilt, genügt.|Keine Auswahl für alle Wörter.|
|B, E|Alle Rotationen haben denselben ggT.|Die Nullklasse ist mit jedem Transport verträglich.|
|C, G|q bleibt bei Potenzen erhalten.|Primitive Wörter können großen ggT haben.|
|F|Die gewichtete Verlustsumme ist positiv.|Sie müsste vom positiven Rückkehrwert verschieden sein.|
|H, I|Minimum und Vorgänger beschränken die erste und letzte Tiefe.|Keine Garantie für einen kleineren Zustand.|
|J|Endpaar liefert exakt 2^a+3 im Offset.|Die übrigen Beiträge lassen sich noch nicht strikt trennen.|
|K|3^k<2^A≤(3+1/N)^k bei integralem Minimum.|Der obere Spielraum wächst mit k für festes N.|
|L, M, P|Die Belegung der Blockgrenzen plus eine Wiederholung ergibt S01-B.|Eine solche Zerlegung ist nicht universell.|
|N|Potenzen reduzieren strikt die Länge.|Bei primitiven Wörtern endet der Abstieg.|
|O|Lokaler Rang auf Tiefe ≥2 sinkt für x>1.|Tiefe eins lässt beliebig lange Wachstumsläufe zu, etwa ab 2^j−1.|
|Q|Determinanten und Differenzen-ggT sind exakt berechenbar.|Kein vom Ziel unabhängiger allgemeiner Größenvergleich.|

Alle Ausschlüsse verwenden Teilbarkeit nur als Widerspruchsannahme oder beweisen direkt eine untere Schranke für q. Die unbewiesene Alternative q>1 wird nirgends als Tatsache für alle Wörter eingesetzt.

## Was mehrere Schnitte zusammen messen

Für w=XY sei K=D(X)B(Y)−D(Y)B(X). Aus der Kompositionsregel folgt direkt K=B(XY)−B(YX). Damit ist K=g(p₀−pⱼ) mit j=Länge von X. Für primitive Wörter und echte Schnitte ist |K|≥2g, weil die reduzierten ungeraden Zähler verschieden sind. Die Verkleinerung bei |K|<2D schließt daher q=1 aus. Sie ist genau die Abstandsprüfung zweier rationaler Zustände.

Für D>0 und B>D muss wenigstens eine Tiefe eins vorkommen. Sonst wäre jede affine Kante auf x>1 strikt fallend und das Intervall (0,1] vorwärtsinvariant. Rotiere an eine Eins und schneide unmittelbar danach. Dann D(X)=−1. Also gilt ggT(D,K)=g schon für diesen einzelnen Schnitt. Der ggT von D und allen Schnittdeterminanten sämtlicher Rotationen ist ebenfalls g. Die gemeinsame Kongruenzprüfung liefert daher exakt die ursprüngliche Information. Ein Größenargument müsste zusätzlich erklären, warum ein geeignet kleiner oder anderweitig nicht durch D teilbarer Unterschied unvermeidbar ist. Für das erste Ziel scheitert eine bloße Abstandsvermutung bereits bei den großen Modellen, wie der sortierte Ganzzahlvergleich in KONTROLLRECHNUNGEN zeigt.
