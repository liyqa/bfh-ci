\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{bfhlaboratory}[2021/02/17 BFH laboratory class]

%% The package provides hooks for the execution of commands before or after loading files, classes or packages.
\RequirePackage{scrlfile}
% For if clauses
\RequirePackage{ifthen}
%% Loading packages for internationalization
\RequirePackage{translations}
\LoadDictionary{bfhtranslations}
%% Option Processing START
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Process Options created for bfharticle
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% bfhcolors
\DeclareOption{coated}{\PassOptionsToClass{coated}{bfhcolors}}
% Pass all other Options to bfhlayout
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{bfhlayout}}
% Pass all other Options to scrartcl
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrartcl}}
\ProcessOptions\relax
%% Option Processing END
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\AfterClass{scrartcl}{\renewcommand{\maketitle}{\@titleWithBanner}%
  % \ATEndOf.. is necessary in order to make scrbook commands like \maketitle
  % visible
}% End ``AfterClass''

\LoadClass{scrartcl}
%% Pass DIV-Value here, not in the template!
%\KOMAoptions{DIV=20,footinclude=on,headinclude=on}
%% Include header and footer into the typearea.
%% Otherwise header or footer could be outside paper
%\KOMAoptions{footinclude=on,headinclude=on}
%\KOMAoptions{DIV=calc,paper=a4,paper=portrait}

%% Loading BFH specific packages
\RequirePackage{bfhcolors}
\RequirePackage{bfhfonts}
\RequirePackage{bfhlayout}
\RequirePackage{bfhhelpers}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% General Variable Definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
\DeclareAuthorVariable{titleabstract}    % -- TODO documentation
\DeclareAuthorVariable{titleobjectives}  % -- TODO documentation


%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% General Command Definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Colors
%% Secondary Color for Graphics, Tables etc.
%% Naming: BFH*Color*light|middle|dark, e.g. BFHGreenDark, BFHBlueLight, etc.
%% Possible Color Values: Green, Blue, Purple, Ocher  -- see bfhcolors.sty
\providecommand{\seccolor}{BFHLightGreen}  % -- default value
%%
%% Display abstract on title page if variable "\titleabstract{}" is set.
%%
\RequirePackage{abstract}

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
\setcounter{tocdepth}{2}
\setcounter{secnumdepth}{2}
\automark*{section}

%% ----------------------- Default style
% \makeatletter
% \ihead{\includegraphics[height=14mm]{\Logoplain}}
% \ohead{}  % clear the outer head
% \chead{}
% \ofoot{\GetTranslation{page-of-pages}}  % the pagenumber in the outer part of the foot, also on plain pages
% \cfoot{}%
% \ifoot{\GetTranslation{Bern University of Applied Sciences}} % Name and title beneath each other in the inner part of the foot
% \makeatother
%% -----------------------


%====================== TITLE for BFH Article ===================================
\makeatletter%
\newcommand{\@titleWithBanner}{%
  \thispagestyle{empty}%
  \storeareas\areadefaults
  \areaset[current]{\paperwidth}{\paperheight}
  
  \begin{titlepage}
  {\parskip=0pt % switch off parskip
  \titlebanner
  \par\vskip50pt

  {\hspace*{\titleborder@left}\textcolor{BFHGray}{\large\@author}\par\vspace*{.5em}}
  {\hspace*{\titleborder@left}\textcolor{BFHGray}{\large \GetTranslation{version-of-date}}\par\vspace*{.5em}}
  \@ifauthorvariable{advisor}{%
     \par\vspace*{2em}
     \hspace*{\titleborder@left}\textcolor{BFHGray}{\large\GetTranslation{Advisor}~:~\vars@advisor}
     \par\vspace*{-1.5em}
  }{}
  \@ifauthorvariable{modulename}{%
      \par\vspace*{2em}
     \hspace*{\titleborder@left}\textcolor{BFHGray}{\large\GetTranslation{Module name}~:~\vars@modulename}
  }{}\par
  \vfill

  \@ifauthorvariable{titleabstract}{
    \titlebox{\input{\vars@titleabstract}}
  }{}
  \par
  \@ifauthorvariable{titleobjectives}{
    \input{\vars@titleobjectives}
  }{}
  \par\vskip10pt
  \titlefooter
  \par\vskip70pt
  } % end no parskip env
  \end{titlepage}

  \cleardoublepage
  \areadefaults

}
\makeatother
