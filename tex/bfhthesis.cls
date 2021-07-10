\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{bfhthesis}[2021/02/07 BFH thesis class]

%% The package provides hooks for the execution of commands before or after loading files, classes or packages.
\RequirePackage{scrlfile}
% For if clauses
\RequirePackage{ifthen}
% For calculations
\RequirePackage{calc}
%% Option Processing START
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Process Options created for bfharticle
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% bfhcolors
\DeclareOption{coated}{\PassOptionsToClass{coated}{bfhcolors}}
% Pass all other Options to scrartcl
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrreprt}}
\ProcessOptions\relax
%% Option Processing END
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\AfterClass{scrreprt}{\renewcommand{\maketitle}{\@titleWithSplendit}%
  % \ATEndOf.. is necessary in order to make scrbook commands like \maketitle
  % visible
}% End ``AfterClass''

\LoadClass{scrreprt}
%% Pass DIV-Value here, not in the template!
%\KOMAoptions{DIV=20,footinclude=on,headinclude=on}
%% Include header and footer into the typearea.
%% Otherwise header or footer could be outside paper
%\KOMAoptions{footinclude=on,headinclude=on}

%% Loading BFH specific packages
\RequirePackage{bfhhelpers}
\RequirePackage{bfhcolors}
\RequirePackage{bfhfonts}
\RequirePackage{bfhlayout}
\RequirePackage{bfhenvironments}

%% Loading packages for internationalization
\RequirePackage{translations}
\LoadDictionary{bfhtranslations}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% General Variable Definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% General Command Definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Colors
%% Secondary Color for Graphics, Tables etc.
%% Naming: BFH*Color*light|middle|dark, e.g. BFHGreenDark, BFHBlueLight, etc.
%% Possible Color Values: Green, Blue, Purple, Ocher  -- see bfhcolors.sty
\providecommand{\seccolor}{BFH-LightGreen}  % -- default value
%\providecommand{\declarationOfAuthorship}{\@declarationOfAuthorship} 
%%
%% Set proper default heading color
%%
\renewcommand{\@defaultheadingcolor}{BFH-GrayPrimary}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Begin class style definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%
%\renewcommand*\sectionpagestyle{bfhArticle-body} 
%\renewcommand*\titlepagestyle{plain}
\setlength{\parindent}{0pt}
%\setlength{\parskip}{2pt}
\renewcommand{\baselinestretch}{1.15}

%\pagestyle{scrheadings}
\setkomafont{pagehead}{\normalfont\sffamily}
\setkomafont{pagefoot}{\normalfont\sffamily\scriptsize}
\setlength{\topmargin}{1em}
\setcounter{tocdepth}{2}
\setcounter{secnumdepth}{2}
\automark*{chapter}
%% ----------------------- TOC Style
\RedeclareSectionCommand[%
    ,beforeskip=1.15em plus 1pt%
    ,tocentryformat=\normalfont%
]{section}

\RedeclareSectionCommand[%
  ,tocindent=2.38em%
  ,tocnumwidth=3.38em%
]{subsection}

\DeclareTOCStyleEntry[%
    ,dynnumwidth=true%
    ,numwidth=2.38em
    ,numsep=\skillmon@numsep%
    ,pagenumberbox=\skillmon@pagenumberbox%
]{tocline}{table}

\DeclareTOCStyleEntry[%
    ,dynnumwidth=true%
    ,numwidth=2.38em%
    ,numsep=\skillmon@numsep%
    ,pagenumberbox=\skillmon@pagenumberbox%
]{tocline}{figure}


%% ----------------------- Default style
% \makeatletter
 \ihead*{\includegraphics[height=14mm]{\Logoplain}}
% \ohead{}  % clear the outer head
% \chead{}
%% \pagemark
\ofoot*{\GetTranslation{page-of-pages}}  % the pagenumber in the outer part of the foot, also on plain pages
% \ofoot{}  % the pagenumber in the outer part of the foot, also on plain pages
% \cfoot{}%
% \ifoot{} % Name and title beneath each other in the inner part of the foot
% \makeatother
%% -----------------------

%====================== TITLE for BFH Thesis ===================================
\makeatletter%
\newcommand{\@titleWithSplendit}{%
  \thispagestyle{empty}%
  \storeareas\areadefaults
  \areaset[current]{\paperwidth}{\paperheight}

  \begin{titlepage}
  {\parskip=0pt % switch off parskip

  \titlesplendid

  \hspace*{\titleborder@left}\begin{minipage}{\linewidth-\titleborder@left-2\parskip-\medskipamount-70pt}
  \@ifauthorvariable{titleheadingcolor}{ % true
    \noindent\textcolor{\vars@titleheadingcolor}{\Huge\bfseries\@title}
  }{ % false
    \noindent\textcolor{\@defaultheadingcolor}{\Huge\bfseries\@title}
  }
  \end{minipage}

  \@ifauthorvariable{subtitle}{
    \par\bigskip
    \hspace*{\titleborder@left}\begin{minipage}{\linewidth-\titleborder@left-2\parskip-\medskipamount-70pt}
    \@ifauthorvariable{titleheadingcolor}{ % true
       \noindent\textcolor{\vars@titleheadingcolor}{\Large\bfseries\vars@subtitle}
    }{ % false
       \noindent\textcolor{\@defaultheadingcolor}{\Large\bfseries\vars@subtitle}
    }
    \end{minipage}
  }{ }
  
  \par\vskip70pt
  
  \hspace*{\titleborder@left}\begin{minipage}{\linewidth-\titleborder@left-2\parskip-\medskipamount-70pt}
  \textcolor{BFH-Gray}{\large
    \begin{tabular}{@{}p{0.3\textwidth}|p{0.01\textwidth}l}%
    \@ifauthorvariable{degreeprogramme}{%
      \GetTranslation{Degreeprogramme} & &\vars@degreeprogramme\\
    }{}% ENDIF
		\GetTranslation{Author}  & & \@author \\
 		\GetTranslation{Advisor}  &  & \vars@advisor \\
    \@ifauthorvariable{coadvisor}{%	
      \GetTranslation{Co-advisor} & &\vars@coadvisor\\
    }{}% ENDIF
		\@ifauthorvariable{projectpartner}{%
      \GetTranslation{Project partner} & & \vars@projectpartner\\
    }{}% ENDIF
    \@ifauthorvariable{expert}{%
      \GetTranslation{Expert} & & \vars@expert\\
    }{}% ENDIF
    \end{tabular}
    }
  \end{minipage}
   
  \par\vskip40pt
  \hspace*{\titleborder@left}\begin{minipage}{\linewidth-\titleborder@left-2\parskip-\medskipamount-70pt}
    \noindent\textcolor{BFH-Gray}{\large\GetTranslation{version-of-date}}
  \end{minipage}
 
 \vfill

 \titlefooter
 \par\vskip70pt
 } % end no parskip env
 \end{titlepage}

 \cleardoublepage
 \areadefaults

}
\makeatother
