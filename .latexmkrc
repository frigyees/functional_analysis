# =====================================================================
#  .latexmkrc: engine, target, directories, previewer
# =====================================================================

# ---------- target ----------
# src/main.tex inputs every fragment in src/
@default_files = ('src/main.tex');
$jobname = 'functional_analysis';

# ---------- engine ----------
# 1 = pdflatex, 4 = lualatex, 5 = xelatex
$pdf_mode = 4;
set_tex_cmds('-interaction=nonstopmode -file-line-error -halt-on-error %O %S');

# ---------- directories ----------
# PDF at the repository root, auxiliaries in build/
$out_dir = '.';
$aux_dir = 'build';
$clean_ext = 'bbl run.xml';

# ---------- output ----------
$silent    = 1;
$rc_report = 0;

# ---------- search path ----------
# Makes \input{preamble} work unqualified. The path is relative, so
# latexmk must be run from the repository root.
ensure_path('TEXINPUTS', './lib//');

# ---------- previewer ----------
# Used by -pv and -pvc; zathura reloads on change on its own
$pdf_previewer = 'zathura %O %S';
