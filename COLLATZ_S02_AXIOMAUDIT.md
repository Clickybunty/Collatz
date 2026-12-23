# S02 · Transitive Abhängigkeiten

s02/check.py extrahiert die top-level Theoremnamen jeder Datei, ergänzt für jeden Namen #print axioms und vergleicht die Zahl der Wurzeln. Die Ausgaben stehen modulweise in den txt-Dateien. Der Export enthält die Abhängigkeiten der Wurzeln. Die Positivprüfung erlaubt nur propext, Classical.choice und Quot.sound. More.swap benötigt beispielsweise nur propext und Quot.sound.

Die sechs Läufe umfassen 27 erneut geprüfte Grain-Wurzeln und 456 neue Wurzeln (12+3+430+8+3). Kernelentscheidungen erfolgen über decide +kernel, ohne native_decide. Die Rohprotokolle geben Auskunft über jedes einzelne Resultat. Die Prüfung umfasst die transitiven Beweisterme dieser Wurzeln, keine semantische Freigabe sämtlicher historischer Arbeiten.
