# Strategische Forschungsberatung vor Runde 34

Für Stevan Menicanin und die Forschungskoordination · [Stand nach Runde 33](UEBERGABE_AN_CHATGPT_RUNDE_33.md) · Vorlage zur Freigabe

**Empfehlung.** Zuerst klären, ob in einem gemischten Fenster jede Fehlerkomponente einzeln ein zulässiges Vorzeichen erreichen kann, während alle gemeinsamen Belegungen scheitern. Genau dann zeigt die Rechnung einen Konflikt, den keine einzelne Fehlerschranke erkennt. Erst nach diesem Nachweis lohnt sich die Suche nach einer unendlichen Familie.

Die [mathematische Anlage](COLLATZ_RUNDE34_STRATEGIEVORSCHLAG.md) enthält die Vorrechnungen, fünf Vorschläge L1 bis L5 und die Grenzen der Beweismethoden. Die folgende Auswahl legt fest, was bei einer späteren Durchführung jeweils als Erfolg zählen würde.

## Was Schnitt 77 bereits entscheidet

Beim [alten Beispiel](COLLATZ_RUNDE33_PLUS_EINS_GITTER.md) genügt eine einzige Zahl. Der größte gemeinsame Fehler ist −12. Der scharfe Zeuge ist $(5147,7715,11567)$. Mit getrennten Fehlern liefert $(5147,7727,11591)$ dagegen $(12,0)$. Das zeigt die Wirkung der Kopplung. Der Anker 4991 scheitert allerdings schon bei Schrittindex 6. Für einen Vorteil gegenüber der Anfangsprüfung fehlt damit der Nachweis.

Die sechs Gegenzeugen der Anlage zeigen, welche Endbedingungen in der dort gewählten Zerlegung gebraucht werden. Wer die Domäne des Mittelzustands wieder einschränkt, muss die Minimalität erneut prüfen.

### Ergänzung zu L1 für alle gleichen Tiefen

Die Endpunktrechnung liefert auch für $D>3$ ein scharfes Maximum ohne zusätzliche Obergrenze für x. Setze wie in L1 $q=\operatorname{kgV}(h,D+3)$ und $\delta=q\lfloor(U-L)/q\rfloor$. Unter ausschließlich den gerundeten Endgrenzen, der gemeinsamen Endklasse und ganzzahligem Mittelzustand gilt

$$\max(1+e)=
\begin{cases}
(D-3)L+D^2\delta/(D+3),&D<3,\\
(D-3)U+9\delta/(D+3),&D>3.
\end{cases}$$

Denn $d=z-x$ ist ein Vielfaches von q und höchstens $\delta$. Für $D<3$ verwende $(D-3)x+D^2d/(D+3)$, für $D>3$ verwende $(D-3)z+9d/(D+3)$. Die Paare $(L,L+\delta)$ bzw. $(U-\delta,U)$ erreichen die Grenzen. In beiden Fällen ist $y=x+Dd/(D+3)$ ganzzahlig und erfüllt beide Schritte mit demselben Fehler. Zusätzliche Domänen können die Gleichheitsfälle entfernen. Die obere Schranke bleibt gültig.

## Vergleichsprofil für L4

Fixiere vor dem Versuch Wort, Rotation, Minimumskandidat N, Schnitt $u<v<w$ und alle geprüften Moduli. Beide Hälften haben je zwei bis sechs Schritte und je mindestens zwei verschiedene Tiefen. Auch nach Einbeziehung der Kontextstellen bleibt mindestens ein Schritt außerhalb des Fensters frei.

* **Zustände.** Für $u\le i\le w$ verwende [Profil B](COLLATZ_RUNDE33_K2_INNERE_SCHNITTE.md) mit $S_i=\sum_{j<i}a_j$, $T_i=3^i/2^{S_i}$. Schneide die ungeraden ganzen Zahlen im Intervall $[\max(N+2,NT_i),NT_i(1+1/(3N))^i]$ mit $x_i\equiv(-1)^{a_{i-1}}\pmod3$ und $3x_i+1\equiv2^{a_i}\pmod{2^{a_i+1}}$. Auch der letzte Zustand erhält seine Ausgangsklasse. Die zugehörige Außengleichung bleibt frei.
* **Fehler.** Setze $e_i=2^{a_i}x_{i+1}-3x_i-1$ für $u\le i<w$. Verbinde zwei Schritte gleicher Tiefe bei Indexabstand höchstens drei. In jeder Zusammenhangskomponente gilt ein gemeinsamer Fehler. Mindestens zwei Komponenten müssen beide Seiten berühren. Zum Vergleich entferne allein die Kanten mit $i<v\le j$ und bilde die Komponenten neu. Dabei bleibt $x_v$ gemeinsam.
* **Unabhängige Vorprüfung.** Für die stärkere Wertung gelten sämtliche Filter aus dem [offenen Lemma](COLLATZ_RUNDE33_FEHLENDES_LEMMA.md), einschließlich zwölf korrekter Anfangsschritte, D03, M02, Einsenläufen bis sechs, Bilanz und Endresten modulo 5 und 7. Die genaue M02-Variante und die endliche Suchmenge vor dem Lauf festhalten. Treffer ohne diese Vorprüfung getrennt als lokale Beispiele ausweisen. Keine Rückkehrhülle oder exakte Schließungsrechnung in die Zustandsmengen einbauen.

