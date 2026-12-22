# Separate Verifikation · L6

**Zieltyp.** Für jedes w und $C:\mathrm{Cycle}\ w$ mit $\forall i,\ x_0\le x_i$ die drei Endaussagen $141\le excess(C)$, $79335\le k$ und $358\le excess(C)$ ohne weitere Zahlenhypothesen ableiten. Für beliebige Präsentation zuerst zum Minimum rotieren und Injektivität, Summen, Periode, reale Treffer und excess transportieren. Ein Vergleich mit der klassischen Schrittzahl muss die Definition von C in Definitions.lean berücksichtigen.

## Bereits vorhanden

* [ThirtyFive47](formal/lean/CollatzFormal/ThirtyFive47.lean) und Small47 liefern vier Millionen aus 64 Blöcken zu 16384 Starts, die relative Schranke $4625740E>20863k$ und 35. Keine zusätzliche Höhenannahme für 35.
* [Quota47.historical](formal/lean/CollatzFormal/Quota47.lean) liefert 141 unter $N\ge206178386$ und $k>20000$. Diese beiden Hypothesen sind dort explizit.
* [intervalQuota](formal/lean/CollatzFormal/Interval47.lean) liefert bei $N\ge H=1008755705$ bereits 214 und entweder das Paar 47468/75235 oder $k\ge79335,E\ge358$. Beide Potenzvergleiche und die Nachbarbruchargumente sind im Kernel. Für 141 genügt deshalb die große Abdeckung allein zusätzlich.
* Die R47-Normierung, die Markenrechnung und die Rangzahl sind formal vorhanden. Load48.runCover und scaledCharge schließen die offene Hochlaufzählung und den skalierten Zusatzpreis teilweise. Eine vollständige sortierte Sprungliste ist auf diesem Weg entbehrlich.

## Arbeitsfolge und Abnahme

1. **Abdeckung, geschätzt 8–20 Personentage.** [coverage.py](tools47/coverage.py) ist die ausführbare Vorlage. Formalisiere den Kurzschritt (ungerade $(3n+1)/2$, gerade halbieren), den Abstieg für $1\bmod4$, die 20-stellige Paritätsanhebung und den kleineren Steigungsfaktor jeder früh fallenden Klasse. Zertifiziere die vollständige Partition der $4i+3$-Klassen modulo $2^{20}$, die 27328 offenen Reste und 26290183 Vertreter unter H mit Abstieg bis Schritt 395. Beweise die Brücke zu ungeraden Zyklusminima, da alle Kurzschrittwerte Zweierpotenzvielfache tatsächlicher ungerader Quellen sind. In Nat rechnen oder Überlauffreiheit beweisen. Vor großem Lauf einen Block exportieren und Speicher messen.
2. **141, unter einem Tag nach 1.** Aus intervalQuota auf 214 und dann 141 abschwächen. Im getrennten historischen Weg würde die kleinere Höhenprüfung nicht von selbst die Längenannahme liefern.
3. **Kapazität, 5–11 Tage.** Zyklische Summen rationaler Preise, geordnete Marken in jedem 665er-Block, $t=1001042869/10^9$, $w=10001/10000$, $t^{665}<2$ und $w(1-t^{-665})/(1-1/t)<480$ kernelreduzierbar prüfen. Daraus $\sum N/y<480k/665$. Schritte multiplizieren, logarithmieren und $\ln(1+s)<s$ anwenden. Ziel $Q<480k/665-3NK$. Die Summe entspricht bei $R=\prod_i x_i>0$ exakt der skalierten Kostensumme geteilt durch R. Zielindexverschiebung und exakte Teilbarkeit beweisen.
4. **Einzelpaar, 2–5 Tage.** Die in [cost.py](tools48/cost.py) kontrollierte Ungleichung $10^9(2^{75235}-3^{47468})>10929\cdot2^{75235}$ ergibt $K>10929/10^9$ mittels $1-e^{-K}<K$. Ab $1050000000$ ist die Kapazität negativ, ab H kleiner als 1189. Unterhalb $1050000000$ gilt $P_{11}\le2975$. Schon $u+11g\ge44493$ und $Q\ge g/3+(u-g)/4$ geben $Q\ge44493/36>1235$. Alternativ direkt scaledCharge mit $P=2975$ verwenden. Dieser Weg braucht weder die 3792-Einzelzählung noch die Dreierverfeinerung. Einzelpaar verwerfen und die Alternative auswerten.
5. **Unabhängige Kontrolle, 2–5 Tage.** Sauberer versionierter Aufbau, transitive Axiomkontrolle, Export aller Endwurzeln samt endlicher Prüfer, Nanoda, jeweils Negativkontrolle und semantischer Abgleich. Positivtest der drei endgültigen Signaturen ohne importierte numerische Behauptung. Bei Größenproblemen getrennte nachprüfbare Teilzertifikate, keine unkontrollierten Bool-Werte aus Python.

Die Schätzungen sind Planungswerte. Bis zum vollständigen Abschluss bleibt die kombinierte Papier- und Rechenkette von den unbedingten Lean-Aussagen getrennt.
