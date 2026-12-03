# Functional analysis

Digitalized notes on functional analysis according to [Máté Matolcsi's lectures](https://math.bme.hu/~matolcsi/Functional_Analysis_1_2026_27_1.html) at BME, for the course *"Funkcionálanalízis 1"* (BMETE92AM57).

> **Disclaimer:** Neither I nor the lecturer takes any responsibility for any errors in the material, despite efforts to correct any that are found. Use at your own discretion!

## Build

The document is written with `LuaLaTeX` and `XeLaTeX` in mind (the preamble uses `fontspec`). It needs the font `TeX Gyre Pagella`. Run `latexmk` from the repository root, the PDF is written to `functional_analysis.pdf` there, auxiliary files to `build/`.

```sh
latexmk      # build the document
latexmk -pvc # continuously rebuild and preview the document
latexmk -c   # remove auxiliary files, pass -C to remove the PDF as well
```

## Repo layout

- `.latexmkrc`: build configuration (engine, target, directories, previewer)
- `functional_analysis.pdf`: the built document
- `lib/macros.tex`: notation
- `lib/preamble.tex`: page, environments, packages
- `src/main.tex`: the master document and only build target
- `src/NN-title.tex`: per-lecture TeX fragments, input by `src/main.tex`
