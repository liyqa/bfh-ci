\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{bfhbeamer}[2021/02/07 BFH beamer class]

%% The package provides hooks for the execution of commands before or after loading files, classes or packages.
\RequirePackage{l3keys2e}

\RequirePackage{handoutWithNotes}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Option Processing START

\ExplSyntaxOn
\keys_define:nn {ptxcd/beamer} {
	authorontitle .code:n = \PassOptionsToPackage{authorontitle=#1}{beamerinnerthemeBFH},
	logofile .code:n = \PassOptionsToPackage{logofile=#1}{beamerinnerthemeBFH},
	enforce-title-logo .code:n = \PassOptionsToPackage{enforce-title-logo=#1}{beamerinnerthemeBFH},
	beamerarticle .bool_gset:N = \g__ptxcd_beamerarticle_bool,
	printNotes .bool_gset:N = \g__ptxcd_printNotes_bool,
	printNotes .initial:n = false,
}
\ExplSyntaxOff

\PassOptionsToClass{aspectratio=169}{beamer}

\DeclareOption{tabletNotes}{\PassOptionsToClass{handout}{beamer}}
\DeclareOption{paperNotes}{\PassOptionsToClass{handout}{beamer}
	\AtEndOfClass{
		\pgfpagesuselayout{3 on 1 with diamonds}[a4paper,border shrink=5mm]
	}% End ``AfterClass''
}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessKeysOptions{ptxcd/beamer}
\ProcessOptions\relax

\ExplSyntaxOn
\bool_if:NT \g__ptxcd_beamerarticle_bool {
	\LoadClassWithOptions{bfhpub}
	\endinput
}
\ExplSyntaxOff

%% Option Processing END
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\LoadClass{beamer}

\ExplSyntaxOn
\dim_new:N \g__ptxcd_logo_height_dim
\dim_gset:Nn  \g__ptxcd_logo_height_dim {0.125\paperheight}

\setbeamersize{
	text~margin~left=.6\g__ptxcd_logo_height_dim, text~margin~right=.6\g__ptxcd_logo_height_dim
}

\ExplSyntaxOff

\usetheme{BFH}

\ExplSyntaxOn
\bool_if:NT \g__ptxcd_printNotes_bool {
	\bool_new:N \l__ptxcd_printslides_border_bool
	\int_new:N \g__ptxcd_last_shipout_int
	\int_new:N \g__ptxcd_current_note_page_int

	\setbeameroption{show~notes}
	\gdef\beamer@currentmode{handout}
	\setbeamertemplate{note~page}[plain]

	\RequirePackage{pgfpages}

	\expandafter\ifx\csname pgfpages@box@7\endcsname\relax%
	\expandafter\newbox\csname pgfpages@box@7\endcsname%
	\expandafter\ifx\csname pgfpages@box@8\endcsname\relax%
	\expandafter\newbox\csname pgfpages@box@8\endcsname%

	\pgfpagesdeclarelayout{3~slides~on~1~with~notes}{
		\edef\pgfpageoptionheight{\the\paperheight}
		\edef\pgfpageoptionwidth{\the\paperwidth}
		\def\pgfpageoptionborder{1pt}
	}
	{
		\pgfpagesphysicalpageoptions
		{%
			logical~pages=6,%
			physical~height=\pgfpageoptionheight,%
			physical~width=\pgfpageoptionwidth,%
			last~logical~shipout=3,%
		}
		\pgfpageslogicalpageoptions{1}
		{%
			border~shrink=\pgfpageoptionborder,%
			resized~width=.5\pgfphysicalwidth,%
			resized~height=.25\pgfphysicalheight,%
			center=\pgfpoint{.25\pgfphysicalwidth}{.833\pgfphysicalheight},%
			border~code=\bool_if:NT \l__ptxcd_printslides_border_bool {\pgfusepath{stroke}},%
		}%
		\pgfpageslogicalpageoptions{2}
		{%
			border~shrink=\pgfpageoptionborder,%
			resized~width=.5\pgfphysicalwidth,%
			resized~height=.25\pgfphysicalheight,%
			center=\pgfpoint{.25\pgfphysicalwidth}{.5\pgfphysicalheight},%
		}%
		\pgfpageslogicalpageoptions{3}
		{%
			border~shrink=\pgfpageoptionborder,%
			resized~width=.5\pgfphysicalwidth,%
			resized~height=.25\pgfphysicalheight,%
			center=\pgfpoint{.25\pgfphysicalwidth}{.167\pgfphysicalheight},%
			border~code=\bool_if:NT \l__ptxcd_printslides_border_bool {\pgfusepath{stroke}},%
		}%
		\pgfpageslogicalpageoptions{4}
		{%
			border~shrink=\pgfpageoptionborder,%
			resized~width=.5\pgfphysicalwidth,%
			resized~height=.25\pgfphysicalheight,%
			center=\pgfpoint{.75\pgfphysicalwidth}{.833\pgfphysicalheight},%
		}%
		\pgfpageslogicalpageoptions{5}
		{%
			border~shrink=\pgfpageoptionborder,%
			resized~width=.5\pgfphysicalwidth,%
			resized~height=.25\pgfphysicalheight,%
			center=\pgfpoint{.75\pgfphysicalwidth}{.5\pgfphysicalheight},%
			border~code=\bool_if:NT \l__ptxcd_printslides_border_bool {\pgfusepath{stroke}},%
		}%
		\pgfpageslogicalpageoptions{6}
		{%
			border~shrink=\pgfpageoptionborder,%
			resized~width=.5\pgfphysicalwidth,%
			resized~height=.25\pgfphysicalheight,%
			center=\pgfpoint{.75\pgfphysicalwidth}{.167\pgfphysicalheight},%
		}%
	}

	%Modified variant of beamer@outsideframenote
	%based on the definition in beamerbasenotes.sty
	% Copyright 2003--2007 by Till Tantau
	% Copyright 2010 by Vedran Mileti\'c
	% Copyright 2012,2015 by Vedran Mileti\'c, Joseph Wright
	% Copyright 2017,2018 by Louis Stuart, Joseph Wright
	\renewcommand\beamer@outsideframenote[2][]{%
		\beamer@savemode%
		\ifbeamer@inlecture%
			\def\beamer@noteenvstart{}%
			\def\beamer@noteenvend{}%
			\setkeys{beamernotes}{#1}%
			\ifbeamer@notes
				\begingroup
				\setbeamertemplate{itemize~item}{\textbullet}
				\setbeamertemplate{itemize~subitem}{--}
				\setbeamertemplate{enumerate~item}{\insertenumlabel.}
				\setbeamertemplate{enumerate~subitem}{\insertenumlabel.\insertsubenumlabel}
				\def\@oddhead{}
				\def\@oddfoot{}
				\let\@evenhead\@oddhead
				\let\@evenfoot\@oddfoot
				\def\beamer@backgroundtemplate{}%
				\setbeamercolor{item}{fg=black,bg=white}
				\color{black}%
				\nointerlineskip
				\hbox{\hskip-\Gm@lmargin\hskip1cm\vbox to\textheight{%
						%pretend to have ``standard'' margins
						\edef\beamer@origlmargin{\Gm@lmargin}%
						\edef\beamer@origrmargin{\Gm@rmargin}%
						\def\Gm@lmargin{1cm}%
						\def\Gm@rmargin{1cm}%
						\textwidth=\dimexpr\paperwidth-\Gm@lmargin-\Gm@rmargin\relax%
						\hsize=\textwidth%
						\@arrayparboxrestore%
						\vskip-\headheight%
						\def\insertnote{\vbox{}%
							\beamer@noteenvstart#2\beamer@noteenvend%
						}%
						\usebeamertemplate*{note~page}%
						\vfil%
						\vskip-4pt% foot separator
						\vskip-\footheight}\hskip-\Gm@lmargin\hskip1cm}%
				\bool_if:NTF \g__ptxcd_printNotes_bool {
					\int_compare:nF {\the\pgf@currentshipout = \g__ptxcd_last_shipout_int}{
						\int_gset:Nn \g__ptxcd_last_shipout_int {\the\pgf@currentshipout}
						\int_compare:nTF {\g__ptxcd_current_note_page_int=3} {
							\int_gset:Nn \g__ptxcd_current_note_page_int {1}
						} {
							\int_gincr:N \g__ptxcd_current_note_page_int
						}
					}
					\pgfpagescurrentpagewillbelogicalpage{\int_eval:n {\g__ptxcd_current_note_page_int+3}}
					\advance\c@page by-1\relax%
				} {
					\ifbeamer@twoscreensnotes%
						\pgfpagescurrentpagewillbelogicalpage{2}%
						\advance\c@page by-1\relax%
					\fi%
				}
				\clearpage
				\endgroup
			\fi%
		\fi%
		\beamer@resumemode}
	\beamer@twoscreensnotestrue
	\pgfpagesuselayout{3~slides~on~1~with~notes}[a4paper,second~right]

}
\ExplSyntaxOff

\endinput