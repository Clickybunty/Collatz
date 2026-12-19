# Starke Induktion über gemeinsame Folgezustände

T halbiert gerade Zahlen und sendet ungerade x auf 3x+1. U(x)=(3x+1)/2^v mit v=v₂(3x+1) für ungerade positive x. In Lean heißt T gleich C. H(x) bedeute ∃t≥0 mit T^t(x)=1. Setze P(n)=∀x∈[1,n] H(x) und F={x>0 | ¬H(x)}. P(0) gilt leer, P(1) durch t=0. Für den Schritt reicht H(n+1), wie advance zeigt.

H(x) gilt genau dann, wenn H(Tx) gilt, auch bei x=1 wegen 1→4→2→1. Also sind F und sein positives Komplement entlang jeder Kante in beiden Richtungen abgeschlossen. In einer funktionalen Abbildung ist die Beziehung „zwei Vorwärtsbahnen schneiden sich“ transitiv, denn man kann auf der mittleren Bahn bis zur späteren der beiden Treffzeiten gehen. Sie enthält jede Kante und charakterisiert daher die schwachen Zusammenhangskomponenten.

|Kategorie|Berechtigte Schlüsse|
|---|---|
|A · min F|Falls F nicht leer, gilt P(N−1), ¬P(N). Auch B.|
|B · Minimum einer anderen Komponente|Kein kleinerer Start trifft seine Bahn. Kleinere Zahlen anderer Komponenten sind dadurch nicht entschieden.|
|C · Minimum eines zusätzlichen Zyklus|Jeder Umlaufwert liegt mindestens so hoch. Ein externer kleinerer Vorfahr ist erlaubt.|
|D · beliebiges Zyklusglied|Periodisch, dreierfrei. Keine Minimumseigenschaft erforderlich.|
|E · Vorläufer einer nicht zurückkehrenden Bahn|Gehört zu F. Weder Periodizität noch Minimalität folgt.|

A und B sind ungerade und erfüllen die Ausschlüsse aus [A–E](COLLATZ_RUNDE43_AUSSCHLUSSREGELN.md). Für C gelten A, B und E der **Regelliste** durch echten Abstieg, für C und D der Regelliste fehlt ohne Zusatzbeweis die Zugehörigkeit des Vorgängers zum Zyklus.

Bei U^b(z)=U^i(N), 0<z<N ungerade, liefert P(N−1) die Rückkehr von z und damit die von N. Die Höhe des Treffers spielt keine Rolle. Für gerade Starts genügt Halbierung. Umgekehrt liefert volle Rückkehr für jeden ungeraden Start über eins z=1,b=0. [joinIff](formal/lean/CollatzFormal/Inverse42.lean) führt die starke Induktion aus. Die [neue Formalisierung](formal/lean/CollatzFormal/Elimination43.lean) gibt den lokalen Schritt. Ein höher liegender Treffpunkt ohne kleineren oder unabhängig bewiesenen Start schließt den Schritt nicht.
