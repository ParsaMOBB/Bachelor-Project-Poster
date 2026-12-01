% !TeX program = xelatex
% English A1 poster. Same page, colours, and panel idea as the Persian
% tehran-poster, but nothing here is right-to-left and no Persian font or
% digit mapping is loaded. TeX Gyre Heros is the TeX Live Helvetica, the usual
% sans for an academic poster; it is bundled so the build does not depend on
% the Persian font set.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{english-poster}[2026/12/02 English A1 poster]

\LoadClass[12pt]{article}

\RequirePackage[
  paperwidth=59.4cm,
  paperheight=84.1cm,
  margin=0pt,
  noheadfoot
]{geometry}
\RequirePackage{fontspec}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\usetikzlibrary{calc,positioning}
\RequirePackage{amsmath,amssymb}
\RequirePackage{enumitem}
\RequirePackage{ragged2e}
\RequirePackage{hyperref}
\hypersetup{hidelinks,unicode=true}

\setmainfont[
  Path=fonts/,
  Extension=.otf,
  UprightFont=texgyreheros-regular,
  BoldFont=texgyreheros-bold,
  ItalicFont=texgyreheros-italic,
  BoldItalicFont=texgyreheros-bolditalic,
  Scale=1
]{texgyreheros}
\renewcommand{\familydefault}{\sfdefault}

\definecolor{PosterPurple}{HTML}{57215D}
\definecolor{PosterPurpleLight}{HTML}{6E2A76}
\definecolor{PosterBlue}{HTML}{55C6EC}
\definecolor{PosterText}{HTML}{151515}
\definecolor{PosterMuted}{HTML}{555555}
\definecolor{PosterPanel}{HTML}{FFFFFF}
\definecolor{PosterGreen}{HTML}{1C7C54}
\definecolor{PosterRed}{HTML}{C0392B}

\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{.28cm}
\setlist[itemize]{nosep,leftmargin=1.15cm,label=\textbullet}
\AtBeginDocument{%
  \fontsize{20}{26}\selectfont
  \color{PosterText}%
}

\def\PosterTitle{Title}
\def\PosterStudent{}
\def\PosterSupervisor{}
\def\PosterAffiliation{}
\def\PosterDate{}
\def\PosterLeftLogo{assets/engineering-logo.png}
\def\PosterRightLogo{assets/ut-logo.png}

