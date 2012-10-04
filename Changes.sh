echo -n 'Please enter filename (format "Thesis_date_time.tex"): '
read filename

cp bak/$filename $filename

latexdiff --flatten $filename Thesis.tex > Changes.tex

#rm $filename

#pdflatex -interaction=nonstopmode Changes.tex
#bibtex Changes.aux
#pdflatex -interaction=nonstopmode Changes.tex
#pdflatex -interaction=nonstopmode Changes.tex

#rm Changes.blg Changes.aux Changes.bbl Changes.lof Changes.log Changes.lot Changes.out Changes.toc
#rm Changes.tex

#evince Changes.pdf &
