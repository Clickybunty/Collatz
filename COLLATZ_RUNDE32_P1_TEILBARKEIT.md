# Runde 32 · Verlust und Wiedergewinn der Startteilbarkeit

**WIDERLEGT.** Die ursprüngliche Teilbarkeit kann schon vor dem ersten Abstieg unter den Start vollständig wiederkehren. Bei 31 und 671 gilt dies für echte klassische Bahnen. **OFFEN** ist eine erste exakte Rückkehr zu einem zusätzlichen Minimum.

## Bestand und Abgrenzung

Ausgangspunkt ist [Runde 31](UEBERGABE_AN_CHATGPT_RUNDE_31.md) einschließlich [Abschluss](COLLATZ_RUNDE31_ABSCHLUSS.md), [Potentialen](COLLATZ_RUNDE31_P1_POTENTIALE.md), [Höhen](COLLATZ_RUNDE31_P2_EXTERNE_METHODEN.md), [Gitter](COLLATZ_RUNDE31_P3_GANZZAHLIGE_MATRIX.md), [Normierung](COLLATZ_RUNDE31_P4_100_PROZENT.md), [Testfamilien](COLLATZ_RUNDE31_P5_FAMILIEN.md), [Lückenformel](COLLATZ_RUNDE31_P6_EXTERNE_ERWEITERUNGEN.md), [Lean-Abgrenzung](COLLATZ_RUNDE31_LEAN_PRUEFUNG.md) und [externem Vorbericht](COLLATZ_EXTERNE_LEAN_FORSCHUNG.md). Die Bestandsaufnahme erfasste die 210 versionierten Markdown-Dateien des Ausgangsstands. Thematisch entscheidend sind folgende Unterschiede.

| Frühere Untersuchung | Was bereits feststeht |
|---|---|
| [Bruchrekonstruktion](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md), [erzwungene Rekonstruktion](FORSCHUNG_ERZWUNGENE_BRUCHREKONSTRUKTION.md), [Ausgangsbruch](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md) | Einzelbeitrag, gesamter Offset und Abweichung vom Start sind verschiedene Größen. Eine reine Größenasymmetrie erzwingt keinen dauerhaften Fehler. |
| [Strukturelle Bruchasymmetrie](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md), [Wiederherstellbarkeit](FORSCHUNG_WIEDERHERSTELLBARKEIT_TEILBARKEIT.md) | Feste Primzahllisten reichen nicht allgemein. Gemeinsame Exponenten können einzeln mögliche Restklassen unvereinbar machen. Der damalige Zielmodul ist oft der Wortteiler G. Hier ist er der tatsächliche Start N. |
| [Schließbarkeit 14](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md), [15](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_15.md), [16](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_16.md), [19](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_19.md) | Nennererkennung an Verbindungen und komplette Rückkehr sind von einer bloßen Präfixbedingung zu trennen. |
| [2N](COLLATZ_RUECKKEHR_2N_RUNDE_18.md), [Barriere](COLLATZ_RUECKKEHRBARRIERE_RUNDE_23.md), [Rückkehrmarken](COLLATZ_MODULARE_RUECKKEHRMARKEN_RUNDE_26.md) | Die letzte Halbierung ist zwingend. Alle Zweierpotenzmarken sind zu beachten. Ein lokal zugelassener Vorgänger ist noch kein Bahntreffer. |
| [Plus-eins](COLLATZ_PLUS_EINS_STRUKTUR_RUNDE_25.md), [Akkumulation](COLLATZ_PLUS_EINS_AKKUMULATION_RUNDE_26.md), [Teilbarkeit](COLLATZ_RUNDE30_P4_TEILBARKEIT.md) | Affiner Transport und reeller Ausgleich sind bekannt. Neu im Vergleich zu Runde 31 ist die Verwendung der Startteiler in den Sehnenintervallen. |

## Einzelschritte

