# P7 · Beidseitige Phasenbelegung

Für N≥4000000, w=10001/10000 und R₀=3+1/4000000 gilt 2^1054<3^665<R₀^665<w·2^1054. In jedem Fenster von 665 Quellen haben die ganzen Marken φᵢ=1054i−665sᵢ (lokale effektive Präfixsumme) verschiedene Reste modulo 665. Bis auf den Faktor der Anfangshöhe ist yᵢ gleich 2^(φᵢ/665) mal einem Faktor in [1,w]. Bei Höhenverhältnis höchstens H folgt aus (Hw)^665<2^n eine Markenspanne <n, also höchstens n Quellen. H=21/20 liefert 47, H=40/21 liefert 619 für das Komplement. Auch über die Naht hinweg gilt damit 46 bis 47. Jedes zyklische Verschieben zählt jede Quelle insgesamt 665-mal.

    46k≤665v≤47k
    T−⌊47k/665⌋ ≤ c ≤ T−⌈46k/665⌉
    T−⌊47k/665⌋ + r ≤ E ≤ T−⌈46k/665⌉ + r.

Phase47.phaseBound formalisiert die erste Zeile. Mit A/k<11025/6956 aus Quota47 folgt sogar 4625740c>20863k. Benachbarte volle Fenster unterscheiden sich nur in Austritt und Eintritt. Nach 47 Treffern darf bei austretendem Nichttreffer kein Treffer eintreten, nach 46 gilt die duale Regel. Keine unabhängige Vervielfachung der Kosten.

Für alle Stufen zusammen gilt dieselbe Schranke, für jede Teilmenge die Obergrenze. Nur eine gemeinsame Belegung kann r erzwingen. Für teilerfremde p,q ersetze 1054,665 durch p,q und w durch max(1,R₀^q/2^p)/min(1,3^q/2^p). Das Verhältnis zweier Korrekturen ist höchstens dieser Wert. Die kleinste ganze Breite n mit (Hw)^q<2^n entscheidet den Nutzen. Größere q verstärken auch den Fehler aus 1/N. Eine uniform optimale Wahl folgt daraus nicht.
