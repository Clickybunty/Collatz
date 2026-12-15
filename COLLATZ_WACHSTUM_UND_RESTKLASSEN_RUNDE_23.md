# Runde 23 · Wiederholungen, Abstände und Hebungskosten

## Gemeinsame Maske, getrennte Werte

Für eine positive U-Maske der Länge l mit Summe S und Zähler B liegen alle ungeraden Starts in einer Klasse $m+2^{S+1}t$, $t\ge0$. Für zwei verschiedene solche Starts $x<y$ gilt mit derselben positiven ganzen Zahl d
$$
y-x=2^{S+1}d,\qquad U^l(y)-U^l(x)=2\cdot3^l d .
$$
Die erste Gleichung folgt aus [`classIff`](formal/lean/CollatzFormal/Lifts.lean). Die zweite ergibt sich durch Subtraktion der offenen Gleichungen. [`repeatGap`](formal/lean/CollatzFormal/GrowthMasks.lean) prüft beide unteren Abstände. Insbesondere bleibt die Ordnung der beiden Werte auf der ganzen synchronen Strecke erhalten. Eine Maskenwiederholung ist mit Injektivität vereinbar. Gleiche Anfangswerte wären unzulässig.

Bei p Vorkommen mit allen Starts und Enden im Intervall $[m_0,X]$ folgt
$$
(p-1)\max(2^{S+1},2\cdot3^l)\le X-m_0 .
$$
Das gilt auch bei zeitlicher Überlappung. Für ein kritisches Wort dominiert der Dreierabstand. In einem Fenster mit p Vorkommen ist daher $X\ge m_0+2(p-1)3^l$. Für ein vorgegebenes Alphabet von w möglichen l-Blöcken und L Stellen mit $L>l$ gibt es einen Block mit mindestens $\lceil(L-l)/w\rceil$ solchen Vorkommen, sofern alle betrachteten Startindizes $0,\ldots,L-l-1$ von diesem Alphabet erfasst werden. Die Voraussetzung darf bei einem unbeschränkten Exponentenalphabet nicht entfallen.

Für wiederholte b Paritätsbits der verkürzten Abbildung T gilt entsprechend die Startdifferenz $2^b d$ und die Enddifferenz $3^s d$ mit s Einsen. [`shortClass`](formal/lean/CollatzFormal/VisitCover.lean) prüft die notwendige Kongruenz. Sie ist zentral für die [Höhenzählung](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md).

## Zwei unabhängige Seiten einer Stelle

Sind an mehreren Stellen dieselben l vorhergehenden Exponenten und dieselben h nachfolgenden Exponenten mit Vorwärtssumme S festgelegt, so teilen sich die Mittelzustände eine Klasse modulo
$$
2^{S+1}3^l.
$$
Der Rückwärtsanteil folgt aus $2^A x\equiv B\bmod3^l$ für die gemeinsame Vorgeschichte. Der Vorwärtsanteil hängt nur von den kommenden Exponenten ab. Die Moduln sind teilerfremd. Bei p verschiedenen solchen Zuständen ist die Spannweite mindestens $(p-1)2^{S+1}3^l$. Werden nur die nachfolgenden Exponenten wiederholt, darf der Dreierfaktor hier nicht eingesetzt werden. Dies ist die nichtzyklische Anwendung der Kontextbedingungen aus den früheren Runden.

Lange Einsenfolgen am Anfang der Vorwärtsseite erzwingen den Rest $-1\bmod2^{h+1}$, am Ende der Rückwärtsseite $-1\bmod3^l$. Bei beidseitig durchlaufenden Einsen ist daher $x+1\ge2^{h+1}3^l$. Der Größenpreis ist deterministisch. Aus der Freiheit nach einem endlichen Kontext folgt keine Vermeidbarkeit für eine ganze unendliche Folge.

## Wiederholung des ersten Präfixes und tatsächliche Startgröße

Bei einer kritischen Stelle n gilt für ein erneut auftretendes Anfangswort der Länge l an Zeit t
$$
x_t\ge n+2^{S_l+1},\qquad x_{t+l}\ge x_l+2\cdot3^l .
$$
Wegen $x_t+1\le(n+1)(3/2)^t$ entsteht eine Mindestwartezeit $t\ge\log_{3/2}(1+2^{S_l+1}/(n+1))$. Die [verbesserte obere Höhe](COLLATZ_WACHSTUM_KOMPENSATION_RUNDE_23.md) liefert zusätzlich $t(\alpha-1)\ge S_l+\lambda\log_2(1+t)-O_n(1)$ mit $\lambda=\ln2/\ln\alpha$.

Eine exakte r-fache Wiederholung desselben Blocks mit Summe S ab einem Mindeststart erzwingt bei $r\ge2$ schon $x_l-n\ge2^{(r-1)S+1}$, da die beiden Starts das Wort der Länge $(r-1)l$ gemeinsam haben. Für festen Start und feste Blocklänge ist r also beschränkt. Ein periodisches Ende wäre auf einer Fluchtbahn unmöglich. Die Schranken lassen wachsende Abstände und wechselnde Kontexte zu.

## Phasen

Für $m\in\mathbb Z\setminus\{0\}$, $z_i=e^{2\pi\mathrm i m\log_2 x_i}$, $\mu=e^{2\pi\mathrm i m\alpha}\ne1$ gilt $|z_{i+1}-\mu z_i|\le2\pi |m|c(x_i)$ mit $c(x)=\log_2(1+1/(3x))$. Teleskopieren und die endliche Korrektur ergeben für jedes h
$$
\left|\frac1L\sum_{i=h}^{h+L-1}z_i\right|\le\frac{2+2\pi |m|C_0}{L|1-\mu|}.
$$
Das verbessert die logarithmische Verlustschranke aus Runde 21. Nach dem [Weyl-Kriterium aus Runde 20](COLLATZ_MATHEMATISCHE_KONSTANTEN_RUNDE_20.md) sind die gebrochenen binären Logarithmen gleichverteilt. Ganzzahlige Exponenten verschwinden im Charakter. Es folgt keine Gleichverteilung modulo einer Zweierpotenz.
