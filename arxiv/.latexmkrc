# Shared sources live in ../paper; this folder holds only the arXiv wrapper and its build output.
ensure_path('TEXINPUTS', '../paper//');
ensure_path('BIBINPUTS', '../paper//');
ensure_path('BSTINPUTS', '../paper//');
$pdf_mode = 1;
