NAME=modelfs
PAPER=$(NAME).tex

default: setupsty quick clean

quick:
	-pdflatex \\nonstopmode\\input $(PAPER)

all: setupsty thorough clean

thorough:
	-pdflatex \\nonstopmode\\input $(PAPER)
	bibtex $(NAME)
	pdflatex \\nonstopmode\\input $(PAPER)
	pdflatex \\nonstopmode\\input $(PAPER)

prepress: all
	gs -dNOPAUSE -dBATCH -sDEVICE=pdfwrite -dEmbedAllFonts=true -sOutputFile=final.pdf -f $(NAME).pdf

final: prepress

setupsty:
	cp style/* .

cleansty:
	rm -f *.sty *.bst *.cls acmart.*

clean: cleansty
	rm -f *.aux *.bbl *log *.blg $(NAME).out
