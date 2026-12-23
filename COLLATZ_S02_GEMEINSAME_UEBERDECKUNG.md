# S02 · Matrix und Weglassprobe

Grundgesamtheit sind alle 312455 Klassen von (17,27). [matrix.json](s02/matrix.json) enthält je Zeile isolierte Treffer, Zuwachs in alphabetischer Reihenfolge, ungedeckte Zahl beim Weglassen und den Vektor aller paarweisen Schnitte. masks erlaubt jede andere Reihenfolge durch Summieren passender Häufigkeiten.

|Test|konkrete Variante|allein|zusätzlich|
|---|---|---:|---:|
|A|B₀ nicht durch 5 teilbar, 5 teilt D|251108|251108|
|B|Minimum ≤D oder Spannweite <32D bei 17 verschiedenen ungeraden Quotienten|0|0|
|C|kontrahierende Mehrblockzerlegung, hier unmöglich da mindestens 28 nötig|0|0|
|D|positive Schnittdifferenz im Betrag unter 2D|1464|269|
|E|mechanisch bis Rotation|1|0|
|F|Tausch mit Abstand eins|1|0|
|G|eine Einheitsänderung|1|0|
|H|zwei Einheitsänderungen mit kleinem Kern|8|0|
|I|Paar bereinigt|312027|60996|
|J|Dreier roh mit Parität|305170|79|
|K|Dreier bereinigt|312455|3|
|L|zyklisch aufeinanderfolgend Ordnung 3 bis 16|293973|0|
|M|vier verschiedene Stellen ++−−|312455|0|

Die kleinsten vollständigen Einzeltests sind K und M. Jede einzelne Weglassprobe hinterlässt null. I zuerst bringt J noch 415 und K noch 13, während J zuerst 305170 erfasst und I danach 7272. I und J überlappen in 304755 Fällen. M wurde bis zum ersten Zeugen gesucht. Die Matrix bildet die angegebenen Varianten ab, keine Erschöpfung sämtlicher historischer Filter oder aller Koeffizienten. Für B folgt die Verschiedenheit aus der eindeutigen Fortsetzung bei gleichen Zuständen und Primitivität. Die obere Schranke der Tiefe ist elf, daher bleiben auch bei 16 Differenzen die Summen sicher im vorzeichenbehafteten 64-Bit-Bereich (B<17·3^16·2^10 durch Sᵢ≤10+i).


Die vollständige Teilmengensuche über alle 8191 nichtleeren Filtermengen in s02/extra.py ergibt genau drei inklusionsminimale Überdeckungen. Neben K und M ist dies die Kombination A, I, J, L. Ohne die beiden universell erfolgreichen Einzeltests ist somit jeder dieser vier Bausteine im untersuchten System erforderlich.
