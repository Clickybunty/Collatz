# Smaller merging witnesses · review draft

Project lead and prospective author Stevan Menicanin. Read article/EN.pdf first. The core is Theorem 1. The Collatz conjecture remains open. Section 7 and the logarithmic corollary are paper arguments. Section 6 discloses AI assistance.

## Verification

Start at the package root with Python 3.11 or later without optimization. Lean requires Git, Elan, network access on first use and storage for Mathlib. The manifest pins exact Git revisions. Avoid lake update. Use pdfLaTeX, BibTeX, AMS mathematics, geometry, url and T1 fonts. For English replace DE with EN.

```
python verify.py
cd lean
lake exe cache get
lake build CollatzFormal
lake env lean Audit.lean
cd ../article
pdflatex DE
bibtex DE
pdflatex DE
pdflatex DE
```

Compare the output with axioms.txt. kernel.json records the separate export test. Optional replay after building from the lean directory with python ../kernel.py requires leanexport and nanoda_bin on PATH. The negative control must reject propext. The package test reused installed external libraries. No third-party binaries are bundled. SHA256SUMS covers the manifest and all payload files.

## Dependencies

- Definitions → Copy45 (pull, copyBack)
- Definitions + Mathlib.Data.Nat.ModEq → Prefix45 (binary, simultaneous, starts)
- Copy45 + Prefix45 → Adaptive45 (alignment → blocked → obstruction → fixedPair, noFunctions → noAdaptive)
- Lean 4.36.0 · mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842
- control.py → control.json (1333 starts, 14521 windows including subwindows)
