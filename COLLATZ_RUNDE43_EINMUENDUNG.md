# Von Operationsblöcken zu Progressionen

Für positive Tiefen a₁,…,aᵢ setze A₀=C₀=0 und Aⱼ₊₁=Aⱼ+aⱼ₊₁, Cⱼ₊₁=3Cⱼ+2^Aⱼ. Dann 2^Aⱼ xⱼ=3^j n+Cⱼ. Das Wort gilt genau für

    n ≡ (2^Aᵢ−Cᵢ)·(3^i)^(−1) modulo 2^(Aᵢ+1).

Das Endbild ist dann ungerade. Durch Rücklesen der Gleichung folgen alle vollständigen Zweierbewertungen, siehe [maskIff](formal/lean/CollatzFormal/Mask.lean). Abstieg ist genau bei 2^Aⱼ>3^j und n≥⌊Cⱼ/(2^Aⱼ−3^j)⌋+1 möglich. Leere Wörter liefern keinen strikten Abstieg. Klassische Teilblöcke enden eventuell gerade. Ein kleineres gerades Ende darf man weiter halbieren. Die klassische Umkehr hat stets 2y und genau für y≡4 modulo 6 auch (y−1)/3. Beliebige Richtungswechsel verbinden schwach zusammenhängende Punkte und reduzieren sich nach [Transitivität](COLLATZ_RUNDE43_INDUKTION.md) auf zwei Vorwärtswege. Die Normalisierung erhält keine vorgeschriebene klassische Weglänge.

## Gemeinsame Formel

Für die Vorwärtssumme A und den Offset C sowie ein Rückwort in Vorwärtsordnung mit b Schritten, Summe S und Offset B gilt

    y=(3^i n+C)/2^A,   z=(2^S y−B)/3^b,
    Qz=Pn+E,   P=2^S 3^i, Q=2^A 3^b, E=2^S C−2^A B.

Nach der binären Bedingung ist nur noch 3^b | Pn+E nötig. Bei g=3^min(i,b) muss g|E gelten. Dann n≡−(E/g)(P/g)^(−1) modulo 3^max(b−i,0), bei Modul eins ohne Zusatzbedingung. Die Kopplung mit dem binären Rest erfolgt per CRT. Positive Ganzzahligkeit sichert alle Zwischenwerte über [certificate](formal/lean/CollatzFormal/Synthesis42.lean).

Setze L=max(2,⌊−E/P⌋+1). Für P<Q erhöhe L auf mindestens ⌊E/(Q−P)⌋+1. Für P=Q verlange E<0. Für P>Q verlange zusätzlich n≤⌊(−E−1)/(P−Q)⌋. Der erste Vertreter der gemeinsamen Klasse a modulo M ist L+((a−L) mod M). Damit sind leere, endliche und unendliche Trefferbereiche getrennt. Bei i=0 erhält man den rein inversen Fall (2^S−3^b)n<B<2^S n. Für b=0 erhält man Abstieg. Gleichheit der Steigungen allein genügt nicht, wie [Runde 42](COLLATZ_RUNDE42_BIDIREKTIONAL.md) mit z=n−4 zeigt.

## Neue Familie durch drei teilbarer Quellen

Für n=1731+2916t, t≥0, gilt y=(3n+1)/2 ungerade. Das Wort (1,1,1,1,1,2,3) hat S=10, B=2123. Daraus

    z=(1024y−2123)/2187=(512n−537)/729=1215+2048t.

Es gilt 0<z<n und U^7(z)=U(n). Jedes n hat v₃(n)=1. Rein inverse U-Wege ab n sind ausgeschlossen. Auf der Teilklasse 302079 modulo 746496 sind sogar alle Zeugen bis sechs ab der Tabellenschwelle ausgeschlossen, wie die vollständige Klassifikation von Runde 42 und der Vertreter 302079 zeigen. Die neue Familie ist dort echt zusätzlich. Die übrigen Mitglieder dürfen früher getroffen werden.
