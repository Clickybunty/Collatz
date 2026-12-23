# S03 · Unabhängige Kernelprüfung

check.py fügt im temporären Verzeichnis für jede theorem-Deklaration die entsprechende Axiomabfrage an. Jedes neue Modul erhielt einen eigenen leanexport mit seinen Wurzeln und transitiven Abhängigkeiten. Die zehn *Audit.json enthalten die erlaubte Liste, Hash des Prüfers, Größen und Ausgaben. Jede positive Prüfung endete mit Code 0. Entzug von propext führte pro Modul zur Ablehnung.

kernel.py export erzeugte zusätzlich einen gemeinsamen Export für 59 verschiedene Wurzeln. kernel.json hält dessen SHA-256 und die vier Läufe fest. Ohne Einschränkung auf weniger als die erlaubten drei Standardaxiome erfolgreich, bei getrennter Entfernung von propext, Classical.choice oder Quot.sound jeweils Ablehnung mit Benennung des entzogenen Axioms. Das betrifft den Verbund. Nicht jede einzelne Wurzel benötigt alle drei.

Zur Wiederholung genügt der entpackte Verifikationsordner mit Python und kompatiblem Nanoda. Der Export enthält Beweise, keine Annahme externer Trefferlisten. Nanoda prüft den exportierten Termbestand. Die Bedeutung der Eingabekodierung und die Übereinstimmung mit den untersuchten Wörtern erfordern zusätzlich Quelltextvergleich und Datenaudit.
