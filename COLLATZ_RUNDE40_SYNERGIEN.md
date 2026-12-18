# P11 · Welche Bedingungen gemeinsam wirken

Die [332 Datensätze](COLLATZ_BEDINGUNGSKATALOG.md) umfassen auch Identitäten, Definitionen, Modellvergleiche und offene Ziele. Sie sind keine 332 unabhängigen Aussagen. Folgende Einteilung orientiert sich an den tatsächlich benötigten gemeinsamen Variablen.

|Bestand|Anschluss an Runde 40|Grenze|
|---|---|---|
|legacy und core, STEP und affine Wörter|G · $2^A(x_k-N)=B-DN$, zugleich $4^kN( Q_k-2^{A-2k})$|gleicher Rest|
|Extrem- und Häufigkeitsbedingungen bis 23|B · sortierte Rangschranken für d und t, M in der Varianzgrenze|kein universelles kleines M|
|24 bis 26|G · logarithmischer statt goldener Winkel, inverse statt direkter Referenz, exakte Marken über markHit|Phase allein prüft keine Teilbarkeit von B|
|27 bis 33|A/B · Matveev und Farey begrenzen k relativ zu N, exakte Schrittfehler bestimmen die Bezugswahl|keine Obergrenze für k aus dem Mindestwert|
|34 und 35|B · V2 begrenzt alle Zustände und Bilder, beide Anker erforderlich für die hier verwendete Rechnung|freie Relaxationen dürfen Höhen verlieren|
|36 und 37|C · H impliziert H2, Fensterreservierung und Preislogik schützen echte Zeugen|ein Intervalltreffer kann eine Produktlücke verdecken|
|38|A · JointCover, Paarprüfung und semantic29 jetzt im Hauptimport|keine allgemeine Vollständigkeit des Suchprogramms|
|39|A/B · logBarrier plus V2 plus Primzahlpotenzen liefern die Rekonstruktionsschwelle|kann mehrere ungeordnete Umläufe ergeben|
|40|B/G · nur eine gemeinsame Restwahl nötig, Koeffizienten reduzieren den Modulbereich|gemeinsame Wahl allgemein ausschließen bleibt offen|

**Logische Folgerung.** Wenn ein N tatsächlich nach endlich vielen Schritten fällt, kann keine H3-Ergänzung mit diesem Minimum existieren, selbst wenn der Abstieg erst nach dem getesteten Fenster liegt. Denn die [Rekonstruktion](COLLATZ_RUNDE40_EIGENE_ANSATZE.md) erzwingt eine Permutation innerhalb der gewählten Werte. Schon ein Abstieg widerlegt diese Invarianz. Dieser Schluss setzt keinen universellen Abstieg voraus.

**Prioritäten beim Prüfen.** Zuerst Längen-, Anker-, geordnete Rest- und Rangtests. Danach verbrauchte Werte und erzwungene Kanten gemeinsam streichen. Für identische freie Variablen die restlichen Häufigkeiten behandeln. Die 81er-Bilanz kann sich bei vollständig korrekter vierstelliger Vergangenheit bereits ergeben. Der p≥5-Test behält diese automatische Verschiebung nicht, weil 3 dort invertierbar ist. Kein Transfer eines minimalen Konflikts aus freien Listen ohne Nachweis der V2-Einbettung.
