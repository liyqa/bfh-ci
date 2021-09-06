SVG_DIR ?= svg
#SVG_FILES := $(shell find $(SVG_DIR)/*.svg| sed 's: :\\ :g')
#PDFIMGS := $(patsubst %.svg, %.pdf, $(SVG_FILES))
PDFIMGS := $(shell find $(SVG_DIR)/*.svg| sed 's: :\\ :g'| sed 's:.svg:.pdf:g')
LECTURE_PREFIX ?= lecture% bt% mt%
LATEXMK_ARGS := "-shell-escape"
TEX_FILES := $(foreach TEX_FILE,$(filter $(LECTURE_PREFIX),$(MAKECMDGOALS)),$(wildcard $(TEX_FILE)*.tex))


default: all

all: svg2pdf slides handouts printouts tabletnotes

svg2pdf: $(PDFIMGS)

%.pdf: %.svg
#	cairosvg --format pdf --output "$@" "$<"
	inkscape --without-gui --export-area-page --export-pdf="$@" "$<"

slides:
ifeq ( , $(TEX_FILES))
	@latexmk -lualatex $(LATEXMK_ARGS) -usepretex="\PassOptionsToClass{final}{bfhbeamer}" -jobname="%A-slides"
	@echo '** [DONE] All available TEX files compiled in presentation mode'
else
	@latexmk -lualatex $(LATEXMK_ARGS) -usepretex="\PassOptionsToClass{final}{bfhbeamer}" -jobname="%A-slides" $(TEX_FILES)
	@echo '** [DONE] The $(filter $(LECTURE_PREFIX),$(MAKECMDGOALS)) file compiled in presentation mode'
endif

handouts:
ifeq ( , $(TEX_FILES))
	@latexmk -lualatex -usepretex="\PassOptionsToClass{paperNotes}{bfhbeamer}" -jobname="%A-print"
	@echo '** [DONE] All available TEX files compiled in paperNotes mode'
else
	@latexmk -lualatex -usepretex="\PassOptionsToClass{paperNotes}{bfhbeamer}" -jobname="%A-print" $(TEX_FILES)
	@echo '** [DONE] The $(filter $(LECTURE_PREFIX),$(MAKECMDGOALS)) file compiled in paperNotes mode'
endif

printouts:
ifeq ( , $(TEX_FILES))
	@latexmk -lualatex -usepretex="\PassOptionsToClass{beamerarticle}{bfhbeamer}" -jobname="%A-reader"
	@echo '** [DONE] All available TEX files compiled in article mode'
else
	@latexmk -lualatex -usepretex="\PassOptionsToClass{beamerarticle}{bfhbeamer}" -jobname="%A-reader" $(TEX_FILES)
	@echo '** [DONE] The $(filter $(LECTURE_PREFIX),$(MAKECMDGOALS)) file compiled in article mode'
endif

tabletnotes:
ifeq ( , $(TEX_FILES))
	@latexmk -lualatex -usepretex="\PassOptionsToClass{tabletNotes}{bfhbeamer}" -jobname="%A-tablet"
	@echo '** [DONE] All available TEX files compiled in tabletNotes mode'
else
	@latexmk -lualatex -usepretex="\PassOptionsToClass{tabletNotes}{bfhbeamer}" -jobname="%A-tablet" $(TEX_FILES)
	@echo '** [DONE] The $(filter $(LECTURE_PREFIX),$(MAKECMDGOALS)) file compiled in tabletNotes mode'
endif

%:
	@:

clean:
	@latexmk -c
	@find . -iname '*~' -exec rm {} \;

mrproper:
	@latexmk -C
	@rm -rf _build
