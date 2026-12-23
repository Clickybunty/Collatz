# S03 · Eine echte gemeinsame Unvereinbarkeit

Für die Koeffizientenmatrix Λ gilt unter Ganzzahligkeit ΛX=y mit yᵣ=εᵣ2^eᵣ3^pᵣmᵣ. Nullzeilenwerte haben yᵣ=0. Jeder ganzzahlige Linksnullvektor annihiliert y. Bei einer Smith-Zerlegung UΛV=S muss zusätzlich jeder positive Diagonaleintrag die entsprechende Koordinate von Uy teilen. Für X=1+2Z gilt dieselbe Prüfung an (y−Λ1)/2, sofern ganzzahlig. Höhenintervalle und Kanten schränken den verbleibenden ganzzahligen Kern weiter ein. Verschiedene mᵣ sind keine gemeinsame Variable.

**Konkrete Weglassprobe.** Beim Wort (1,2,2) sind D=5 und B=(23,37,29). Die Zeilen (2,−1,−1) und (1,2,−3) ergeben −20 und 10. Beide Kerne sind 5, beide Einzeltests akzeptieren. Nach Division müssten

    2x−y−z=−4,      x+2y−3z=2

gelten. Zweimal die erste plus die zweite Gleichung gibt 5(x−z)=−6. Unmöglich in ℤ. Ohne die zweite Zeile genügt (7,5,13), ohne die erste (7,17,13). Die Basismenge der Weglassprobe sind drei verschiedene ungerade dreierfreie Werte zwischen 5 und 17. Die Kanten wurden absichtlich nicht verlangt. Lean modelSudoku und matrixObstruction beweisen die Unverträglichkeit. Dass beide m hier eins sind, ist berechnet.

**Parametrisierung.** Ersetze die rechten Seiten durch a,b. Ganzzahlige Differenzen existieren genau bei 5|2a+b, da x−z=(2a+b)/5 und y−z=(−a+2b)/5. Für alle a=−4+30t und b=2, t≥0, bleibt das Hindernis. Die erste Zeile allein wird durch (7+30t,5+30t,13) erfüllt, die zweite weiter durch (7,17,13). Dies ist eine Familie von linearen Relaxationen. Nur t=0 wird hier als tatsächliches Wortbeispiel verwendet.

**Gegenprobe an den 44 Formen.** structure.py eliminiert 31 Einträge ±1 durch ganzzahlige Zeilenoperationen. Die restlichen Zeilen sind null oder bis auf Vorzeichen derselbe primitive Vektor mit Einträgen −3,−3,2,2,2,−2,2. Der letzte ggT ist eins. Es gibt also 32 Einheitsfaktoren und zwölf unabhängige lineare Relationen zwischen den Zeilen. Kein zusätzlicher nichttrivialer Smith-Faktor bleibt für freie ganzzahlige Zustände. Die ebenfalls zwölf verschiedenen Kerne zählen etwas anderes. Im konkreten 306er-Fall ist jede der 44 Zeilen schon einzeln unmöglich. Ein logischer Zusatzgewinn kann dort nicht beansprucht werden.
