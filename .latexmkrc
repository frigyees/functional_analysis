# .latexmkrc build script

# `src/main.tex` bundles all of the fragments in `src/`
@default_files = ('src/main.tex');
# The name of the output PDF
$jobname = 'functional_analysis';

# Engine: 1 = pdflatex, 4 = lualatex, 5 = xelatex
$pdf_mode = 4;
# Flags to pass to the engine speficied above
set_tex_cmds('-interaction=nonstopmode -file-line-error -halt-on-error %O %S');

# PDFs at the repository root, auxiliaries in build/
$out_dir = '.';
$aux_dir = 'build';
$clean_ext = 'bbl run.xml nav snm vrb synctex.gz';

# Quiet mode
$silent    = 1;
$rc_report = 0;

# Makes \input{preamble} work unqualified. The path is relative, so latexmk must be run from the repository root
ensure_path('TEXINPUTS', './lib//');

# Viewer for -pv / -pvc. Zathura reloads on change on its own
$pdf_previewer = 'zathura %O %S';
