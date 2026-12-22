# P4 · Eine bedingte Zerfallsrate

**Lean-Kern attrition.** Für eine U-Kante x nach y mit Tiefe mindestens zwei gilt $4(y-1)\le3(x-1)$. Für Tiefe eins ist $(y-1)/(x-1)=3/2+1/(x-1)\le2$ bei ungeradem x>1. Stopp bei der ersten Eins, danach bleibt U dort.

Seien j die Zahl der tiefen und l die Zahl der einfachen Schritte bis zur betrachteten Zeit. Induktion gibt
$$x_{j+l}\le 1+(N-1)e^{-D},\quad D=j\ln(4/3)-l\ln2.$$
Das gilt unabhängig von der Wahl der Zeit. Auf Abschnitten aus tiefen Schritten allein ist die Rate exakt scharf. Für $N=1+2\cdot4^j u$ mit positivem ganzzahligem u ist der Zustand nach i≤j gleich $1+2\cdot4^{j-i}3^i u$ und stets ungerade. Kein fester Abschnitt erzwingt die Eins.

**Adaptive Zeiten.** Definiere die erste Überschreitung von $D>0$ beziehungsweise $D>\ln((N-1)/2)$ anhand der Tiefen. Bei Existenz ergibt die erste Abstieg, die zweite wegen Ungeradheit die Eins. Die Termine müssen nicht für die grobe Schranke erreichbar sein, wenn man am ersten Treffer stoppt. So erreicht 3 über 5 die Eins mit D<0. Schärfer multipliziert man die tatsächlichen Faktoren der einfachen Schritte mit den Kontraktionen $(3x+1-2^a)/(2^a(x-1))$ der übrigen. Mit allen exakten Faktoren erhält man wieder die Endpunktidentität.

**Offen.** Eine unbeschränkte Folge positiver kumulierter Abnahmen des Überschusses über eins, auch sublinear in der Zeit, reicht aus. Ihre universelle Existenz für eine frei wählbare Teilfolge mit bloßer oberer Schranke ist zur Konvergenz äquivalent, denn nach einem Treffer sind alle folgenden U-Werte eins. Bei T muss man die Einszeitpunkte wählen. Die Existenz eines einzelnen Abstiegs für jeden Start >1 reicht über starke Induktion aus.
