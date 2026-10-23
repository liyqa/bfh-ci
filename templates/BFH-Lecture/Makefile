# Build the output variants of the lecture slides (see README.md).
#
#   make [variant] [lecture]
#
# Variants: slides, handouts, tablet, notes, article; `make` builds all.
# Optionally name one lecture file (without .tex) after the variant, e.g.
# `make slides lecture01`. Its name must match LECTURE_PREFIX; without a
# lecture name all .tex files in this directory are built.

SVGS    := $(wildcard images/*.svg)
PDFIMGS := $(patsubst %.svg,%.pdf,$(SVGS))

LECTURE_PREFIX ?= lecture% bt% mt%
LECTURES := $(filter $(LECTURE_PREFIX),$(MAKECMDGOALS))
FILES    := $(addsuffix .tex,$(basename $(LECTURES)))

LATEXMK := latexmk -lualatex

# $(call build,<bfhbeamer option>,<jobname suffix>,<description>)
define build
	@$(LATEXMK) -usepretex="\PassOptionsToClass{$(1)}{bfhbeamer}" -jobname="%A-$(2)" $(FILES)
	@echo '** [DONE] $(if $(FILES),$(FILES),All TEX files) compiled: $(3)'
endef

.PHONY: default all svg2pdf slides handouts tablet notes article clean mrproper distclean

default: all

all: slides handouts tablet notes article

svg2pdf: $(PDFIMGS)

%.pdf: %.svg
	cairosvg --format pdf --output $@ $<

slides: svg2pdf
	$(call build,final,slides,presentation mode)

handouts: svg2pdf
	$(call build,paperNotes,print,handout with space for notes)

tablet: svg2pdf
	$(call build,tabletNotes,tablet,tablet handout)

notes: svg2pdf
	$(call build,printNotes,notes,handout with notes)

article: svg2pdf
	$(call build,beamerarticle,reader,article mode)

clean:
	@latexmk -c

mrproper:
	@find . -iname '*~' -exec rm {} \;
	@latexmk -C

distclean:
	@rm -rf _build _output

# Lecture names given on the command line are arguments, not targets.
$(LECTURES):
	@:
