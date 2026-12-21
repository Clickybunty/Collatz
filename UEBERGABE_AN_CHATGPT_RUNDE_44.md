# Übergabe an ChatGPT · Runde 44

Die [Gesamtbewertung](COLLATZ_RUNDE44_GESAMTAUDIT.md) bezieht sich auf 44b2d4fecf9d3252e38db08b1e66d7e7acf49837. Projektleitung ist Stevan Menicanin. Bitte die 784 benannten Sätze des Referenzstands getrennt von den beiden [Prüflemmas der Runde 44](audit_44/Escape44.lean) führen. Der Quellstand war im Arbeitsbaum von unversionierten Ergänzungen und einer bereits fehlenden historischen Graphdatei begleitet. Sie gehören nicht zum neuen Änderungssatz.

**Zuerst lesen.** [Hauptsätze IV und V](COLLATZ_RUNDE44_HAUPTSAETZE.md), [Originalbeweis der adaptiven Sperre](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md), [Prioritätsprüfung](COLLATZ_RUNDE44_NEUHEITSPRUEFUNG.md), [verbleibende Lücken](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md).

**Für eine unabhängige Prüfung.** Die primäre Frage ist, ob der kleine kopierte Start im Rückwärtsargument für alle beliebigen Tiefen bei i=0, b=i und c=R korrekt kontrolliert ist. Die zweite Frage ist, ob eine externe Quelle bereits die Schranke mit z<n und festem v₂(n+1), v₃(n) liefert. Das Resultat von Kenneth M. Monks verlangt diese Größenordnung nicht. Die qualitative Summierbarkeit ist wegen Garcia–Tal (6) kein belastbarer Prioritätsanspruch.

**Weiterarbeit.** Zuerst eine vollständige Lean-Übersetzung des adaptiven Satzes versuchen. Keine erneute bloße Erhöhung der Restklassentiefe als Ersatz für den offenen Existenzbeweis. Für eine Kurzarbeit die menschliche Autorschaft, die KI-Offenlegung und die Reproduzierbarkeit gemäß [Strategie](COLLATZ_RUNDE44_PUBLIKATIONSSTRATEGIE.md) klären. Die allgemeine Vermutung, das Zyklusziel und das Fluchtziel bleiben offen.

**Reproduktion.** Im vollständigen Git-Klon python -B -X utf8 audit_44/run.py ausführen. Für den Neuaufbau --full ergänzen. Das [Archiv](COLLATZ_RUNDE44_DOKUMENTATION.zip) enthält die Dokumentation, die versionierten Ausgangsdateien und die Nachweise. Für die historischen Replays braucht man die Git-Geschichte. Den Hash des Auslieferungscommits über git log -1 -- COLLATZ_RUNDE44_GESAMTAUDIT.md ermitteln und mit dem bei Auslieferung gemeldeten Remote-Hash vergleichen.