## Welche Nachweise ein Treffer braucht

| Prüfung | Erforderlicher Beleg |
|---|---|
| Einzelwege | Je ein exakter Weg, zunächst mit unabhängigem Schnittzustand. Die Mengen der möglichen exakten Schnittwerte müssen disjunkt sein, sonst existiert ein gemeinsamer Nullzeuge. |
| Getrennte Komponenten | Ein vollständiger Weg mit gemeinsamem Schnittzustand und allen Fehlern nichtnegativ. L2 genügt nur ohne verbleibende Fehlerbindungen. |
| Gekoppelte Komponenten vor dem Vorzeichentest | Mindestens zwei verschiedene Tupel in S mit Zustandszeugen. Für jede Koordinate mindestens ein Zeuge mit nichtnegativem Wert. |
| Gemeinsamer Ausschluss | Vollständige Abdeckung aller Belegungen durch eine der beiden Methoden unten. Eine Stichprobe negativer Tupel genügt hier nie. |

**Fall A.** Ein rationales nichtnegatives Gewicht trennt ganz S strikt vom positiven Orthanten einschließlich Rand. Die Koordinatenzeugen erzwingen schon mindestens zwei positive Koeffizienten. Kontrollpaar $(-24,12),(12,-24)$ mit Gewicht $(1,1)$ und Maximum −12.

**Fall B.** Eine rationale konvexe Kombination erreichbarer Tupel liegt im Orthanten. Damit scheidet jedes einzelne trennende Gewicht aus. Alle Restzweige vollständig auflisten und einzeln ausschließen. Kontrollpaar $(-12,12),(12,-12)$ mit Mittelwert null. Ein erfolgloser Optimierungslauf beweist Fall B nicht.

Zu jedem Versuch die Größen der Zustandsmengen, Kosten der vollständigen Projektion und Kosten des direkten exakten Vergleichs erfassen. Der direkte Test kann vom linken Rand aus jeden Start deterministisch fortsetzen. Eine kleinere Beweisurkunde und eine schnellere Suche sind getrennt zu bewerten.

## Reihenfolge und Abbruchkriterien

1. L1 und L2 an Schnitt 77 reproduzieren. Beide abstrakten Kontrollpaare durch dieselbe Zertifikatsprüfung schicken.
2. L4 zuerst lokal prüfen und die stärkere Wertung getrennt führen. Bei leerem S liegt der Konflikt schon vor der Vorzeichenprüfung. Bei einem Nullzeugen endet der Versuch für dieses Fenster.
3. Mit L3 nach kurzen Beweisen suchen. Ein Budget unter der kleinsten positiven Gitterstufe erzwingt null. Wer bereits voraussetzt, dass die betreffenden Fehler nicht gemeinsam null sein können, hat den exakten Weg schon ausgeschlossen.
4. L5 erst auf ein geprüftes Beispiel anwenden. Mindesthöhe, Präfix, Laufstruktur und Bilanz für jede Fortsetzung neu begründen. Bei festem Wort mit $\rho>1$ geht die obere Bilanzgrenze für wachsende N gegen eins. Eine unbeschränkte Familie braucht daher wechselnde Wörter.

**Entscheidungsgrenze.** Ein lokaler Treffer beantwortet die Frage nach dem Zusammenwirken mehrerer Vorzeichen. Eine erschöpfende erfolglose Suche entscheidet lediglich den dokumentierten Bereich. Weder Ergebnis liefert eine allgemeine Rückkehrbarriere bei 100 Prozent. Dafür müsste man zeigen, dass die geprüften Konflikte alle verbleibenden Wort-Anker-Paare erfassen. Die Frage divergenter Bahnen bleibt separat offen.