Schreibe $X_t=C^t(N)$ für die klassische Bahn und $x_i=U^i(N)$ für ihre ungeraden Schnitte. $N>1$ sei ungerade. Für jeden Zustand x seien $R=x\bmod N$, $g=\gcd(x,N)$, $D=N/g$ und $r=x/N$. Die gekürzte Darstellung ist $(x/g)/D$. Am Start gelten $(R,g,D,r)=(0,N,1,1)$, nach dem Rohschritt $(1,1,N,3+1/N)$. Beim ersten ungeraden Nachfolger ist der Rest $2^{-a_0}\bmod N$, der ggT bleibt 1.

**LEAN-VERIFIZIERT** in [Recovery](formal/lean/CollatzFormal/Recovery.lean). Aus $x=2y$ und ungeradem N folgt $\gcd(x,N)=\gcd(y,N)$. Analog streicht man 3 bei $3\nmid N$. Kein Zyklusminimum ist durch 3 teilbar, denn $2^aN=3y+1$. Somit kann nur die Addition den ggT verändern. Sie muss ihn nicht ändern. Für einen allgemeinen Start mit $3\mid N$ kann die Multiplikation allein ihn ändern, die Kombination $3x+1$ liefert nie den Faktor 3.

## Exakter Trefferfilter

Setze $S_i=\sum_{j<i}a_j$, $P_0=0$, $P_{i+1}=3P_i+2^{S_i}$. Aus $2^{S_i}x_i=3^iN+P_i$ folgt
$$R_i\equiv2^{-S_i}P_i\pmod N,\quad g_i=\gcd(P_i,N),\quad D_i=N/\gcd(P_i,N).$$
Für den Rohwert direkt vor den letzten Halbierungen gilt derselbe ggT. Somit ist vollständige Wiederherstellung genau $N\mid P_i$. Die erste verlangt zusätzlich $N\nmid P_j$ für alle $0<j<i$. Der letzte Exponent verändert diese Trefferentscheidung nicht. Es gilt $x_i=mN$ genau bei $P_i=N(2^{S_i}m-3^i)$. Der Faktor m ist positiv ungerade und dreierfrei. Vor Unterschreitung ist entweder m=1 oder $m\ge5$. Ein innerer Treffer einer primitiven Periode verlangt daher $M\ge5N$. Bei $M<5N$ ist der erste vollständige Treffer unmittelbar der Eintritt in die letzte Halbierungskette. Nicht jeder Zyklus müsste einen inneren Treffer haben.

**LEAN-VERIFIZIERT.** Für 31 gilt $X_{20}=310$, $X_{21}=155$, $\tau=91$. Für $671=11\cdot61$ gilt $X_{54}=29524$, $X_{56}=7381$, $\tau=63$. Die Beweise hit31 und hit671 überprüfen auch den jeweils ersten Teilbarkeitstreffer. Beide Fälle widerlegen ein absolutes Wiedergewinnverbot. Keiner liefert einen Zyklus.

## Zwei gegenüberliegende Abschnitte

Für eine Rückkehr ab x über y seien P und Q die Offsets der beiden Teilwege. Dann
$$\gcd(x,P)=\gcd(x,y)=\gcd(y,Q).$$
Das folgt durch zweimaligen Transport und ist als cycleCut am Zyklus verifiziert. Speziell ab N gilt außerdem $\gcd(N,Q)=\gcd(N,y)$ wegen $Q=2^bN-3^t y$ und $3\nmid N$. Also muss jede verlorene oder erhaltene Primzahlpotenz in den beiden Offset-ggT mit N übereinstimmen. Bei einem inneren Vielfachen müssen beide Offsets durch N teilbar sein. Dies liefert einen echten Teilwegtest. Die Rekonstruktion des gesamten Endwerts m=1 führt dagegen auf G02 für festen Start und nach Existenzquantifizierung auf G03.

[Primfaktoren](COLLATZ_RUNDE32_P2_PRIMFAKTOREN.md) · [Ersttreffer](COLLATZ_RUNDE32_P6_ERSTWIEDERHERSTELLUNG.md) · [Experimente](COLLATZ_RUNDE32_P10_FALSIFIKATION.md)
