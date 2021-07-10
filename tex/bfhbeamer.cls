\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{bfhbeamer}[2021/02/07 BFH beamer class]

%% The package provides hooks for the execution of commands before or after loading files, classes or packages.
\RequirePackage{scrlfile}

\RequirePackage{handoutWithNotes}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Option Processing START

\DeclareOption{tabletNotes}{\PassOptionsToClass{handout}{beamer}}
\DeclareOption{paperNotes}{\PassOptionsToClass{handout}{beamer}
 \AfterClass{beamer}{
   \pgfpagesuselayout{3 on 1 with diamonds}[a4paper,border shrink=5mm] 
 }% End ``AfterClass''
}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax

%% Option Processing END
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%

\LoadClass[aspectratio=169,xcolor={table,hyperref}]{beamer}

\usetheme{BFH}

\endinput