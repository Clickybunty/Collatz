# Übergabe an ChatGPT · Forschungsrunde 30

[Abschlussbericht](COLLATZ_RUNDE30_ABSCHLUSS.md) · [Prüfprotokoll](COLLATZ_RUNDE30_LEAN_PRUEFUNG.md) · [Rückkopplungen](COLLATZ_RUNDE30_RUECKKOPPLUNGEN.md)

## 1 · Unabhängig nachprüfbarer Trennfall

Für $1111212232$ ist die Extremverschiebung 6 mit sieben Treffern. Prüfe getrennt die Verschiebung 2. Die geraden und ungeraden Indizes liefern mit denselben positiven ungeraden Faktoren
$$
26a+24b=4c+6d,\qquad 12a+34b+2e=8d.
$$
Ihre Breite ist mindestens $\max(18a,24b,4c,8d,2e)$. Jede Zeile allein ist bei 68 lösbar. Unter 88 erzwingt die zweite $b=1,d\in\{7,9\}$, die erste $a\equiv d\bmod4$, während $a=1$ oder 3. Beide Möglichkeiten scheitern. Bei 88 funktioniert $(3,1,9,11,9)$. Die Wortbreite beträgt $444046/6487<69$. [Hier stehen alle Startstellen, Vorzeichen und Koeffizienten](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md). Der Zeilenschluss widthTen ist Lean-verifiziert. Die Ableitung der konkreten Matrix aus dem Wort ist mathematisch und durch exakte Einzelkontrolle geprüft.

Die [unbeschränkte Familie](COLLATZ_RUNDE30_FAMILIE.md) benutzt dagegen eine einzige Bahnsumme. Sie ist gegenüber M02 und paarweisen Breiten stärker, wird aber auch durch D03 erfasst. [P5](COLLATZ_RUNDE30_P5_SCHNITTGRAPH.md) dokumentiert die Grenzen der Blocktests. [P4](COLLATZ_RUNDE30_P4_TEILBARKEIT.md) erklärt, warum die Zähler die homogenen Gleichungen immer erfüllen.

## 2 · Was sich am formalen Status ändert

Der vollständige Satz $h\ge3$ darf jetzt als **LEAN-VERIFIZIERT** zitiert werden. [cycleThree](formal/lean/CollatzFormal/Three.lean) hat außer Cycle und globalen Extremstellen keine Zusatzannahmen. [P3](COLLATZ_RUNDE30_P3_LEAN_ABSCHLUSS.md) beschreibt den abweichenden Beweis, der ohne Python auskommt. Im Verzeichnis formal/lean reproduzieren lake build und lake env lean Audit30.lean die Prüfung. [Axiome und Typen](formal/lean/AXIOMS30.txt). Für die drei Wortbeispiele im Projektstamm python pruefe_runde30.py ausführen. Die ältere Arbeit aus Runde 29 wurde nicht überschrieben.

## 3 · Nächste überprüfbare Frage

Gesucht wäre eine unendliche Klasse mit mindestens zwei Verschiebungsbahnen, für die jede einzelne Zeile mit ihrer eigenen Belegung und die stärkeren Anstiegs- und Teilwegtests bestehen. Lässt sich die gemeinsame Belegung trotzdem durch eine Kongruenz und eine obere Breite ausschließen? Die [gleiche Profilsumme je Bahn](COLLATZ_RUNDE30_P2_TREFFERPROFILE.md) und die Restklasse $a\equiv d\bmod4$ im Zehnerwort geben zwei konkrete Ansatzpunkte. Bei allen Vergleichen sind Extremverschiebung, Prüfverschiebung, lokale Grenzen und frühere Ausschlüsse getrennt auszuweisen. Das allgemeine Problem bleibt offen.
