\NeedsTeXFormat{LaTeX2e}

\ProvidesClass{thesis}[2016/03/01 Thesis Class]

%---------%
% Options %
%---------%

\DeclareOption{dvipdfmx}{
    \newcommand{\@driver}{dvipdfmx}
    \newcommand{\@drivergeo}{dvipdfm}
}
\DeclareOption{dvips}{
    \newcommand{\@driver}{dvips}
    \newcommand{\@drivergeo}{dvips}
}
\DeclareOption{pdftex}{
    \newcommand{\@driver}{pdftex}
    \newcommand{\@drivergeo}{pdftex}
}

\newif\if@draft
\DeclareOption{draft}{\@drafttrue}

\newif\if@showframe
\DeclareOption{showframe}{\@showframetrue}

\newif\if@print
\DeclareOption{print}{\@printtrue}

\newif\if@epigraph
\DeclareOption{epigraph}{\@epigraphtrue}

\newif\if@forciaco
\DeclareOption{forciaco}{\@forciacotrue}

\ProcessOptions\relax

%--------%
% Layout %
%--------%

\LoadClass[10pt]{book}

\RequirePackage[english]{babel}
\RequirePackage[UKenglish]{isodate}
\cleanlookdateon
\RequirePackage[utf8]{inputenc}

\RequirePackage[T1]{fontenc} % 8-bit encoding and uses fonts that have 256 glyphs
\RequirePackage[tracking=smallcaps]{microtype}
\RequirePackage{textcase}

