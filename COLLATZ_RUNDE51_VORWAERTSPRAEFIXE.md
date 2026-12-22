# Tatsächlicher Hinweg und freie Fortsetzung

C halbiert gerade n und setzt ungerade auf 3n+1. T halbiert auch das ungerade Ergebnis sofort einmal. U entfernt bei ungeradem n alle a=v₂(3n+1) Zweien. Ein U-Schritt braucht a T-Schritte oder a+1 C-Schritte. Für einen primitiven Umlauf wählen wir x₀=xₖ=N>1 minimal, k verschiedene ungerade Quellen, aᵢ wie oben, Sⱼ=Σ_{i<j}aᵢ, A=Sₖ, G=2^A−3^k und K=ln(2^A/3^k). Kein Ziel ist durch drei teilbar. Am Minimum muss a₀=1 gelten, also N≡3 mod 4.

Für jeden echten Abschnitt folgt durch Multiplikation der nächsten Kante mit 2^Sᵢ induktiv 2^Sⱼ xⱼ=3^jN+Bⱼ mit B₀=0 und Bᵢ₊₁=3Bᵢ+2^Sᵢ. Für t=k−j, s=A−Sⱼ, R=2^s N−3^t xⱼ und lokal neu gestartetes B gilt daher
$$B_k-GN=2^{S_j}(B_{Rest}-R)=2^A(x_k-N).$$
Die letzte Gleichheit benötigt tatsächliche Kanten. Für ein symbolisches Wort gilt sie mit rational fortgerechneten Zuständen, ohne Garantie der Bewertungen. Ist B_Rest=R und N ungerade, erzwingt Rückwärtsreduktion modulo 3 die letzte Division, dann rekursiv alle anderen. Äquivalent erzwingt Vorwärtsreduktion jede Zweierdivision, die nächste ungerade Quelle folgt jeweils aus der nächsten Gleichung modulo zwei. Geschlossenheit allein garantiert keine Primitivität.

**Testoberraum.** Bei kumulativen Resttiefen mᵢ muss für 0<i<t gelten
$$2^{m_i}N^{i+1}≤x_j(3N+1)^i,\qquad 3^{t-i}<2^{s-m_i}.$$
Die erste Bedingung folgt durch Begrenzung jedes Faktors 3+1/x von oben, die zweite durch positive Restkorrektur zum Minimum. Die tatsächliche Höhe ist zusätzlich ≤(3/2)^i(xⱼ+1)−1. Gelockerte Belegungen koppeln diese notwendigen Tests nur teilweise. Eine solche Belegung ist keine Bahn. Eine rationale Schleife mit positiven Tiefen erfüllt die Produktgleichung, kann aber die ganzzahligen Masken verletzen.

Daten in [branches.json](research/round51/branches.json). Der Suchlauf beendet sich nach zwölf Treffern einschließlich einer erneut auftretenden Kontrolle. Keine statistische Stichprobe.
