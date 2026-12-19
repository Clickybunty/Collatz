# Dreierteilbarkeit entlang der klassischen Bahn

Für gerade x ist x/2 ≡ 2x modulo 3. Für ungerade x gilt 3x+1≡1. Daher bleibt Dreierfreiheit erhalten, und Rest 2 geht in beiden Fällen auf 1. Insbesondere gibt es keine zwei benachbarten klassischen Zweiereste. Bei U kann dies durchaus auftreten, etwa U(11)=17. Die klassische Übergangsregel ist durch die exakte T-Rekursion erzwungen und liefert im vollständigen Worttest **null** zusätzliche Klassen.

Falls 3 | T^k(x), waren alle k Schritte Halbierungen. Also 3|x und x=2^k T^k(x). Bei T^k(x)=x>0 und k>0 ist dies unmöglich. Ein dreierteilbarer Wert an irgendeiner Stelle j würde bereits 3|x erzwingen. [backwards und cycleFree](formal/lean/CollatzFormal/Elimination43.lean) decken auch j≥k ab.

Ein dreierteilbarer ungerader Vorläufer hat keinen U-Vorgänger. Sein erster U-Nachfolger ist dreierfrei. Ab dort sind Einmündungen möglich. Neben 207→… aus [Runde 42](COLLATZ_RUNDE42_BIDIREKTIONAL.md) liefert [die neue Progression](COLLATZ_RUNDE43_EINMUENDUNG.md) einen ganzen Ast des Siebenerfensters. Eine Übertragung der Dreierfreiheit auf ein Komponentenminimum würde genau solche Quellen unbegründet entfernen.

## Höhenbedingungen in derselben Komponente

Sei N ein ungerades Komponentenminimum und y ein ungerades Glied derselben Komponente. Bei y≡2 modulo 3 muss 2y≥3N+1 gelten, bei y≡4 modulo 9 muss 8y≥9N+5 gelten, jeweils durch Einsetzen des betreffenden kleineren Vorgängers. Insbesondere kann nach dem ersten U-Schritt ein Bild unter (9N+5)/8 nur in den Resten 1 oder 7 modulo 9 liegen (N>1). Diese Aussage verwendet die Mindesthöhe der ganzen Komponente. Sie gilt auch für Zyklusglieder relativ zu diesem N. Für das eventuell größere Zyklusminimum folgt dieselbe Schranke so nicht.
