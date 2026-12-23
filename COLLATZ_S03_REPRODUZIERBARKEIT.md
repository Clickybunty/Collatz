# S03 · Prüfreihenfolge

Aus dem Projektstamm oder nach Extraktion des passenden Archivs arbeiten. Python 3.13 ohne -O verwenden. Für die Datenprüfung in PowerShell

    foreach ($n in 'hunt','models','independent','small','structure','mutate','bounded','cuts','audit') {
      python -B -X utf8 "s03/$n.py"
      if ($LASTEXITCODE) { throw $n }
    }

hunt erzeugt candidate.json erneut und ist für die Prüfung des vorhandenen Wortes optional. models und independent prüfen die drei 306er-Wörter. small verwendet s02/classes.csv. structure und audit verwenden zusätzlich die Beratungsdaten. Neben den Standardmodulen benötigt nur die optionale Messung psutil. Ein reproduzierter Datensatz ersetzt die jeweilige Ausgabedatei, daher in einer Arbeitskopie prüfen.

Für die reine Kernelwiederholung genügt im Lean-Archiv

    python -B s03/kernel.py PFAD_ZU_nanoda_bin.exe

Für einen Neuaufbau Lean 4.36.0, leanexport und Nanoda im Toolchain-bin sowie die in formal/lean/lake-manifest.json festgelegten gebauten externen Pakete unter formal/lean/.lake/packages bereitstellen. Externe Toolchains und Paketquellen sind nicht eingebettet. Windows ist die geprüfte Plattform. Im Git-Projekt ohne --archive, in der extrahierten Fassung mit --archive arbeiten. Dieses Argument liest die Liste der Basismodule aus build.json. DIR ist der von build.py zuerst ausgegebene neue Ordner.

    python -B -X utf8 s03/build.py --archive
    python -B -X utf8 s03/check.py DIR Grain Diff More Intervals+ Transport+ Cases+ Extensions+ Packing+ Lattice+ Bridge+ Hull+ RunBound+ Certificate+
    python -B s03/kernel.py export DIR

Die Manuskripte lassen sich mit pdflatex auf DE.tex bzw. EN.tex bauen. Das Skript python -B -X utf8 s03/paper.py nutzt zusätzlich PyMuPDF und Pillow für die Layoutübersicht. PDF-Metadaten dürfen zeitabhängig sein. Archivbau aus dem vollständigen Projekt mit python -B -X utf8 s03/archive.py, anschließende Wiederholung mit zusätzlichem Argument PFAD_ZU_nanoda_bin.exe.
