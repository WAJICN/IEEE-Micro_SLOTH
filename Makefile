MAIN = main

.PHONY: all pdf clean distclean pages

all: pdf

pdf:
	latexmk -pdf -interaction=nonstopmode -halt-on-error $(MAIN).tex

pages: $(MAIN).pdf
	@pdfinfo $(MAIN).pdf | grep -E 'Pages|Page size'

clean:
	latexmk -c $(MAIN).tex
	rm -f $(MAIN).bbl $(MAIN).blg $(MAIN).run.xml $(MAIN).spl

distclean: clean
	rm -f $(MAIN).pdf
