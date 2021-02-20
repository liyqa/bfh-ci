##
## Adapt previewer settings
#
#$dvi_previewer = 'start xdvi -watchfile 1.5';
#$ps_previewer  = 'start gv --watch';
$pdf_previewer = 'start evince';

##
## EPS to PDF conversion hook
##
@cus_dep_list = (@cus_dep_list, "eps pdf 0 eps2pdf");
sub eps2pdf {
   system("epstopdf $_[0].eps");
   }

##
## GLO to GLS conversion hook
##
add_cus_dep( 'slo', 'sls', 0, 'makeglossaries' );
add_cus_dep( 'acn', 'acr', 0, 'makeglossaries' );
add_cus_dep( 'glo', 'gls', 0, 'makeglossaries' );
$clean_ext .= "slo sls slg acr acn alg glo gls glg";
sub makeglossaries {
   my ($base_name, $path) = fileparse( $_[0] );
   pushd $path;
   my $return = system "makeglossaries", $base_name;
   popd;
   return $return;
}

##
## Set default TeX file
##
#@default_files = ('reportTitle.tex');

##
## Latexmk build properties
##
$pdf_mode = 1;
$postscript_mode = $dvi_mode = 0;
$bibtex_use = 1;
$latex = 'latex  %O  --shell-escape %S';
#$pdflatex = 'pdflatex -file-line-error -interaction=nonstopmode -shell-escape';
$pdflatex = 'lualatex -file-line-error -shell-escape %O %S';

##
## Build directory
##
$out_dir = '_build';

##
## Post process hooks (Linux, OS X only; For Windows install used CLI tools)
##
## Copy PDF to a sub directory named "_output"
#$success_cmd = 'mkdir -p _output && cp _build/*.pdf _output/';
## Copy PDF to a sub directory named "_output" and create a link from top level to the PDF file
#$success_cmd = 'mkdir -p _output && cp _build/*.pdf _output/ && ln -s _output/%R.pdf';

##
## List of file extensions to clean up
## 
$clean_ext .= '%R.aux %R.dvi %R.log %R.out tex~';
$clean_full_ext = 'bbl synctex.gz';
