# Git- und Paketprotokoll

Der Auftrag wurde vor der Forschung mit a6fe88952054ca133b6b7b5661adaf9211cd7649 auf main gesichert. Die früheren Löschungen und fremden Dateien sind in research/round51/initial-status.txt aufgeführt und von den Commits ausgenommen.

|Referenz nach Sicherung der Inhalte|SHA-1|
|---|---|
|HEAD|4caa6a00b764c70a31bb4336581859a4f5a98dfe|
|origin/main|4caa6a00b764c70a31bb4336581859a4f5a98dfe|
|git ls-remote origin refs/heads/main|4caa6a00b764c70a31bb4336581859a4f5a98dfe|

Die erste Netzabfrage innerhalb der Sandbox scheiterte. Die direkte Wiederholung mit Netzwerkzugang bestätigte den Inhaltscommit. Die drei Archive verwenden die Git-Objekte dieses Commits. Alle Nutzdateien wurden mit den Sollbytes verglichen und danach die Manifeste unabhängig von der Erzeugung erneut gelesen.

|Archiv|Einträge|SHA-256|
|---|---:|---|
|Dokumentation|263|c947c664c332964efad2916d690b007b60346a14a451da7ea615cb8233e73796|
|Manuskripte|46|74b8b49a20a1c4e7c97586289f104103d8f9c7fdc81f191edabef5046dd8ad73|
|Lean-Verifikation|184|4e93cee046604dee481c035d60e6de08a334a5d1871ac6a2fa49ae53355ac223|

Der Paketcommit enthält die drei ZIPs, drei äußere Prüfsummen und dieses Protokoll. Sein eigener Hash ist erst nach der Versionierung bestimmbar. Der abschließende Abgleich steht in der Übergabenachricht. Zur Nachprüfung git rev-parse HEAD origin/main und git ls-remote origin refs/heads/main ausführen. Bis zur nächsten Änderung an main müssen die drei Werte dem Paketcommit entsprechen.
