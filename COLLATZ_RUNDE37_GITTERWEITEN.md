# 12, 24 und 48 bezeichnen verschiedene Größen

## Allgemeine Einheit

Bei fester Eingangs- und Ausgangstiefe p,a ist $2^p x\equiv1\bmod3$ und $3x+1\equiv2^a\bmod2^{a+1}$. Die Inversen und der chinesische Restsatz geben genau eine Klasse mit Schritt $g_a=3\cdot2^{a+1}$. Zwei Nachbarn im unbeschnittenen Gitter erreichen diese Differenz. Für eine Modellkante mit gültigen Endklassen ist $e=2^ay-3x-1$ wegen ungeradem y durch $2^{a+1}$ und wegen der Eingangsklasse von y durch 3 teilbar. Bei freier Verschiebung beider Enden um ihre Gitterweiten ändert sich e um $g_a(2^b v-3u)$ bei Folgetiefe b. Der ggT von $2^b$ und 3 ist eins. Unbeschränkt ist die Einheit also scharf.

Allgemein ist ein linearer ganzzahliger Ausdruck auf einem affinen Parameterverband genau dann überall durch $3\cdot2^r$ teilbar, wenn Basiswert und alle Generatorbilder es sind. In einer beschnittenen Box gilt der Test hinreichend. Notwendig ist er dort nur für tatsächlich erzeugte Differenzen. Schärfe als ggT verlangt noch keinen erreichbaren Wert in Höhe dieses ggT.

## 103 · Mittelwertabstand

1619−1607=12 ist der Abstand zweier alternativer Schnittwerte, genau ein Schritt der Liste mit Ausgangstiefe 1. Das ist keine Bilanz. Die Nichtnullheit folgt aus den verschiedenen erzwungenen Einzelwerten. [Fehlergleichungen und Weglassproben](COLLATZ_RUNDE37_M3_TIEFENBINDUNG.md).

## 66943 · Teilbilanz

Bei 1221 wiederholen sich e,g,g,e. Also ist $D^*=-2(e+g)$ durch 24 teilbar. [K1](COLLATZ_RUNDE36_K1_PHASE.md) gibt für $t=D^*/24$ die Phase $c-b\equiv10(t+1)\bmod24$ bei $-7\le c-b\le5$. Für t=0 liegen die nächsten Vertreter bei −14 und 10. Die [16 Wege](research/round36/gap.json) erreichen beide Nachbarn ±24. Ohne die Spanne wäre die Phase allein kein Hindernis.

## 81007 · Eine zusätzliche Verdopplung mit erreichbarer Null

Maßgeblich ist 14Achain aus den [Daten von Runde 35](research/round35/certificates.json), innen 1212. Die fünf Startwerte sind 722419, 1083641, 812731, 1219097, 914329, die Schritte 12,24,12,24,24. Indizes a,b,c,d,f beginnen bei null und enden bei 8,5,8,6,5. Aus Gleichheit der wiederholten Fehler folgt
$$2+4b-3a=4d-3c,\qquad 2c-3b=1+4f-3d.$$
Damit ist b−d gleich 1 modulo 3 und ungerade. Es bleiben −5 und 1. Im ersten Fall ist $c=2f-7\le3$ und $a=c-6<0$. Also $b-d=1,\ c=2+2f,\ a=4+2f$. Aus $e=24+48b-36a,\ g=48c-72b$ folgt
$$D^*=-2(e+g)=48(5+b+3f-2c).$$
[Lean phase48](formal/lean/CollatzFormal/Memory37.lean) benötigt nur vier Indexschranken in Gruppen und die Gleichungen. Die direkte Nachprüfung ergibt $48\{0,1,2,3,4,5,6\}$. Bei (722491,1083665,812779,1219097,914353) ist der Wert 48, bei (722515,1083665,812803,1219097,914377) null mit Fehlern −216 und 216. 48 ist der kleinste positive Wert. Eine allgemeine Mindestdistanz 48 zur Null ist widerlegt.

## Wann 12 ausfällt

Verschiedene Ausgangsphasen erlauben schon 5 und 7 mit Abstand 2. Die exakte Quellklasse x=7 bei Tiefe eins zusammen mit y=9 ohne dessen Eingangsrest ergibt e=−4. Bei korrekten Klassen ist etwa x=7, y=17 zulässig (Ausgangstiefe von y gleich zwei), e=12. Damit sind weder 24 noch 48 universell. Eine Normierung in Zwölfern ist in den gerichteten Gittern möglich, die semantischen Unterschiede bleiben.
