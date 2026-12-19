# Lean und unabhängige Kontrollen

Lean 4.36.0 gemäß [Toolchain](formal/lean/lean-toolchain), mit den festgelegten Paketständen. Der inkrementelle Build des Hauptmoduls endete erfolgreich mit 8233 Jobs. Es gab keinen vollständigen Neuaufbau externer Bibliotheken. Das neue Modul [Elimination43](formal/lean/CollatzFormal/Elimination43.lean) enthält 18 benannte Sätze. Die starke Induktion, Rekonstruktion vollständiger Wörter und inverse Formeln verwenden [Inverse42](formal/lean/CollatzFormal/Inverse42.lean) und [Synthesis42](formal/lean/CollatzFormal/Synthesis42.lean).

|Aussage|Prüfung|
|---|---|
|P-Schritt, Ausschlüsse A–E, kombinierte Anwendung|advance, fromJoin, ruleA bis ruleE, eliminate|
|Restklassen und Anzahlen|classify, countClasses mit Kernelentscheidung|
|Dreierfreiheit und Übergang|irreversible, backwards, cycleFree, classC|
|Allgemeiner Vergleich|affineTest sowie affine, maskIff und certificate im Bestand|
|Verschachtelung und hinreichende Flucht|nested, intersection, escape|
|Adaptive Gegenfamilie und konkrete Seitenprogression|Papierbeweise, keine Lean-Sätze dieser Runde|
|Gesamtes Siebenerfenster|exakte endliche Doppelrechnung außerhalb Lean|

## Transitive Kontrolle

[Inventory35](formal/lean/Inventory35.lean) verwendet collectAxioms auf allen 3144 Projektdeklarationen einschließlich Hilfsdefinitionen. [audit43.py](audit43.py) verwirft eigene Axiome und jede transitive Abhängigkeit außerhalb von propext, Classical.choice und Quot.sound. [Inventar](formal/lean/INVENTORY43.tsv) und [öffentliche Kontrolle](formal/lean/AXIOMS43.txt) stimmen für 764 öffentliche Sätze überein. Unter 784 benannten Sätzen in 79 Modulen sind 20 private. 641 verwenden alle drei Axiome, 66 nur propext und Quot.sound, 65 nur propext, einer nur Classical.choice und elf keine. Keine unbewiesene Platzhalterabhängigkeit.

## Reproduktion ab Projektwurzel

Mit lake im Suchpfad, fixierter Toolchain, verfügbaren Paketen und Python 3 mit aktivierten Assertions

    cd formal/lean
    lake build CollatzFormal
    cd ../..
    python audit43.py --live
    python verify42.py
    python research43.py
    python verify43.py
    python audit43.py
    python bundle43.py

Ohne --live prüft der Audit die gespeicherten Dateien. Die Live-Prüfung wurde separat ausgeführt. Die Prüfsummen im Archiv beziehen sich auf LF-normalisierte Dateien.

## Fehler- und Umgebungsprotokoll

* lake war zunächst nicht im Suchpfad. Nach Setzen von ELAN_HOME und PATH verweigerte die Sandbox den Zugriff auf Reservoir.olean. Der genehmigte Lauf außerhalb der Sandbox funktionierte.
* Der erste Lean-Versuch mit omega allein schloss die Modulo-36-Disjunktion nicht. Die Reduktion der Teilmoduli und eine endliche Kernelentscheidung ersetzten ihn. Verbleibende Meldungen betreffen ältere Modulimporte und Linterwarnungen im Bestand und in Matveev.
* Ein Web-Ergebnis wurde zunächst als strukturiertes Objekt statt Text gelesen. Die Quellen wurden anschließend als Text überprüft. Zwei durch die Shell verfälschte Umlaute im Katalog wurden vor dem Audit korrigiert.
* Der erste Remote-Abruf war in der Sandbox gesperrt. Der freigegebene Abruf ergab vor dem Commit d1b19010a0f14fca005b0f143dcdb949aa9eff6b. Git meldete die lokale LF/CRLF-Konvertierung. Die schon vorhandene Löschung des historischen Graphen und fremde unversionierte Dateien sind nicht Teil des Commits.
* Der endgültige Commit kann seinen eigenen Hash nicht als Inhalt enthalten. Hash und Remote-Vergleich werden separat ausgegeben.
