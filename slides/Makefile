SOURCE ?= slides.tex
OUTPUT_FLAGS := -outdir=build $(if $(NAME),-jobname="$(NAME)")
LATEXMK_FLAGS := -xelatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 $(OUTPUT_FLAGS)

.PHONY: all watch clean

all:
	latexmk $(LATEXMK_FLAGS) "$(SOURCE)"

watch:
	latexmk $(LATEXMK_FLAGS) -pvc -view=none "$(SOURCE)"

clean:
	latexmk -C $(OUTPUT_FLAGS) "$(SOURCE)"
