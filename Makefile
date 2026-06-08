TEX=main.tex
CACHE=texlive-cache
PDF_DE=main-de.pdf
PDF_EN=main-en.pdf

.PHONY: all clean

all: $(PDF_DE) $(PDF_EN)

$(PDF_DE): $(TEX)
	mkdir -p $(CACHE)
	TEXMFCACHE=$(CACHE) latexmk -pdflua -interaction=nonstopmode -halt-on-error -jobname=main-de -pdflualatex='lualatex %O "\def\german{1}\input{%S}"' $(TEX)

$(PDF_EN): $(TEX)
	mkdir -p $(CACHE)
	TEXMFCACHE=$(CACHE) latexmk -pdflua -interaction=nonstopmode -halt-on-error -jobname=main-en $(TEX)

clean:
	TEXMFCACHE=$(CACHE) latexmk -C -jobname=main-de $(TEX)
	TEXMFCACHE=$(CACHE) latexmk -C -jobname=main-en $(TEX)
