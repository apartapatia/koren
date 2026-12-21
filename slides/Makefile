NAME := slides

.PHONY: all watch clean

all:
	latexmk -jobname="$(NAME)" slides.tex

watch:
	latexmk -jobname="$(NAME)" -pvc -view=none slides.tex

clean:
	latexmk -C -jobname="$(NAME)" slides.tex
