# Rechercheprotokoll vom 22. Dezember 2026

Auswahl der tatsächlich herangezogenen externen Arbeiten. Bibliografische Daten auch in methodM02/sources.bib. Die internen Referenzen R und M bezeichnen den in BESTANDSAUFNAHME beschriebenen Projektstand.

**CO** · Richard Carr, Cormac O'Sullivan (2009). [On the Linear Independence of Roots](https://arxiv.org/pdf/math/0703522). International Journal of Number Theory, DOI 10.1142/S1793042109002018.

Satz 1.1 für reelle Radikale mit rationalen Potenzen und paarweiser Unabhängigkeit. Trägt V6, garantiert keinen Defekt.

**MM** · Keenan Monks, Kenneth G. Monks, Kenneth M. Monks, Maria Monks (2013). [Strongly sufficient sets and the distribution of arithmetic sequences in the 3x+1 graph](https://arxiv.org/pdf/1204.3904). Discrete Mathematics.

Satz 4.1 für dreierfreie Starts. Beschränkt inverse ungerade Schritte. V1 ergänzt die Auswahl endlich vieler Wörter für die Höhenkontrolle.

**KL** · Ilia Krasikov, Jeffrey C. Lagarias (2003). [Bounds for the 3x+1 Problem using Difference Inequalities](https://arxiv.org/abs/math/0205002). Acta Arithmetica.

Für festes dreierfreies Ziel und große X mindestens X^0,84 Vorgänger. Eingabe für schwache V1-Variante. Schwellen zielabhängig, LP-Zertifizierung hier nicht wiederholt.

**MZ** · Lech Mazur (2026). [Positive Lower Density of Collatz Predecessors](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/). Manuskript v1.0, 6. September mit externem Lean-Prüfbericht.

Positiver unterer natürlicher Anteil für jedes feste dreierfreie Ziel. Keine einheitliche Konstante. V1 verstärkt dies auf einzelne Progressionen. Keine lokale Zertifizierung dieser Quelle.

**SU** · Eldar Sultanow (2026). [Same Shadows, Different Forests: Cycles and Basin Densities of Collatz-Type Maps](https://www.preprints.org/manuscript/202610.2552). Preprints.org v4.

Satz 1 beansprucht logarithmische Dichten vollständig invarianter Mengen bei T für ungerades c≥−1. Vergleich der Quantoren, nicht als Beweisgrundlage verwendet. Werte bleiben offen.

**TA** · Terence Tao (2022). [Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562). Forum of Mathematics, Pi.

Beliebig langsam divergierende Schwelle bei logarithmisch fast allen Starts. Kein festes Ziel, daher keine Ersetzung von MZ.

**GT** · Manuel Garcia, Fabio Tal (1999). [A note on the generalized 3n+1 problem](https://doi.org/10.4064/aa-90-3-245-250). Acta Arithmetica 90, 245–250.

Banachdichte null für unbeschränkte Bahnen im einschlägigen Fall. Vergleich mit V4 über Intervallzählung, die hiesige Konstante wird direkt bewiesen.

**MO** · {Pulowski} (2026). [Is it known that a divergent Collatz trajectory must have summable reciprocals?](https://mathoverflow.net/questions/513539/). Öffentliche Fachfrage vom 24. Juli.

Leitet Summierbarkeit und additive Abweichung aus GT ab. Direkte Überschneidung mit V9, kein begutachteter Neuheitstest.

**NF** · Behzad Nikzad, Karl Frinkle, Fatemeh Bagherzadeh (2026). [On Bounds for Reciprocal Sums and Residues in Collatz Orbits, and Their Consequences](https://hexagonmath.org/2611.00033v1). Hexagon, Preprint v1.

Berichtet eine Summe unter eins für ungerade Eingaben >1 auf nicht wiederholtem T-Pfad. Stärkere numerische Konstante, externe endliche Prüfung nicht übernommen.

**SC** · Chin Soon Lee, Neil D. Jones, Amir M. Ben-Amram (2001). [The size-change principle for program termination](https://doi.org/10.1145/360204.360210). POPL.

Unendlicher absteigender Größenfaden über wohlfundierten Daten schließt unendliche Aufrufe aus. Reset-Kontrolle fehlt.

**PR** · Andreas Podelski, Andrey Rybalchenko (2004). [Transition Invariants](https://lics.siglog.org/2004/PodelskiRybalchenko-TransitionInvariant.html). LICS.

Endliche wohlfundierte Überdeckung der transitiven Hülle erreichbarer Übergänge. Einzelkanten genügen nicht. Ansatz für variable Zeitblöcke.

**YAH** · Emre Yolcu, Scott Aaronson, Marijn J. H. Heule (2023). [An Automated Approach to the Collatz Conjecture](https://doi.org/10.1007/s10817-022-09658-8). Journal of Automated Reasoning 67, 15.

Gemischtbasige Wortersetzung mit äquivalenter Terminierung und negative Resultate für eine unäre Variante. Kein allgemeiner Automatenausschluss.

**CT** · Christian Sternagel, René Thiemann, Sarah Winkler, Harald Zankl (2012). [CeTA - A Tool for Certified Termination Analysis](https://arxiv.org/abs/1208.1591). Werkzeugbericht auf arXiv.

Prüfung unterstützter Terminierungszertifikate aus formaler Entwicklung. Vorbild für die Trennung von Suche und Prüfung. Kein eigenes CeTA-Zertifikat.

**BR** · François Bergeron, Christophe Reutenauer (2017). [Golden Ratio and Phyllotaxis, what is the mathematical link?](https://arxiv.org/abs/1704.02880). arXiv-Fassung.

Diophantische Approximation und idealisierte Wachstumskapazität. Winkelkontrolle im Schaubild, keine Dynamikannahme für Collatz.

**CR** · Frédéric Blanqui und Adam Koprowski (2012, arXiv-Fassung). [CoLoR](https://arxiv.org/abs/1202.6473) formalisiert wohlfundierte Ersetzungsrelationen in Coq und prüft Terminierungszertifikate. Wie bei CeTA setzt der Transfer eine korrekte Übersetzung und einen unterstützten Nachweis voraus. Kein eigener Rocq-Lauf.

## Reichweite der Suche

Websuche mit englischen Kombinationen aus Carr, O'Sullivan, Collatz, linear independence of roots, radicals, n^1/n und discrete dynamics. Keine belastbare Fundstelle für die konkrete D-Summe als Collatz-Reproduktionstest. Allgemeine Sätze über Radikale und die interne R51-Anwendung sind davon zu unterscheiden. Die gezielte Nachsuche zu summable reciprocals ergab dagegen MO und NF. Zusätzliche Suchfelder waren predecessor density, strong sufficiency, program termination, string rewriting, certified termination analysis und golden ratio phyllotaxis.

Verwendet wurden arXiv-Texte und Abstracts, Zeitschriftenmetadaten, Hochschul-PDF-Auszüge, LICS, ProofAtlas, Preprints.org, MathOverflow und der lokale Mathlib-Baum. Bei GT und KL waren direkte PDF-Abrufe über einzelne Adressen unergiebig, daher ergänzend indexierte Auszüge und Verlagsangaben. Keine flächendeckende Volltextprüfung, keine authentifizierte MathSciNet-, Scholar- oder zbMATH-Abfrage, keine systematische Prüfung von Rocq-Bibliotheken. Keine Aussage über eine internationale Erstveröffentlichung. Externe Rechenbeweise werden nicht durch die lokale Nanoda-Prüfung beglaubigt.
