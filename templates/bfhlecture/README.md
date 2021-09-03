## How to build using LaTeXmk

 * Build beamer presentation mode (slides) of FILE.tex. If there is no *.tex file passed to the command all tex files will be processed.
 ```
  latexmk -lualatex  -pv -usepretex="\PassOptionsToClass{final}{bfhbeamer}" -jobname="%A-slides" FILE.tex
 ```
 * Build beamer handout mode (optimized for tablet use) of FILE.tex. If there is no *.tex file passed to the command all tex files will be processed.
 ```
  latexmk -lualatex  -pv -usepretex="\PassOptionsToClass{tabletNote}{bfhbeamer}" -jobname="%A-tablet" FILE.tex
 ```
 * Build beamer handout mode (optimized for printout use) of FILE.tex. If there is no *.tex file passed to the command all tex files will be processed.
 ```
  latexmk -lualatex  -pv -usepretex="\PassOptionsToClass{paperNote}{bfhbeamer}" -jobname="%A-printout" FILE.tex
 ```
 * (TODO) Build beamer in article mode (optimized as a reader) of FILE.tex. If there is no *.tex file passed to the command all tex files will be processed.
 ```
  latexmk -lualatex  -pv -usepretex="\PassOptionsToClass{type=beamerarticle}{bfhbeamer}" -jobname="%A-article" FILE.tex
 ```
