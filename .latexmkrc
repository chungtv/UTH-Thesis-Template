# Biên dịch bằng LuaLaTeX, đưa file sinh ra vào thư mục output/
# Chạy:  latexmk main.tex
$pdf_mode = 4;
$out_dir  = 'output';
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
