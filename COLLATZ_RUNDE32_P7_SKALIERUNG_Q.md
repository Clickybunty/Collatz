# Runde 32 · Rationale Schleifen und die Größe der Eins

**MATHEMATISCH BEWIESEN.** Für ein primitives Wort mit $G=2^A-3^k>0$ seien $B_i$ die Vollrotationszähler, $c=\gcd(B_0,G)$, $q=G/c$ und $Z_i=B_i/c$. Es gilt $2^{a_i}Z_{i+1}=3Z_i+q$. Wegen $\gcd(6,G)=1$ ist der ggT bei Rotation invariant. Alle Z sind ungerade und zu q teilerfremd. Ein Teiler aller Z teilt q, also ist der Gesamtinhalt 1. Benachbarte Z sind ebenfalls teilerfremd. Bei einer beliebig ganzzahlig skalierten Darstellung $(tZ,tq)$ ist der Inhalt t. Ist t gerade, sind die skalierten Zustände nicht mehr ungerade. Die Vergleichsrekursion mit festem Zusatz 1 ist nicht skaleninvariant.

## Was die Normierung noch erkennt

Setze $z=Z_0$ am Minimum $N_{\mathbb Q}=z/q$. Das Profil $(Z_i/z)$, seine Sehnen, relative Höhen, Vorzeichen und normierte Rekursion mit Zusatz $q/z$ bleiben unter gemeinsamer Skalierung gleich. Die gekürzten Nenner der Profilwerte lauten $z/\gcd(Z_i,z)$. Ihr kgV ist z, denn für jede Primzahl in z hat wenigstens ein Z Bewertung null. Schon der erste Nachfolger hat Nenner z. Kennt man zusätzlich das **exakte** Profil und die Tiefen, so gewinnt man
$$q=z(2^{a_i}r_{i+1}-3r_i)$$
zurück. Die Normierung verliert den absoluten gemeinsamen Maßstab t, doch sie verliert nicht den primitiven Zusatz q. Die Prüfung dieses vollständigen Ausdrucks auf 1 ist **ÄQUIVALENT ZU G03** für ein geschlossenes Wort.

Aus $2^{S_i}Z_i=3^iz+qP_i$ folgt $\gcd(Z_i,z)=\gcd(P_i,z)$. Ebenso gilt für Sehnen modulo $m\mid z$
$$\gcd(Z_j-Z_i,m)=\gcd(2^{S_i}P_j-2^{S_j}P_i,m)$$
mit Beträgen bei negativen Werten. Die Faktoren q und 2 sind Einheiten. Daher erkennen reine Teilbarkeitsmuster den Zusatz bei festem Startmodul nicht. Gerichtete Reste tragen q als Faktor und liefern für die erste Kante schon $q\bmod z$. Bei rationalem Minimum über 1 gilt $0<q<z$, also ist dieser Rest eindeutig. Die Annahme des bekannten vollständigen Zählerstarts darf nicht unbemerkt als unabhängige Eingabe dienen.

## Kontrollfall und lokale Ausschlüsse

Für 113 sind $G=5$, $Z=(19,31,49)$, $q=5$. Die Rohwerte sind 62,98,152. Nach Teilung durch 2,2,8 erhält man 31,49,19. Die ggT relativ zu 19 sind 19,1,1,19, die Profilnenner 1,19,19,1. Die benachbarten ggT sind 1. Das Profil erfüllt alle homogenen Dreiecke mit $r=(1,31/19,49/19)$ und Zusatz 5/19. Mit Zusatz 1 ergibt der Start 19 dagegen 58 und den Nachfolger 29. Im ursprünglichen rationalen Modell ist die Breite 6, die gemeinsame Einserstrecke verlangt ganzzahlig mindestens 10. Das erzwingt $q>1$ ohne Auswertung von $P_k\bmod G$.

Allgemein gelten für r Anfangseinsen vor einem Abstieg $v_2(z+q)=r+1$ und $q(N_{\mathbb Q}+1)\ge2^{r+1}$. Denn $(Z_i+q)$ wird bei Einsen mit 3/2 multipliziert und am Abstieg hat $Z_r+q$ Bewertung 1, da $3Z_r+q$ durch 4 teilbar ist und $2Z_r$ Bewertung 1 hat. Somit erzwingt schon $H_{HH}+1<2^{r+1}$ den Nenner größer eins. Das erweitert die D03-Darstellung, ist als Ausschluss bei q=1 gegenüber D03 redundant.

**Unendliche Teilklasse.** Nimm $1^{k-1}b$ mit $A=\lceil k\log_2 3\rceil$, $b=A-k+1$ und $11/10<2^A/3^k<6/5$. Solche k gibt es unbeschränkt durch die irrationale Drehung aus P3 (beliebig feines Netz durch kleine Schritte). Das Wort ist primitiv. Sein rationaler Start $(3^k-2^k)/G$ liegt für große k zwischen 1 und 10 und ist das Minimum. Die vorherige Schranke liefert $q>2^k/11$. Dies ist eine quantitative Nenneruntergrenze ohne Primfaktorisierung von G. Die Ganzzahlklasse scheitert auch an min900. Keine neue Trennung vom gesamten Testbestand.

Bei beliebigem q ergibt die skalierte Laufbreite $qW$ die alten [Untergrenzen aus Runde 30](COLLATZ_RUNDE30_P4_TEILBARKEIT.md). Die neue ggT-Schicht braucht für ein rationales Gegenmodell z statt eines beliebig gewählten ganzzahligen N. Das ist der Grund, weshalb man das Kontrollmodell nicht als Widerlegung der Intervall- und Ankerbedingungen bei festem N lesen darf.
