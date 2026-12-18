# Die verbleibende Trennung

**E.** Beide Fälle sind offen. Eine gemeinsame hinreichende Aussage mit endlichem Suchraum je Länge lässt sich ohne angenommene Zyklusschließung so formulieren.

Wähle $\ell>20000$, positive Tiefen bis zum ersten Schnitt, $N>206178386$, ungerade, dreierfrei, $N\equiv3\bmod4$, $10\,\mathrm{bit}(N)<\ell$. Verlange die binäre Startklasse und verschiedene $x_i$ für $0\le i<\ell$. Die Klasse legt den vollständigen Weg fest. Beschränke die Kandidaten auf

$$0<D_\ell N\le M_\ell,\qquad
2^{9A_\ell}(N-3)\le3^{9\ell}(N+6\lceil\ell/2\rceil-3),$$

mit $M_\ell$ aus der oberen Wortfolge. Beide Bedingungen sind bei Nichtabstieg notwendig. Pro Länge sind $N\le M_\ell$, $2^{A_\ell}\le3^\ell+M_\ell$ und alle Tiefen endlich begrenzt. Wegen $A_\ell>\ell$ und der Bitgrenze existiert je Wort höchstens ein zulässiger kleiner Vertreter.

**Gemeinsames hinreichendes Ziel.** Zeige $B_\ell<D_\ell N$ für solche Kandidaten, oder bei positivem Rest beweise, dass keine kompatible primitive H2-Ergänzung existiert. Im zweiten Ansatz ist der Fall $B_\ell=D_\ell N$ eigenständig auszuschließen. Bei positivem Rest und einer inneren Kollision darf man den Kandidaten für primitive Fortsetzung streichen. Ein Nullrest unter den genannten Bedingungen wäre bereits ein echter zusätzlicher Zyklus. Somit enthält dieser Zweig die unvermeidbare Gleichheitsfrage. Die starke Forderung ohne Ergänzungsfilter könnte über das Zyklusziel hinausgehen.

**Zuerst angreifen.** Teile nach $t_i=\lfloor i\log_2 3\rfloor-A_i$. Für jeden Schwellenwert T liegen Starts mit $t_i\le T$ unter $2^{T+1}(N+\ell/3)$. Gleiche b-Tiefenfenster mit $2^{S+1}$ über dieser Höhe können dort höchstens einmal beginnen. Bei festem Vektor $(t_i,\ldots,t_{i+b})$ bleiben höchstens b+1 verschiedene Fenster, da die Abrundungsdifferenzen nur b+1 Muster haben. Diese bedingte Zählung folgt wie im [Packungsbeweis](COLLATZ_RUNDE41_KOMPENSATION.md). Gesucht ist eine Schranke für die Zahl gemeinsam vorkommender solcher Vektoren unter den beiden Randklassen. Zu viele frei zugelassene Vektoren machen die Zählung wirkungslos.

Bei dünn besetzten oberen Schichten sollte umgekehrt ein unterer Preis für den Übergang in tiefe Schichten gegen die Rückwärtsklasse geprüft werden. Kleine d bleiben der kritische Bereich. Weder die Minimalperiode noch das Rangprodukt erzwingen bisher die notwendige Trennung. Ein allgemein kleinster unabhängiger Lemmasatz ist nicht bekannt.
