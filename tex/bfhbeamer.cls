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
	beamerarticle .bool_gset:N = \g__ptxcd_beamerarticle_bool,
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
}
\ExplSyntaxOff

\expandafter\ifx\csname normalsize\endcsname\relax
\else
\endinput
\fi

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


\endinput