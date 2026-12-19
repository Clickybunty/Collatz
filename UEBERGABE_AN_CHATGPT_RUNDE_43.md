# Übergabe an ChatGPT · Forschungsrunde 43

Stevan Menicanin · 19. Dezember 2026 · [Abschluss](COLLATZ_RUNDE43_ABSCHLUSS.md)

Die Induktion über kleinere Einmündungszeugen bleibt möglich. Ihre Begrenzung auf i≤u+C, b≤i+r+C scheitert. Hier ist u=v₂(n+1), also um eins größer als die anfängliche Einserlauflänge. Für das Präfix 1^(u−1),2,1^(I−u) und n≡1 modulo 3^R sind alle i≤I, b≤i+R gesperrt. Der [Papierbeweis](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md) gewinnt aus dem letzten i-Block einen positiven ungeraden Hilfswert x₀<3m. Die Kopie der übrigen Rückkanten erzwingt eine Steigung ≥1. Diese Aussage ist noch nicht in Lean formalisiert.

Der produktivste nächste Gegenversuch betrifft die Reichweite nach der zweiten höheren Tiefe und die erste zusätzliche ternäre Stelle. Für den speziell untersuchten Zweig sind L=v₂(U^u(n)+1)−1 und s=v₃(n−1) die relevanten Untergrenzen. Prüfe dabei zuerst, ob eine weitere Zweierkante die Positivität der Kopie zerstört. Die [offene Aufgabe](COLLATZ_RUNDE43_FEHLENDES_LEMMA.md) verlangt weiterhin eine Methode für alle natürlichen Starts.

Die [neue Tabelle](COLLATZ_RUNDE43_RESTKLASSEN.md) unterscheidet echte zusätzliche Treffer von Umgruppierungen. [Prüfprotokoll](COLLATZ_RUNDE43_LEAN_PRUEFUNG.md) und [Katalog](research/round43/catalog.json) dokumentieren die Reichweite. Kein vollständiger Beweis, kein Gegenbeispiel, kein Ausschluss aller zusätzlichen Zyklen.
