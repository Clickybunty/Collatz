# P1 · Welche Besuche fehlen?

Eine primitive positive Zusatzperiode hat k verschiedene ungerade Quellen xᵢ>1, zyklische Indizes, N=x₀=min xᵢ und 2^aᵢ xᵢ₊₁=3xᵢ+1 mit aᵢ≥1. Sei A die Summe der aᵢ. Jede Quelle ist Bild, daher dreierfrei. Schreibe xᵢ=2^hᵢ yᵢ mit ganzem hᵢ≥0 und N≤yᵢ<2N. Im Band bis λN, λ=21/20, zählen wir y als virtuellen, x als echten Treffer. So gibt es v virtuelle, m≥1 echte und r=v−m erhöhte Treffer.

Für einen Abschnitt gilt s=S+h_Ende−h_Start mit tatsächlicher Tiefensumme S und 2^s y_Ende/y_Start=∏(3+1/xᵢ). Selbst im Einzelschritt ist s positiv, denn der Quotient zweier reduzierter Höhen liegt unter zwei. In einer Periode summieren sich die s zu A. Die Skalierung aller y mit derselben Zweierpotenz macht sie in Lean ganzzahlig.

[Ersttreffer](COLLATZ_RUNDE47_12_17_29_STRUKTUREN.md) kosten 8d−5s gleich 1,1,2. Zähle pro Treffer genau den ausgehenden Abschnitt einschließlich der Naht. Sind c davon 29er, dann

    T=8k−5A=v+c,   E=T−m=c+r.

Die technische Schwelle N≥20000 genügt, ihre Optimalität wird nicht benötigt. R46.minBound liefert sie für jede betrachtete Periode. Layer47 und Split47 beweisen die Rechnung bis zur Zählung am Zyklus, ohne Hypothese über das Auftreten aller drei Typen.

Ein echter Abschnitt j enthält rⱼ+1 virtuelle Abschnitte mit cⱼ langen virtuellen Schritten. Es gilt Lⱼ−1=rⱼ+cⱼ für Lⱼ=8dⱼ−5Sⱼ. Echte 24/38 erfordern zwei 12er und einen ausgelassenen Treffer. Echte 29/46 können auch 12+17 oder 17+12 verbergen. J zählt echte L≥2. Also J≤E und bei r=0 gilt J=c=E. Die Zahl r ist zusätzliche Belegungsinformation. Weder c>0 noch u>0 erzwingt arithmetisch r>0. Die schärfere Anschlussgrenze steht im Folgebericht. Allgemein bleibt für ganze Zyklen r≥0 die unbedingte Untergrenze dieses Ansatzes.
