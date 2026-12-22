# Verifikationsgrenzen

methodM02/verify.py ist aus M01 angepasst. Frisches temporäres Verzeichnis, Lean 4.36.0, ausschließlich Basin.lean als neuer Quelltext, vorhandene externe Mathlib- und Lean-Bibliotheken. Keine alten Projektmodule importiert. leanexport übergibt die neun benannten Wurzeln samt Abhängigkeiten an Nanoda. kernel.json enthält Version, Binärhash, vollständige Ausgaben von #print axioms und Rückgabecodes.

|Sätze|Transitive Axiome|
|---|---|
|compatible|keine|
|lift|propext|
|family, pulled, separate, twoBack, minimal|propext, Quot.sound|
|unique, oneSided|propext, Classical.choice, Quot.sound|

Positiver Nanoda-Lauf 0, ohne propext Rückgabe 1 mit ausdrücklicher Ablehnung. Der erste Lake-Zugriff in der Sandbox scheiterte am Leserecht. Der freigegebene Lauf gelang. Keine zusätzlichen Axiome. edge ist die algebraische Gleichung. Die Interpretation als U benötigt ungerades Ziel und positive Tiefe. closed fordert Rückwärtsabschluss auf ungeraden Kanten. minimal schließt genau zwei Klassen unter dieser Annahme aus. pulled und separate sind abstrakte Invarianzaussagen. unique setzt gleiche Ziffernlistenlänge und beidseitige Schranken voraus. oneSided erlaubt beliebige Bildziffern bei gleicher Listenlänge und höchstens gleicher Ziffernsumme. Der erste Versuch scheiterte an der Positivität eines Quotienten. Die Prüfung brach ab. Nach expliziter Herleitung aus der Nichtnullannahme wurde frisch gebaut und erneut exportiert. Der vollständige CO-Test bleibt Papierbeweis.

## Ausbau Euler

Im lokalen Mathlib-Baum liegen unter anderem FieldTheory/KummerExtension, Polynome, Galois-Theorie, Spur und Norm, Primfaktorzerlegungen, reelle Potenzen und lineare Unabhängigkeit vor. Eine Namenssuche nach Carr/O’Sullivan und Wurzelunabhängigkeit ergab keinen unmittelbar passenden allgemeinen Satz. Kummerwerkzeuge mit Einheitswurzeln im Grundkörper genügen nicht ohne Abstieg nach ℚ. Benötigt werden eine formale reelle Radikalfassung von CO oder ein Ersatz, die Übersetzung der Bewertungen in Quotientenklassen, die Zusammenfassung der Ausnahmen, dann für V6 die Gruppenbasis, Spurorthogonalität und Normabschätzung. Zuerst ganzzahlige Zählfunktionen und rationale Potenzen nach gemeinsamem Exponenten behandeln. Keine Aussage über die Vollständigkeit der Bibliothekssuche. Fremde Lean-Nachweise zu MZ wurden nicht lokal neu gebaut.
