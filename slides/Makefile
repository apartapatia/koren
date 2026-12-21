NAME := slides

.PHONY: all watch clean

all:
	latexmk -jobname="$(NAME)" slides.tex

watch:
	latexmk -jobname="$(NAME)" -pvc -view=none slides.tex

clean:
	rm -rf build
