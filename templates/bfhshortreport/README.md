## How to use this template
Install a recent LaTeX distribution and the most recent bfh-ci. How to do so is in detail described in the online user manual. Follow the instructions for your operating system.
 * https://latex.ti.bfh.ch

The "*.tex" is a LaTeX document including a preamble and a LaTeX body with placeholder text. We recommend to use this example to get started quick for writing short reports such as a laboratory report. As for an example of how to include references (so called citations) to online article, articles, books etc. we recommend to use biblatex. The bibliography database will be stored in a so called ".bib" files. The content of such a file follows the definitions described in biblatex user manual. Use the file "sample.bib" to start off.

To compile the LaTeX document use your favorite LaTeX editor along with the TeX compiler (supported pdflatex, xelatex, and lualatex). If you use latexmk on the command line the command given below does the compilation.

```
latexmk
```

There is a local `latexmk` configuration file called ".latexmkrc". The file contains some pre-configurations such as the name of the output directory ("_build") and default latex compiler ("lualatex"). Modify or delete this file.

