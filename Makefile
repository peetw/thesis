# Utilities
LATEXMK = latexmk
GNUPLOT = gnuplot
INKSCAPE = inkscape

# Main TeX and PDF files
TEX_SRC := $(shell find . -type f -name "*.tex")
MAIN_SRC = Thesis.tex
MAIN_PDF := $(MAIN_SRC:.tex=.pdf)

# BibTeX files
BIB_SRC := $(MAIN_SRC:.tex=.bib) $(MAIN_SRC:.tex=.bst)

# Gnuplot files
GNU_SRC := $(shell find . -type f -name "*.plt")
GNU_PDF := $(shell grep -H "set out" $(GNU_SRC) | sed 's/gnuplot\/.*\(images\/.*\.pdf\).*/\1/')
GNU_DEP = .depend

# SVG files
SVG_SRC := $(shell find . -type f -name "*.svg")
SVG_PDF := $(SVG_SRC:.svg=.pdf)

# Non-file targets
.PHONY: all clean clean-pdf clean-extra clean-imgs clean-all

# Default target
all: $(MAIN_PDF)

# Compile main PDF
$(MAIN_PDF): $(TEX_SRC) $(BIB_SRC) $(GNU_PDF) $(SVG_PDF)
	$(LATEXMK) -f -pdf -pdflatex="pdflatex --shell-escape %O %S" $(MAIN_SRC)

# Determine gnuplot PDF dependencies
$(GNU_DEP): $(GNU_SRC)
	@echo Determining gnuplot PDF dependencies...
	@grep -H "set out" $^ > $(GNU_DEP)
	@sed -i 's/\(.*\)\(gnuplot\/.*\.plt\).*\(images\/.*\.pdf\).*/\1\3: \1\2/' $(GNU_DEP)

-include $(GNU_DEP)

# Generate gnuplot PDFs
$(GNU_PDF):
	cd $(shell dirname $<) && $(GNUPLOT) $(shell basename $<) 2>/dev/null

# Convert SVG to PDF
$(SVG_PDF): %.pdf: %.svg
	$(INKSCAPE) -z -f $< -A $@

# Remove intermediary LaTeX files
clean: clean-extra
	$(LATEXMK) -silent -c $(MAIN_SRC)

# Remove all intermediary LaTeX files, including PDF, DVI and PS
clean-pdf: clean-extra
	$(LATEXMK) -silent -C $(MAIN_SRC)

# Remove intermediary LaTeX files that latexmk misses
clean-extra:
	$(RM) $(MAIN_SRC:.tex=.bbl)

# Remove gnuplot plots and converted images
clean-imgs:
	$(RM) $(GNU_PDF)
	$(RM) $(SVG_PDF)

# Remove all generated files
clean-all: clean-pdf clean-imgs
	$(RM) $(GNU_DEP)