\DeclareRobustCommand{\spacedallcaps}[1]{\textls[10]{\scshape \MakeTextUppercase{#1}}}

\RequirePackage{enumitem}

\if@print
    \RequirePackage[\@driver,
                    dvipsnames,
                    monochrome]
                    {xcolor}
    \colorlet{MidnightBlue}{Black!70!}
\else
    \RequirePackage[\@driver,
                    dvipsnames]
                    {xcolor}
\fi

\renewcommand{\familydefault}{\rmdefault}

\RequirePackage{setspace}
\linespread{1.33}

\RequirePackage[\@driver,final]{graphicx}

\if@forciaco
    \RequirePackage[paper=a4paper,
                    layoutwidth=16cm,
                    layoutheight=24cm,
                    layouthoffset=2.5cm,
                    layoutvoffset=2.8cm,
                    left=2cm,
                    right=2cm,
                    top=2cm,
                    bottom=2cm,
                    textwidth=12cm,
                    includehead,
                    includefoot,
                    \@drivergeo,
                    \if@showframe,showframe\fi]{geometry}
\else
    \RequirePackage[paperwidth=16cm,
                    paperheight=24cm,
                    left=2cm,
                    right=2cm,
                    top=2cm,
                    bottom=2cm,
                    textwidth=12cm,
                    includehead,
                    includefoot,
                    \@drivergeo,
                    \if@showframe,showframe\fi]{geometry}
\fi

\RequirePackage{fancyhdr}
\pagestyle{fancy}
\renewcommand{\chaptermark}[1]{\markboth{\thechapter.\ #1}{\thechapter.\ #1}}
\renewcommand{\sectionmark}[1]{\markright{\thesection.\ #1}}
\fancyhf{}
\fancyhead[LE]{\nouppercase{\leftmark}}
\fancyhead[RO]{\nouppercase{\rightmark}}
\fancyfoot[LE,RO]{\thepage}
\renewcommand{\headrulewidth}{0.5pt}
\renewcommand{\footrulewidth}{0.5pt}

%---------------%
% Miscellaneous %
%---------------%

\RequirePackage{caption}
\captionsetup[figure]{labelfont={color=MidnightBlue}}
\captionsetup[table]{labelfont={color=MidnightBlue}}
\RequirePackage{tikz}
\RequirePackage{tikzscale}
\usetikzlibrary{patterns}
\usetikzlibrary{trees}
\usetikzlibrary{snakes}
\RequirePackage{lipsum} % only for generating dummy text
\RequirePackage[official]{eurosym}
\RequirePackage{array}

%-------------%
% Mathematics %
%-------------%

\RequirePackage{mathtools}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{mathrsfs}
\RequirePackage{bbm}
\RequirePackage{bm}

\RequirePackage{amsthm}

\theoremstyle{plain}
\newtheorem{theorem}{\color{MidnightBlue}\rm Theorem}[section]
\newtheorem{proposition}{\color{MidnightBlue}\rm Proposition}[section]
\newtheorem{corollary}{\color{MidnightBlue}\rm Corollary}[section]
\newtheorem{lemma}{\color{MidnightBlue}\rm Lemma}[section]

\theoremstyle{definition}
\newtheorem{definition}{\color{MidnightBlue}\rm Definition}[section]
\newtheorem{example}{\color{MidnightBlue}\rm Example}[section]

\theoremstyle{remark}
\newtheorem{remark}{\color{MidnightBlue}\rm Remark}[section]

\numberwithin{equation}{section}

\allowdisplaybreaks[1]

%------------%
% Title page %
%------------%

\def\entry#1{
    \centering\parbox[t]{.95\linewidth}{\centering #1}\par\nobreak
}
\def\maketitle{%
    \thispagestyle{empty}\vbox to \vsize{%
        \vfill
        \entry{\spacedallcaps{\@title}}
        \vspace{2cm}
        \entry{\emph{Thèse présentée et soutenue publiquement le \@date~par}}
        % \vspace{0.5cm}
        % \entry{\spacedallcaps{\@date}}
        % \vspace{0.5cm}
        % \entry{\emph{par}}
        \vspace{0.5cm}
        \entry{\spacedallcaps{\@author}}
        \vspace{0.5cm}
        \entry{\emph{en vue de l'obtention du grade de}}
        \vspace{0.5cm}
        \entry{\spacedallcaps{docteur en sciences}}
        \vspace{0.5cm}
        \entry{\emph{de}}
        \vspace{0.5cm}
        \entry{\emph{l'}\spacedallcaps{Université catholique de Louvain}}
        \vspace{2cm}
        \entry{\emph{Jury composé de Messieurs les Professeurs}}
        \vspace{0.5cm}
        \entry{\@committee}
        \vfill
    }
}
\def\title#1{\def\@title{#1}}
\def\author#1{\def\@author{#1}}
\def\date#1{\def\@date{#1}}
\def\committee#1{\def\@committee{#1}}

%-----------------------%
% Chapter heading style %
%-----------------------%

\def\@makechapterhead#1{
    {
        \parindent \z@
        \normalfont
        \ifnum \c@secnumdepth >\m@ne
            \if@mainmatter
                \huge{\color{MidnightBlue}\parbox[t][40pt][t]{\textwidth}{\thechapter}}
                \par\nobreak
            \fi
        \fi
        \interlinepenalty\@M
        \huge{\color{MidnightBlue}\parbox[t][215pt][t]{\textwidth}{#1}}\par\nobreak

    }
}
\def\@schapter#1{
    \@makeschapterhead{#1}%
    \@afterheading
}
\def\@makeschapterhead#1{
    {
        \parindent \z@
        \normalfont
        \interlinepenalty\@M
        \huge{\color{MidnightBlue}\parbox[t][255pt][t]{\textwidth}{#1}}\par\nobreak
    }
}

\if@forciaco
    \RequirePackage[pscoord]{eso-pic}

    \newcommand{\epigraph}[4][0.8]{
        \if@epigraph
            \ifthenelse{\boolean{#4}} {
                \AddToShipoutPictureFG*{
                    \put(124,413.5){
                        \vbox to 255pt {
                            \vfill
                            \hspace{\textwidth minus #1\textwidth}%
                            \parbox{#1\textwidth}{
                                \normalfont%
                                \begin{flushright}
                                    {\itshape{} #2}
                                \end{flushright}
                            }%
                            \par\nobreak%
                            \parbox{\textwidth}{
                                \normalfont%
                                \begin{flushright}
                                    #3
                                \end{flushright}
                            }%
                            \par\nobreak%
                            \vspace{30pt}
                        }
                    }%
                }
            }{}%
        \fi
    }%
\else
    \RequirePackage[texcoord]{eso-pic}

    \newcommand{\epigraph}[4][0.8]{
        \if@epigraph
            \ifthenelse{\boolean{#4}} {
                \AddToShipoutPictureFG*{
                    \put(53,-340){
                        \vbox to 255pt {
                            \vfill
                            \hspace{\textwidth minus #1\textwidth}%
                            \parbox{#1\textwidth}{
                                \normalfont%
                                \begin{flushright}
                                    {\itshape{} #2}
                                \end{flushright}
                            }%
                            \par\nobreak%
                            \parbox{\textwidth}{
                                \normalfont%
                                \begin{flushright}
                                    #3
                                \end{flushright}
                            }%
                            \par\nobreak%
                            \vspace{30pt}
                        }
                    }%
                }
            }{}%
        \fi
    }%
\fi

% \newcommand{\epigraph}[4][0.8]{
%     \if@epigraph
%         \ifthenelse{\boolean{#4}} {
%             \AddToShipoutPictureFG*{
%                 \put(128,413.5){
%                     \vbox to 255pt {
%                         \vfill
%                         \hspace{\linewidth minus #1\linewidth}%
%                         \parbox{#1\linewidth}{
%                             \normalfont%
%                             \begin{flushright}
%                                 {\itshape{} #2}
%                             \end{flushright}
%                         }%
%                         \par\nobreak%
%                         \parbox{\linewidth}{
%                             \normalfont%
%                             \begin{flushright}
%                                 #3
%                             \end{flushright}
%                         }%
%                         \par\nobreak%
%                         \vspace{30pt}
%                     }
%                 }%
%             }
%         }{}%
%     \fi
% }%

% or

% \RequirePackage[Lenny]{fncychap}
% \ChTitleVar{\huge\bfseries\rm}

%-----------------------%
% Section heading style %
%-----------------------%

\RequirePackage{titlesec}

\titleformat{\section}{\color{MidnightBlue}\rm\Large}{\color{MidnightBlue}\thesection}{1em}{}
\titleformat{\subsection}{\color{MidnightBlue}\rm\large\itshape}{\color{MidnightBlue}\thesubsection}{1em}{}
\titleformat{\subsubsection}{\color{MidnightBlue}\rm}{\color{MidnightBlue}\thesubsubsection}{1em}{}

\RequirePackage{needspace}
\let\OldSection\section
\renewcommand{\section}{\needspace{3\baselineskip}\OldSection}

%------------%
% Blank page %
%------------%

\def\cleardoublepage{\clearpage
    \if@twoside
        \ifodd
            \c@page
        \else
            \hbox{}
            \vspace*{\fill}
            \if@draft
                \begin{center}
                    \uppercase{Blank page}
                \end{center}
            \fi
            \vspace{\fill}
            \thispagestyle{empty}
            \newpage
            \if@twocolumn
                \hbox{}
                \newpage
            \fi
        \fi
    \fi
}

%-----%
% PDF %
%-----%

\RequirePackage[final,
                bookmarks=true,
                hidelinks,
                breaklinks=true,
                \@driver,
                colorlinks=true,
                allcolors=Bittersweet]
                {hyperref}
\urlstyle{same}
\RequirePackage{url}
\RequirePackage{bookmark}

%-------%
% Table %
%-------%

\RequirePackage{booktabs}

%--------------%
% Bibliography %
%--------------%

\RequirePackage[comma]{natbib}
\bibliographystyle{thesis}
\newcommand\harvardand{\&}

%-------%
% Index %
%-------%

\RequirePackage{makeidx}
\makeindex
\RequirePackage[totoc]{idxlayout}

\endinput
