# P8 und P11 · Welche Geometrie die Abbildung trägt

**Mathematische Trennung.** Ein ungerader Kurzschritt sendet n auf $3n/2+1/2$, mit relativem Faktor $3/2+1/(2n)$. Weitere Halbierungen ändern die logarithmische Phase um ganze Umdrehungen. Im logarithmischen Lift ist der von n abhängige Zusatz immer positiv und streng fallend. Eine Zeichnung auf einer logarithmischen Spirale entsteht etwa durch frei gewählte Radien $e^{ct}$ und Winkel $2\pi\theta_t$. c ist kein Parameter der Zahlendynamik. Auch das [Goldwinkelbild aus R24](COLLATZ_GEOMETRISCHE_STRUKTUREN_RUNDE_24.md) erklärt Fibonacci-Arme für alle ganzen Zahlen. Die visuelle Form eines Blatts, einer Welle oder Blüte liefert keine arithmetische Forderung.

Intrinsisch sind die gerichteten Verzweigungen der Umkehrrelation. Für ein ungerades Ziel z ist $x=(2^az-1)/3$ genau dann ganz, wenn $2^az\equiv1\bmod3$. Je zwei aufeinanderfolgende zulässige Exponenten erzeugen die Relation $x'=4x+1$. Das ist die Selbstähnlichkeit eines Urbildastes. Aus dieser Relation folgt weder eine fraktale Dimension der ganzen Bahn noch eine neue Erhaltungsgleichung. Die 12/17/29-Kodierung ist eine mathematische Beschreibung wiederkehrender Muster mit nachweisbarer Belastung über [P15](COLLATZ_RUNDE48_ERZWUNGENE_ERWEITERUNG.md).

![Grundphase, sichtbare Korrektur und getrenntes ganzzahliges Beispiel](research/round48/phase.svg)

[Erzeuger](tools48/figure.py). Oben stehen 665 Reste von $i\log_2 3$ hinter den tatsächlichen Phasen des rationalen Modells III. Die Abweichung ist im oberen Maßstab kleiner als ein Pixel. Die Mitte zeigt deshalb die kumulierte Korrektur separat, beginnend bei null. Die Klassifikation der 47 Treffer und 273 hohen Quellen nutzt ganze Zähler. Die Gleitkommazahlen dienen nur der Darstellung. Unten steht das unabhängige Ankerbeispiel aus P9. Das Kreuz zeigt die ausgeschlossene niedrige Wahl für diese Zeitposition bei festem Wort. Die Achse ist dort die reduzierte Höhe, kein logarithmischer Winkel. Die Grafik beweist keine Existenz einer ganzen Periode.

**Fourier-Kontrolle.** Für $z_i=e^{2\pi im\theta_i}$, $w=e^{2\pi im\log_2 3}$ und ganzes $m\ne0$ liefert zyklisches Teleskopieren
$$(1-w)\sum z_i=w\sum z_i(e^{2\pi im\delta_i}-1),\qquad
|\sum z_i|\le2\pi |m| K/(\ln2\,|1-w|).$$
w ist ungleich eins. Dies kontrolliert Unwuchten einzelner Frequenzen. Nahe Resonanzen ist die Schranke schwach. Sie benutzt die Logschritte und zeigt ohne zusätzliche Gitterinformation keinen neuen Ausschluss. Eine gleichverteilte oder quasiperiodische ungestörte Rotation darf nicht als Hypothese über einen endlichen Zyklus eingesetzt werden.
