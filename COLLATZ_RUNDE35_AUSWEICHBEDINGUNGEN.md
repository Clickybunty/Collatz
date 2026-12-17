# Gemeinsame Ausweichbedingungen

Alle Angaben müssen für dieselbe Rotation, denselben Anker und kompatible Zustände gelten. Ein lokaler Gegenzeuge darf je Test wechseln, ein echter Zyklus würde alle Bedingungen mit einer einzigen Bahn erfüllen.

| Mechanismus | Was am Ende übrig bleiben muss |
|---|---|
| V1 | Für einen Nullweg muss die Startklasse den gemeinsamen Bereich treffen. Ein Wort, das einen **Konflikt** trotz später Lage ermöglichen soll, muss umgekehrt mindestens eine hinreichende Breitenannahme unterlaufen. V1 selbst ist keine Zykluswiderlegung. |
| V2 und V7 | Exakte Endwerte müssen in derselben Progression liegen. Jedes Innenfenster braucht einen gemeinsamen Nullweg, insbesondere keinen negativen Maximalwert aller zulässigen Gewichtungen und keine diskrete Vorzeichenlücke. |
| V3 | Die geordnete dreierfreie Packung, erforderliche hohe Ränge und die logarithmische Mindestmasse müssen in die gemeinsamen Höhen passen. |
| V4 | Auf gemeinsamen Listen müssen injektive Vertreter existieren. C und F müssen auf ein und derselben Belegung übereinstimmen. Ein Intervall, das null enthält, genügt nicht. |
| V5 | Auf jedem gewählten Teilstück müssen Rand und erste Momente zusammenpassen, auch bei Überlappung. Verknüpfte Zeilen brauchen denselben Lift. |
| V6 | Alle gerichteten Zuschlagsklassen müssen eins zulassen, die Rückwärtsklassen denselben dreierfreien Vorgänger. |

## Trichotomie für tiefe Innenlagen

Sei $p=h,\ q=k-h,\ i$ der Fensterbeginn, $j=i+r$, $g=i-p,\ d=q-j$, $a=x_p/T_p,\ b=x_q/T_q$. In normierter Höhe hat jede Stelle des Fensters mindestens den gemeinsamen Bereich
$$[\max(a,b/B^d),\ \min(aB^g,b)]$$
vor Mindesthöhe und Gittern. Der alte B-Bereich enthält ihn, weil $N\le a\le NB^p$. Sind alle homogenen Faktoren im Fenster und an der Folgestelle mindestens eins, so genügt eine Breite von $r/3+18\cdot3^r$ für einen Nullweg. Beginne strikt oberhalb des linken Randes und spätestens um eine Gitterweite darüber. Der exakte normierte Zuwachs beträgt insgesamt höchstens r/3. Die strikte Untergrenze sorgt bei ungeraden Werten für N+2. Diese Aussage betrifft das einfache verankerte Profil ohne zusätzliche Rest- oder Injektivitätsauflagen.

Die Breite ist das Minimum der vier Differenzen
$$a(B^g-1),\quad b-a,\quad b(1-B^{-d}),\quad aB^g-bB^{-d}.$$
Die erste ist mindestens g/3. Die dritte ist bei $b\ge N$ mindestens $Nd/(3N+d)$. Für beschränktes r und wachsende N,g,d bleiben daher bei Konflikten nur drei Möglichkeiten:

1. Die homogene Mindestlage oder eine andere Profilvoraussetzung geht verloren.
2. Die normierte gesamte Resthöhe $b-a$ bleibt klein genug, um die Breitenbedingung zu verletzen.
3. Der Abstand $aB^g-bB^{-d}$ ist klein oder negativ, die vordere Obergrenze und hintere Untergrenze liegen eng beisammen oder kreuzen sich.

Die Aussage gilt punktweise für hinreichend große Indizes. Eine Folge kann zwischen den Fällen wechseln. Die [neue Familie](COLLATZ_RUNDE35_STREIFENTRANSFER.md) verwirklicht Möglichkeit 2 für alle großen h. Das widerlegt die Vermutung, beidseitig große Abstände allein erzwingen stets einen verankerten Nullweg. Es ist eine Klassifikation möglicher **Konfliktfenster**, keine Überdeckung hypothetischer Zyklen durch Verbote.

## Was gemeinsam scheitert und was offen bleibt

Die positive Kette und die unabhängige globale Momentengleichheit können bei denselben Wortdaten getrennt bestehen. [Drei Teilmomente](COLLATZ_RUNDE35_V5_TEILBILANZEN.md) trennen solche Projektionen. Ein Zusatzzyklus müsste zusätzlich die an allen Schnitten kompatible gemeinsame Wahl besitzen. Bei unveränderten exakten Schritten sind die Momentengleichheiten Folgen. Ein Test über sämtliche Einzelkanten würde die gesuchte Bahn wieder vollständig rekonstruieren.

Unentschieden bleiben Wörter mit vielen kurzen gemischten Läufen ohne zwei übergreifende Komponenten, mit breiten Schnittgittern oder mit lokal verträglichen Nullbelegungen ohne nachgewiesenen gemeinsamen Lift. Ein echter Zyklus wäre in jeder notwendigen Außenrelaxation enthalten. Kein untersuchter Kandidat überlebt alle stärkeren Prüfungen als exakte Bahn.
