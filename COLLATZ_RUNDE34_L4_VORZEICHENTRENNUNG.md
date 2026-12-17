# L4 · Beide Alternativen sind realisiert

**Existenzsatz im Profil B.** Schon zwei Hälften minimaler Länge zwei genügen. Beide unten angegebenen primitiven Wörter bestehen das [Vergleichsbudget](COLLATZ_RUNDE34_VERGLEICHSGRUNDLAGE.md). Die vier inneren Gleichungen sind die einzigen zur Fehlerprojektion verwendeten Schritte. Die vollständigen Wörter und Vorprüfungen stehen in [A](research/round34/A.json) und [B](research/round34/B.json), sämtliche gemeinsamen Pfade in den [Zertifikaten](research/round34/certificates.json).

| Merkmal | Fall A | Fall B |
|---|---:|---:|
| N | 37103 | 16367 |
| Start i, Summe davor |75,116|80,126|
| Kontext mit Fenster in Klammern |1 (1313) 2|4 (1221) 2|
| Fehlerfolge |e,g,e,g|e,g,g,e|
| Schnittindex |77|82|
| k, Gesamtsumme |306,485|306,485|
| M |24398193571188076142|2398081806904436129|
| maximales M02-Erfordernis |2324522934|258280326|
| erster falscher Präfixindex |13|12|

Der Schnittindex 77 in A gehört zu einem anderen Wort als der alte Start 77. Im Folgenden bezeichnet (Start, Schrittweite, Anzahl) jeweils eine vollständige arithmetische Folge ab dem Start.

| Stelle | A | B |
|---|---|---|
|0|(271667,12,15)|(28447,12,4)|
|1|(407501,48,6)|(42665,24,3)|
|2|(152819,12,8)|(31993,24,3)|
|3|(229229,48,3)|(23995,12,4)|
|4|(85961,24,3)|(35993,24,3)|

## Alle fünf Anforderungen

A hat die exakten Hälften (271763,407645,152867) und (152819,229229,85961). B hat (28459,42689,32017) und (31993,23995,35993). Die Paare der Schnittwerte sind jeweils verschieden. In jeder Hälfte gibt es genau diesen einen Nullweg.

Bei getrennten Kanten ergibt L2 in A (271667,407501,152819,229229,85961) mit (0,48,0,0), in B (28447,42689,32017,24019,36041) mit (36,0,24,24). Die Identifikation des mittleren Zustands bleibt bestehen.

$$S_A=\{(-144,0),(-48,-144),(48,-288),(-216,192),(-120,48),(-24,-96)\}.$$
$$S_B=\{(-12,72),(48,-72)\}.$$

In A bezeugen (48,−288) und (−216,192) die beiden positiven Koordinaten, in B die zweite bzw. erste Zeile. Keine Zeile besteht beide Prüfungen. Die Ableitungen stehen in [Fall A](COLLATZ_RUNDE34_GEWICHTETE_POSITIVITAET.md) und [Fall B](COLLATZ_RUNDE34_DISKRETE_TRENNUNG.md). Ein tatsächlicher Zyklus lieferte e=g=0 und ist unter diesen Eingaben unmöglich.

## Aufwand und Auswahl

| gezählte Arbeit | A | B |
|---|---:|---:|
| vollständige Fünfertupel |6480|432|
| davon bei unabhängigen Fehlern nichtnegativ |78|2|
| Anfangstripel bei deterministischer Ergänzung |720|36|
| gemeinsame Wege und verschiedene Fehlerpaare |6|2|
| direkte exakte Testschritte ab allen linken Starts |18|6|
| Zertifikat nach Reduktion |1 Gewicht, 6 Skalarprodukte|2 Zweige, 1 Mittelwert|

Die direkte Fortsetzung verwirft diese beiden Fälle mit erheblich weniger getesteten Übergängen. Die Urkunde zeigt, welche Information eine Relaxation verliert. Die Suchkosten zählen keine einheitlichen Maschinenoperationen.

[Entdeckung](suche_runde34.py) bis einschließlich Versuch 27529 (nullbasiert) ergab 10369 zulässige Boxgrößen, 4364 bestandene Einzelwegtests, 3588 nach L2 und Ausschluss gemeinsamer Nullwege. Es gab 330 lokale A- und 100 B-Treffer vor vollständiger Wortergänzung. Die Zahlen betreffen gezogene Konfigurationen, ohne Deduplizierung. Die lokale Vorliste wurde bis zur Quote von 100 je Typ gefüllt, davon je die ersten 100 zur Auswahl behalten. Die Fortsetzung wurde anschließend separat ausgeführt. Nur für die ausgewählten vollständigen Wörter wird Ebene B beansprucht.

Die erste Ergänzung von Versuch 2274 hatte einen durch drei teilbaren Anker und wurde ausgesondert. Bei 6761 war zunächst die letzte Tiefe 2 unverträglich. Als zusätzliche Auswahl wurde Tiefe 3 am Ende verlangt. [Endgültige Konstruktion](wort_runde34.py) verwendet die Versuche 3184 und 6761, erfolgreiche Ergänzungsindizes 101 und 492. Die Protokollfilter blieben unverändert. Die Lücke vom Ende des exakten Anfangs bis zur ersten Kontextstelle umfasst über 60 Schritte. Beide Endaktionen wurden nur modulo 35 verglichen. Kein G02- oder G03-Test steuert den inneren Beweis.
