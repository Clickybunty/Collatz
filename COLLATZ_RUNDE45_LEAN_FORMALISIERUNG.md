# Mathematische und formale Reichweite

Namespace Collatz.R45. Die gemeinsamen Definitionen C, U, v und uniqueStep stammen aus CollatzFormal.Definitions. Im folgenden Abgleich bedeutet S genau propext, Classical.choice und Quot.sound. Es gilt für alle aufgeführten neuen Theoreme, wie die Protokolle zeigen.

|Auftrag und Aussage|Definition und Satz|Voraussetzungen und tatsächlicher Schluss|Axiome|
|---|---|---|---|
|A–C Kleinere Quelle und Fenster|Witness, Window, uval, rval, Adaptive|Nat einschließlich null, echte Iteration, z positiv ungerade strikt kleiner, b≤i+R. Adaptive quantifiziert über alle ungeraden n>1.|Definitionen, ausgewertet in S-Sätzen|
|D,H Binäre Struktur|Pattern, ones, binary|n+1=2^u k und Teilbarkeit von 3^u k+1, u≥2. Exaktes Wort und untere Schranke einschließlich Endpunkt.|S|
|E–G Ternäre und gemeinsame Klasse|solve, simultaneous, starts|Teilerfremdheit, dann alle natürlichen Klassenparameter. starts setzt L+3 ein und vermeidet abgeschnittene Subtraktion.|S|
|I Kosten und affine Inversion|slack, pull, alignment|Echtes Pattern, ungerades z, skaliertes Intervall. Alternative n≤z oder Intervall am abgeschnittenen Index b−i. Der Typ verlangt im zweiten Zweig nicht b≥i. Bei b<i beweist der Code die erste Alternative oder bereits n≤z über den Index null.|S|
|J,K Kopie|oddIter, copyBack|h positiv ungerade, 3^r K als Differenz, N≤3^r K und hN<3·3^r K. Ergebnis N<z und echte kopierte Quelle mit gleichen Tiefen.|S|
|L Ausschluss|blocked, obstruction, fixedPair|blocked setzt Pattern und 3^R∣n−1 voraus. obstruction erzeugt alles aus u≥2. fixedPair quantifiziert vollständig über L,I,R,i,b,z bei u=2.|S|
|M,N Adaptive Grenzen|noFunctions, noAdaptive|Beliebige totale natürliche F,G bzw. Existenz einer natürlichen Konstante negiert. Reelle Aufrundung ist eine Papierfolgerung.|S|
|O Brücken|unboundedWindow, inductionStep, refinedStage|Äquivalenz zu R42.join, Schluss aus R43.P(n−1), Ungeradheit und Fenster, unbeschränkte R43.K-Stufen bei festem Paar.|S|
|O Zusatztreiber|tools45/Bridge.lean, stagesAndEscape|Verknüpft refinedStage mit R44.escapeIff. Die zweite Komponente ist eine Äquivalenz zu R42.full. Keine ihrer Seiten wird allein bewiesen.|S|

Die Existenzaussage für jedes L ist exakt Unbeschränktheit. Das Minimalprojekt enthält alle Kernmodule einschließlich der ursprünglichen Definitionsdatei. Die Projektbrücken benötigen die historische Bibliothek und befinden sich daher im Dokumentationsbestand. Weder die neue Mehrstellenvariante noch das logarithmische Korollar sind als Lean-Sätze ausgegeben.
