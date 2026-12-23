# S03 · Mindestprodukt und kombinierte Schranken

Seien verschiedene Primzahlen ℓ und nachgewiesene Mindestexponenten cℓ≥0 gegeben. Die Potenzen sind paarweise teilerfremd. Aus einzeln erzwungener Teilbarkeit folgt durch Induktion über die endliche Menge M=∏ℓ^cℓ | m. Für m>0 gilt m≥M. Somit widerspricht 0<H<MD der angenommenen Teilbarkeit. Die leere Menge ergibt M=1. Überschneidende Teilbarkeiten für dieselbe Primzahl werden mit Maximum, nicht Addition, kombiniert.

Für 5,7|H und 5,7∤D ergibt sich M=35. Strikte obere Grenze H<35D genügt. Beispiel H=35,D=13 aus dem Fünferwort. Bei D mit eigenen Faktoren wird zunächst deren Bewertung abgezogen. Lean primeProduct, primeCapacity, primeExcess, extraFactors und gap35 decken diese Schritte ab.

Ein gemischtes Zertifikat setzt m=M t. Ein Intervall l≤H≤h liefert ⌈l/(MD)⌉≤t≤⌊h/(MD)⌋. Jede lineare Bedingung am vorzeichenbehafteten L=ε2^e3^pDMt führt auf eine Kongruenz a t≡b mod r. Teile durch ggT(a,r) nur wenn dieser b teilt. Danach kann invertiert werden. Klassen t≡u mod v und t≡u' mod v' müssen modulo ggT(v,v') übereinstimmen. Verbotene Primteiler entfernen Restklassen, keine pauschalen Faktoren. Liegt kein erlaubtes t im Intervall, ist der Zweig leer. Bei unbekanntem Vorzeichen sind beide zulässigen Zweige zu behandeln.
