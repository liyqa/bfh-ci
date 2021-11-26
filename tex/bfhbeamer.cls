\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{bfhbeamer}[2021/02/07 BFH beamer class]

%% The package provides hooks for the execution of commands before or after loading files, classes or packages.
\RequirePackage{l3keys2e}

\RequirePackage{handoutWithNotes}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Option Processing START

\ExplSyntaxOn
\bool_new:N \g__ptxcd_handoutWithNotes_bool

\keys_define:nn {ptxcd/beamer} {
	authorontitle .code:n = \PassOptionsToPackage{authorontitle=#1}{beamerinnerthemeBFH},
	logofile .code:n = \PassOptionsToPackage{logofile=#1}{beamerinnerthemeBFH},
	enforce-title-logo .code:n = \PassOptionsToPackage{enforce-title-logo=#1}{beamerinnerthemeBFH},
	beamerarticle .bool_gset:N = \g__ptxcd_beamerarticle_bool,
	printNotes .code:n = \bool_gset_true:N \g__ptxcd_handoutWithNotes_bool \PassOptionsToPackage{beamer-notes=true}{handoutWithNotes},
	tabletNotes .code:n = \PassOptionsToClass{handout}{beamer},
	paperNotes .code:n = \bool_gset_true:N \g__ptxcd_handoutWithNotes_bool,
}
\ExplSyntaxOff

\PassOptionsToClass{aspectratio=169}{beamer}
\PassOptionsToPackage{table}{xcolor}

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
\bool_if:NT \g__ptxcd_handoutWithNotes_bool {
	\RequirePackage{handoutWithNotes}
	\pgfpagesuselayout{3~on~1~with~notes}[a4paper,border~shrink=5mm]
}
\ExplSyntaxOff

%% ============================== BFHtabular ==================================
\colorlet{BFH-table}{BFH-LightGreen!10}
\colorlet{BFH-tablehead}{BFH-LightGreen!50}
\def\BFH@arraystretch{1.4}
\def\BFH@arrayrulewidth{.08em}

\newcommand*{\setupBFHtabular}{%
	\rowcolors*{1}{BFH-table}{BFH-table}
	\arrayrulecolor{white}%
	\let\arraystretch\BFH@arraystretch%
	\setlength{\arrayrulewidth}{\BFH@arrayrulewidth}%
}

\newenvironment{BFHtabular}[2][c]{%
	\setupBFHtabular
	\begin{tabular}[#1]{#2}%
		\rowcolor{BFH-tablehead}%
	}{\end{tabular}}


\endinput
