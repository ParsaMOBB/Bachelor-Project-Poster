# Bachelor's project poster — Weak timed bisimulation reduction

A1 poster for the bachelor's project **“Weak Timed Bisimulation Reduction of Rebeca Semantic Models.”** The English source is in [`poster-en/`](poster-en/); the original Persian source remains in the repository root. A Persian README is available as [`README.fa.md`](README.fa.md).

- Student: Amirparsa Mobed
- Supervisor: Dr. Fatemeh Ghassemi
- School of Electrical and Computer Engineering, University of Tehran
- September 2026

The Persian poster is based on the [`tehran-poster`](https://github.com/ParsaMOBB/ut-poster) template. Project-specific additions are kept in `poster-extras.tex`. The English poster is a separate left-to-right source in `poster-en/`; it uses TeX Gyre Heros and does not load the Persian class or fonts.

The poster presents **awtr**, a verified weak-timed-bisimilarity reducer for Afra/RMC Timed Rebeca `.statespace` exports. The implementation and its evaluation data live in [AfraWeakTimedReduction](https://github.com/ParsaMOBB/AfraWeakTimedReduction).

<p align="center">
  <img src="assets/poster-preview-en.png" width="100%" alt="English A1 poster: Weak Timed Bisimulation Reduction of Rebeca Semantic Models">
</p>

## Build

```bash
./build.sh                   # Persian poster: build/main.pdf, refreshes assets/poster-preview.png
(cd poster-en && ./build.sh) # English poster: poster-en/build/main.pdf, refreshes assets/poster-preview-en.png
```

XeLaTeX and `latexmk` are required. The Persian fonts are bundled under `fonts/`. The English poster bundles TeX Gyre Heros under `poster-en/fonts/` and reuses the figures and logos through `poster-en/assets`. Every push builds the Persian poster in CI and uploads the PDF as a workflow artifact.