\pgfkeys{
  /english poster/.is family,
  /english poster,
  title/.store in=\PosterTitle,
  student/.store in=\PosterStudent,
  supervisor/.store in=\PosterSupervisor,
  affiliation/.store in=\PosterAffiliation,
  date/.store in=\PosterDate,
  left logo/.store in=\PosterLeftLogo,
  right logo/.store in=\PosterRightLogo,
}
\newcommand{\PosterSetup}[1]{\pgfkeys{/english poster,#1}}

\newlength\PosterPanelPadding
\setlength\PosterPanelPadding{1.25cm}

\newcommand{\PosterBackground}{%
  \begin{tikzpicture}[remember picture,overlay]
    \fill[PosterPurple] (current page.south west) rectangle (current page.north east);
    \node[anchor=center,inner sep=0,opacity=.42] at (current page.center)
      {\includegraphics[width=\paperwidth,height=\paperheight]{assets/electronics-background.png}};
  \end{tikzpicture}%
}

\newcommand{\PosterHeader}{%
  \begin{tikzpicture}[remember picture,overlay]
    \node[anchor=north west,rounded corners=.7cm,fill=PosterPanel,
      minimum width=56.8cm,minimum height=8.6cm,inner sep=0]
      (posterheader) at ([xshift=1.3cm,yshift=-.85cm]current page.north west) {};
    \node[anchor=west,inner sep=0] at ([xshift=.9cm]posterheader.west)
      {\includegraphics[width=6.6cm,height=5.6cm,keepaspectratio]{\PosterLeftLogo}};
    \node[anchor=east,inner sep=0] at ([xshift=-.9cm]posterheader.east)
      {\includegraphics[width=5.6cm,height=5.6cm,keepaspectratio]{\PosterRightLogo}};
    \node[anchor=center,inner sep=0] at (posterheader.center) {%
      \begin{minipage}{40cm}\centering
        {\bfseries\fontsize{40}{48}\selectfont \PosterTitle\par}
        \vspace{.28cm}
        {\fontsize{22}{28}\selectfont
          Student: \PosterStudent\hspace{1.1cm}Supervisor: \PosterSupervisor\par}
        {\fontsize{18}{24}\selectfont
          \PosterAffiliation
          \ifx\PosterDate\empty\else\quad--\quad\PosterDate\fi\par}
      \end{minipage}%
    };
  \end{tikzpicture}%
}

\newsavebox\PosterBodyBox
\newlength\PosterBlockHeight
\newlength\PosterWantedHeight
\newcommand{\PosterTitleSize}{36}

\NewDocumentCommand{\PosterAutoBlock}{O{20} m m m m +m}{%
  \sbox\PosterBodyBox{%
    \begin{minipage}{\dimexpr#5-2\PosterPanelPadding\relax}
      \centering
      {\bfseries\fontsize{\PosterTitleSize}{\dimexpr\PosterTitleSize pt+8pt\relax}\selectfont #2\par}
      \vspace{.22cm}
      \justifying\mdseries
      \fontsize{#1}{\dimexpr#1pt+6pt\relax}\selectfont #6
    \end{minipage}%
  }%
  \setlength\PosterBlockHeight{\dimexpr\ht\PosterBodyBox+\dp\PosterBodyBox+1.35cm\relax}%
  \typeout{POSTER PANEL HEIGHT [#2] = \the\PosterBlockHeight}%
  \begin{tikzpicture}[remember picture,overlay]
    \node[anchor=north west,rounded corners=.62cm,fill=PosterPanel,
      minimum width=#5,minimum height=\PosterBlockHeight,inner sep=0]
      (posterautoblock) at ([xshift=#3,yshift=-#4]current page.north west) {};
    \node[anchor=north west,inner sep=0] at
      ([xshift=\PosterPanelPadding,yshift=-.72cm]posterautoblock.north west)
      {\usebox\PosterBodyBox};
  \end{tikzpicture}%
}

% Stretch the panel down to #5 (a y measured from the top) when the body is
% shorter, so the two columns end on the same line. The body stays at the top.
\NewDocumentCommand{\PosterAutoBlockTo}{O{20} m m m m m +m}{%
  \sbox\PosterBodyBox{%
    \begin{minipage}{\dimexpr#6-2\PosterPanelPadding\relax}
      \centering
      {\bfseries\fontsize{\PosterTitleSize}{\dimexpr\PosterTitleSize pt+8pt\relax}\selectfont #2\par}
      \vspace{.22cm}
      \justifying\mdseries
      \fontsize{#1}{\dimexpr#1pt+6pt\relax}\selectfont #7
    \end{minipage}%
  }%
  \setlength\PosterBlockHeight{\dimexpr\ht\PosterBodyBox+\dp\PosterBodyBox+1.35cm\relax}%
  \typeout{POSTER NATURAL [#2] = \the\PosterBlockHeight}%
  \setlength\PosterWantedHeight{\dimexpr#5-#4\relax}%
  \ifdim\PosterWantedHeight>\PosterBlockHeight
    \setlength\PosterBlockHeight{\PosterWantedHeight}%
  \fi
  \typeout{POSTER PANEL HEIGHT [#2] = \the\PosterBlockHeight\space (wanted \the\PosterWantedHeight)}%
  \begin{tikzpicture}[remember picture,overlay]
    \node[anchor=north west,rounded corners=.62cm,fill=PosterPanel,
      minimum width=#6,minimum height=\PosterBlockHeight,inner sep=0]
      (posterautoblock) at ([xshift=#3,yshift=-#4]current page.north west) {};
    \node[anchor=north west,inner sep=0] at
      ([xshift=\PosterPanelPadding,yshift=-.72cm]posterautoblock.north west)
      {\usebox\PosterBodyBox};
  \end{tikzpicture}%
}

\NewDocumentCommand{\PosterAutoBlockBottom}{O{20} m m m m +m}{%
  \sbox\PosterBodyBox{%
    \begin{minipage}{\dimexpr#5-2\PosterPanelPadding\relax}
      \centering
      {\bfseries\fontsize{\PosterTitleSize}{\dimexpr\PosterTitleSize pt+8pt\relax}\selectfont #2\par}
      \vspace{.18cm}
      \justifying\mdseries
      \fontsize{#1}{\dimexpr#1pt+5pt\relax}\selectfont #6
    \end{minipage}%
  }%
  \setlength\PosterBlockHeight{\dimexpr\ht\PosterBodyBox+\dp\PosterBodyBox+1.20cm\relax}%
  \typeout{POSTER PANEL HEIGHT [#2] = \the\PosterBlockHeight}%
  \begin{tikzpicture}[remember picture,overlay]
    \node[anchor=south west,rounded corners=.62cm,fill=PosterPanel,
      minimum width=#5,minimum height=\PosterBlockHeight,inner sep=0]
      (posterfooterblock) at ([xshift=#3,yshift=#4]current page.south west) {};
    \node[anchor=north west,inner sep=0] at
      ([xshift=\PosterPanelPadding,yshift=-.65cm]posterfooterblock.north west)
      {\usebox\PosterBodyBox};
  \end{tikzpicture}%
}

\newlength\PosterCalloutWidth
\newcommand{\PosterHighlight}[2][PosterBlue]{%
  \par\vspace{.12cm}%
  \setlength\PosterCalloutWidth{\dimexpr\linewidth-1.1cm\relax}%
  \noindent\begin{tikzpicture}
    \node[fill=#1!13,draw=#1!55,line width=1.1pt,rounded corners=.32cm,
      inner sep=.38cm,text width=\PosterCalloutWidth,align=justify] {#2};
  \end{tikzpicture}\par\vspace{.12cm}%
}

\newcommand{\PosterLead}[1]{\textbf{#1}\hspace{.15cm}}
\newcommand{\code}[1]{\texttt{#1}}

\endinput
