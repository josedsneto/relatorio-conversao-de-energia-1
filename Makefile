MAIN      := relatorio
BUILD_DIR := build

export TEXINPUTS := $(CURDIR)/tex//:
export BIBINPUTS := $(CURDIR)/tex//:
export BSTINPUTS := $(CURDIR)/tex//:

LATEXMK_FLAGS := -pdf -interaction=nonstopmode -halt-on-error -outdir=$(BUILD_DIR)

.PHONY: all build watch clean distclean

all: build

build: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex referencias.bib $(wildcard secoes/*.tex) $(wildcard figuras/*)
	@mkdir -p $(BUILD_DIR)/secoes
	latexmk $(LATEXMK_FLAGS) $(MAIN).tex
	@cp $(BUILD_DIR)/$(MAIN).pdf $(MAIN).pdf

watch:
	@mkdir -p $(BUILD_DIR)/secoes
	latexmk $(LATEXMK_FLAGS) -pvc $(MAIN).tex

clean:
	rm -rf $(BUILD_DIR)

distclean: clean
	rm -f $(MAIN).pdf

