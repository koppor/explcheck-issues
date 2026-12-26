%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% File univie-ling-slides
%%
%% Scientific Presentations in (Applied) Linguistics at the University of Vienna
%%
%% This file is part of the univie-ling LaTeX bundle, consisting of:
%%  -- univie-ling-handout.cls: Class for Handouts
%%  -- univie-ling-expose.cls: Class for PhD Research Proposals
%%  -- univie-ling-paper.cls: Class for student papers
%%  -- univie-ling-poster.cls: Class for posters
%%  -- univie-ling-slides.cls: Class for presentation slides (this file)
%%  -- univie-ling-thesis.cls: Class for BA, MA or PhD theses
%%  -- univie-ling-wlg.cls: Class for the journal Wiener Linguistische Gazette
%%  -- univielogo.pdf: University of Vienna logo (colored)
%%  -- univielogo-sw.pdf: University of Vienna logo (black/white)
%%  -- univie-ling-wlg-logo.pdf: Logo of the journal Wiener Linguistische Gazette
%%  -- univie-ling.bbx: Biblatex bibliography style
%%  -- univie-ling.cbx: Biblatex citation style
%%
%% Author: Juergen Spitzmueller
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3
%% of this license or (at your option) any later version.
%% The latest version of this license is in
%%   http://latex-project.org
%% and version 1.3 or later is part of all distributions of LaTeX
%% version 2003/12/01 or later.
%%
%% This work has the LPPL maintenance status "maintained".
%%
%% The Current Maintainer of this work is Juergen Spitzmueller.
%% Please report issues to https://codeberg.org
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}[2022/06/01]
\ProvidesClass{univie-ling-slides}[2026/12/22 v.2.13 Univie Ling slides class (JSp)]

%% ============================================================
%% CLASS OPTIONS
%% ============================================================

\newif\if@uvsl@apa\@uvsl@apafalse
\newif\if@uvsl@biblatex\@uvsl@biblatextrue
\newif\if@uvsl@captionp\@uvsl@captionptrue
\newif\if@uvsl@covington\@uvsl@covingtontrue
\newif\if@uvsl@draftmark\@uvsl@draftmarkfalse
\newif\if@uvsl@microtype\@uvsl@microtypetrue
\newif\if@uvsl@otffonts\@uvsl@otffontsfalse
\newif\if@uvsl@pstootf\@uvsl@pstootffalse
\newif\if@uvsl@polyglossia\@uvsl@polyglossiafalse
\newif\if@uvsl@psfonts\@uvsl@psfontstrue
\newif\if@uvsl@refsp\@uvsl@refsptrue
\newif\if@uvsl@sectionheader\@uvsl@sectionheaderfalse
\newif\if@uvsl@tocatsection\@uvsl@tocatsectionfalse
\newif\if@uvsl@usefontenc\@uvsl@usefontenctrue
\newif\if@uvsl@totalslides\@uvsl@totalslidesfalse
\def\uvsl@fontenc{T1}
\def\uvsl@aspectratio{16:9}
\def\uvsl@titlebg{0}
\def\uvsl@department@de{Institut f\"ur Sprachwissenschaft}
\def\uvsl@department@en{Department of Linguistics}
\def\uvsl@shortdepartment@de{Inst. f. Sprachwissenschaft}
\def\uvsl@shortdepartment@en{Dept.\ of Linguistics}

\def\uvsl@cd@german{%
  \def\uvsl@university{Universit\"at Wien}%
  \def\uvsl@department{\uvsl@department@de}%
  \def\uvsl@shortdepartment{\uvsl@shortdepartment@de}%
  \def\uvsl@secname{Kapitel}%
  \def\uvsl@slidename{Folie}%
  \def\uvsl@outlinename{\"Ubersicht}%
}
\def\uvsl@cd@english{%
  \def\uvsl@university{University of Vienna}%
  \def\uvsl@department{\uvsl@department@en}%
  \def\uvsl@shortdepartment{\uvsl@shortdepartment@en}%
  \def\uvsl@secname{Section}%
  \def\uvsl@slidename{Slide}%
  \def\uvsl@outlinename{Outline}%
}
\uvsl@cd@german

\DeclareKeys[uvsl]
{
  all.code:n =
    { \str_if_eq:NNTF { #1 } { true }
       {
         \@uvsl@biblatextrue
         \@uvsl@captionptrue
         \@uvsl@refsptrue
         \@uvsl@covingtontrue
         \@uvsl@microtypetrue
       }{
         \@uvsl@biblatexfalse
         \@uvsl@captionpfalse
         \@uvsl@refspfalse
         \@uvsl@covingtonfalse
         \@uvsl@microtypefalse
       }
    },
  all.default:n = { true },
  all.usage:n = preamble,
  apa.legacy_if_set:n = @uvsl@apa,
  apa.usage:n = preamble,
  aspectratio.code:n = { \def\uvsl@aspectratio{#1} },
  aspectratio.usage:n = preamble,
  biblatex.legacy_if_set:n = @uvsl@biblatex,
  biblatex.usage:n = preamble,
  caption.legacy_if_set:n = @uvsl@captionp,
  caption.usage:n = preamble,
  cd .choice:,
  cd / german .code:n = { \uvsl@cd@german },
  cd / english .code:n = { \uvsl@cd@english },
  covington.legacy_if_set:n = @uvsl@covington,
  covington.usage:n = preamble,
  draftmark.legacy_if_set:n = @uvsl@draftmark,
  draftmark.usage:n = preamble,
  fontenc.code:n =
    { \str_if_eq:NNTF { #1 } { none }
       { \@uvsl@usefontencfalse }
       { \def\uvsl@fontenc{#1} }
    },
  fontenc.usage:n = preamble,
  fonts .choice:,
  fonts / ps .code:n =
    { \@uvsl@psfontstrue
      \@uvsl@otffontsfalse
    },
  fonts / otf .code:n =
    { \@uvsl@psfontsfalse
      \@uvsl@otffontstrue
    },
  fonts / none .code:n =
    { \@uvsl@psfontsfalse
      \@uvsl@otffontsfalse
    },
  microtype.legacy_if_set:n = @uvsl@microtype,
  microtype.usage:n = preamble,
  polyglossia.code:n =
    { \str_if_eq:NNTF { #1 } { true }
      { \@uvsl@psfontsfalse
        \@uvsl@otffontstrue
        \@uvsl@polyglossiatrue
      }{
        \@uvsl@polyglossiafalse
      }
    },
  polyglossia.default:n = { true },
  polyglossia.usage:n = preamble,
  ref.legacy_if_set:n = @uvsl@refsp,
  ref.usage:n = preamble,
  sectionheader.legacy_if_set:n = @uvsl@sectionheader,
  sectionheader.usage:n = preamble,
  titlebackground .choice:,
  titlebackground / plain .code:n = { \def\uvsl@titlebg{0} },
  titlebackground / blue .code:n = { \def\uvsl@titlebg{1} },
  titlebackground / largeblue .code:n = { \def\uvsl@titlebg{2} },
  titlebackground / 0 .code:n = { \def\uvsl@titlebg{0} },
  titlebackground / 1 .code:n = { \def\uvsl@titlebg{1} },
  titlebackground / 2 .code:n = { \def\uvsl@titlebg{2} },
  titlebackground.usage:n = preamble,
  totalslides.legacy_if_set:n = @uvsl@totalslides,
  totalslides.usage:n = preamble,
  tocatsection.legacy_if_set:n = @uvsl@tocatsection,
  tocatsection.usage:n = preamble,
}

\ProcessKeyOptions[uvsl]

\newif\if@uvsl@unicodeengine\@uvsl@unicodeenginefalse
\ifdefined\directlua\@uvsl@unicodeenginetrue\fi
\ifdefined\XeTeXversion\@uvsl@unicodeenginetrue\fi
\if@uvsl@psfonts
  \if@uvsl@unicodeengine
    \@uvsl@psfontsfalse
    \@uvsl@otffontstrue
    \@uvsl@pstootftrue
  \fi
\fi
\if@uvsl@otffonts
  \if@uvsl@unicodeengine\else
    \ClassError{univie-ling-slides}{fonts=otf requires LuaTeX or XeTeX!}{%
      Please compile with LuaLaTeX or XeLaTeX, or use fonts=ps.}
  \fi
\fi


%% ============================================================
%% BASE CLASS (ltx-talk) & TAGGING SOCKETS
%% ============================================================

\IfDocumentMetadataTF
  {\PassOptionsToPackage{pdfusetitle}{hyperref}}
  {\ClassError{univie-ling-slides}{\string\DocumentMetadata\space is required!}{%
    univie-ling-slides is based on ltx-talk and requires \string\DocumentMetadata{...}\MessageBreak
    before \string\documentclass{univie-ling-slides}.}}%
\expanded{\noexpand\PassOptionsToClass{aspect-ratio=\uvsl@aspectratio, frame-title-arg}{ltx-talk}}
\LoadClass{ltx-talk}

\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{ifthen}

% Available sockets:
%   - uvsl/artifact/begin, uvsl/artifact/end
%   - uvsl/semtag {2 args: role, content}

\providecommand*\NewTaggingSocket[2]{}
\providecommand*\NewTaggingSocketPlug[3]{}
\providecommand*\AssignTaggingSocketPlug[2]{}
\providecommand*\UseTaggingSocket[1]{}

\NewTaggingSocket{uvsl/artifact/begin}{0}
\NewTaggingSocket{uvsl/artifact/end}{0}
\NewTaggingSocket{uvsl/semtag}{2}

\NewTaggingSocketPlug{uvsl/semtag}{uvslnoop}{#2}
\AssignTaggingSocketPlug{uvsl/semtag}{uvslnoop}

\NewDocumentCommand\uvsl@semtag@tagged{ m m }
{%
  \ifmmode #2\else
    \leavevmode%
    \UseName{tag_mc_end_push:}%
    \tagstructbegin{tag=#1}%
    \tagmcbegin{}%
    #2%
    \tagmcend%
    \tagstructend%
    \UseName{tag_mc_begin_pop:n}{}%
  \fi
}

\NewDocumentCommand\uvsl@setup@tagpdf{}
{%
  \tagpdfsetup
    {
      page/exclude-header-footer=pagination,
      role/user-NS=univie-ling-slides,
      role/new-tag=expression/Span,
      role/new-tag=concept/Span,
      role/new-tag=meaning/Span,
    }%
  \NewTaggingSocketPlug{uvsl/artifact/begin}{tagpdf}{\tagmcbegin{artifact}}%
  \NewTaggingSocketPlug{uvsl/artifact/end}{tagpdf}{\tagmcend}%
  \NewTaggingSocketPlug{uvsl/semtag}{tagpdf}{\uvsl@semtag@tagged{##1}{##2}}%
  \AssignTaggingSocketPlug{uvsl/artifact/begin}{tagpdf}%
  \AssignTaggingSocketPlug{uvsl/artifact/end}{tagpdf}%
  \AssignTaggingSocketPlug{uvsl/semtag}{tagpdf}%
}

\uvsl@setup@tagpdf


%% ============================================================
%% FONTS
%% ============================================================

\if@uvsl@psfonts
  \if@uvsl@usefontenc
    \RequirePackage[\uvsl@fontenc]{fontenc}
  \fi
  \RequirePackage[default,osf,semibold]{sourcesans}
  \RequirePackage[osf]{sourceserif}
  \RequirePackage{sourcecodepro}
  \renewcommand*\familydefault{\sfdefault}
\fi

\if@uvsl@otffonts
  \RequirePackage[default,osf,semibold]{sourcesans}
  \RequirePackage[osf]{sourceserif}
  \RequirePackage{sourcecodepro}
  \renewcommand*\familydefault{\sfdefault}
\fi

\RequirePackage{url}
\def\UrlFont{\sffamily\itshape\color{structure}}


%% ============================================================
%% COLORS (uniwien2017 Corporate Design)
%% ============================================================

\DeclareColor{uniwienblack}[RGB]{0,0,0}
\DeclareColor{uniwienwhite}[RGB]{255,255,255}
\DeclareColor{uniwienblue}[RGB]{0,99,166}
\DeclareColor{uniwienred}[RGB]{167,28,73}
\DeclareColor{uniwienorange}[RGB]{221,72,20}
\DeclareColor{uniwienyellow}[RGB]{246,168,0}
\DeclareColor{uniwiengreen}[RGB]{148,193,84}
\DeclareColor{uniwiencyan}[RGB]{17,137,122}

\DeclareColor{univie@blue}{uniwienblue}
\DeclareColor{univie@red}{uniwienred}
\DeclareColor{univie@green}{uniwiengreen}
\DeclareColor{univie@cyan}{uniwiencyan}

\DeclareColor{structure}{uniwienblue}
\DeclareColor{alert}{uniwienred}
\DeclareColor{example}{uniwiengreen}


%% ============================================================
%% GEOMETRY & FONT SIZES (uniwien2017 Proportions)
%% ============================================================

\geometry{
  lmargin    = 5mm,
  rmargin    = 5mm,
  tmargin    = 23.5mm,
  bmargin    = 6.5mm,
  headheight = 20.5mm,
  headsep    = 2mm,
  footskip   = 4mm
}
\def\uvsl@font@title{\bfseries\fontsize{15.5}{17}\selectfont}
\def\uvsl@font@subtitle{\fontsize{8.5}{11}\selectfont}
\def\uvsl@font@author{\bfseries\fontsize{8.5}{11}\selectfont}
\def\uvsl@font@normal{\fontsize{10}{12}\selectfont}
\def\uvsl@font@blocktitle{\bfseries\fontsize{9.5}{12}\selectfont}
\def\uvsl@font@blockbody{\fontsize{9.5}{12}\selectfont}
\def\uvsl@font@headline{\upshape\fontsize{6.5}{8}\selectfont}
\def\uvsl@font@footline{\fontsize{4.2}{5}\selectfont}
\def\uvsl@font@frametitle{\sffamily\fontseries{sb}\selectfont\fontsize{13}{13}\selectfont}
\def\uvsl@font@caption{\fontsize{6.5}{6.5}\selectfont}
\def\uvsl@font@tocsec{\bfseries\fontsize{13}{15}\selectfont}
\def\uvsl@font@tocsubsec{\fontsize{8}{11}\selectfont}
\AddToHook{begindocument}{\uvsl@font@normal}


%% ============================================================
%% METADATA & THEME COMPATIBILITY COMMANDS
%% ============================================================

% Backwards-compatible uniwien2017 beamer theme variables & commands
\def\gPath{}
\NewDocumentCommand\SetGraphicsPath{ m }
   {\def\gPath{#1}}
   
\def\titleBackground{}
\AddToHook{begindocument}{%
   \ifx\titleBackground\empty\else\def\uvsl@titlebg{\titleBackground}\fi
}
\NewDocumentCommand\SetTitleBackground{ m }
   {\SetKeys[uvsl]{titlebackground=#1}}
   
\def\uvsl@titlebg@graphic{}
\NewDocumentCommand\titlegraphic{ m }
   {\def\uvsl@titlebg@graphic{#1}}
\NewDocumentCommand\SetTitleGraphic{ m }
   {\def\uvsl@titlebg@graphic{#1}}
   
\def\uvsl@logo@header@r{}
\NewDocumentCommand\eventlogo{ m }
   {\def\uvsl@logo@header@r{#1}}
   
\let\logo\eventlogo
\NewDocumentCommand\SetHeaderLogo{ m }
   {\def\uvsl@logo@header@r{#1}}
   
\def\uvsl@logo@footer@l{}
\def\uvsl@logo@footer@m{}
\def\uvsl@logo@footer@r{}
\NewDocumentCommand\SetFooterLogos{ m m m }
{%
  \def\uvsl@logo@footer@l{#1}%
  \def\uvsl@logo@footer@m{#2}%
  \def\uvsl@logo@footer@r{#3}%
}

\def\uvsl@text@footer{}
\NewDocumentCommand\footertext{ m }
   {\def\uvsl@text@footer{#1}}

\def\uvsl@section@header{\uvsl@secname}
\NewDocumentCommand\SetSectionHeaderLabel{ m }
   {\def\uvsl@section@header{#1}}
   
\def\uvsl@slide@number@label{\uvsl@slidename}
\NewDocumentCommand\SetSlideNumberLabel{ m }
    {\def\uvsl@slide@number@label{#1}}
    
\NewDocumentCommand\department{ o m }
{%
  \def\uvsl@department{#2}%
  \IfNoValueTF{#1}{\def\uvsl@shortdepartment{#2}}{\def\uvsl@shortdepartment{#1}}%
}
\RenewDocumentCommand\institute{ o m }
{%
  \IfNoValueTF{#1}{\department{#2}}{\department[#1]{#2}}%
}

% Bridge legacy uniwien2017 macro names if set by user
\AddToHook{begindocument}
{%
  \ifdefined\graphicsTitleBackground\def\uvsl@titlebg@graphic{\graphicsTitleBackground}\fi
  \ifdefined\logoTitleHeaderR\def\uvsl@logo@header@r{\logoTitleHeaderR}\fi
  \ifdefined\logoTitleFooterL\def\uvsl@logo@footer@l{\logoTitleFooterL}\fi
  \ifdefined\logoTitleFooterM\def\uvsl@logo@footer@m{\logoTitleFooterM}\fi
  \ifdefined\logoTitleFooterR\def\uvsl@logo@footer@r{\logoTitleFooterR}\fi
  \ifdefined\textFooter\def\uvsl@text@footer{\textFooter}\fi
  \ifdefined\sectionHeader\@uvsl@sectionheadertrue\def\uvsl@section@header{\sectionHeader}\fi
  \ifdefined\slideNumberLabelFooter\def\uvsl@slide@number@label{\slideNumberLabelFooter}\fi
  \ifdefined\includeTocAtBeginSection\@uvsl@tocatsectiontrue\fi
  \ifx\uvsl@text@footer\@empty
    \ifx\@shortauthor\@empty\else
      \ifx\uvsl@shortdepartment\@empty
        \def\uvsl@text@footer{\@shortauthor}%
      \else
        \def\uvsl@text@footer{\@shortauthor\ \textperiodcentered\ \uvsl@shortdepartment}%
      \fi
    \fi
  \fi
}

\NewDocumentCommand\uvsl@univielogo{ O{2.2cm} }
{%
  \includegraphics[artifact,width=#1]{univielogo}%
}


%% ============================================================
%% TITLE PAGE (uniwien2017 Layout)
%% ============================================================

\newif\if@uvsl@istitlepage\@uvsl@istitlepagefalse
\newif\if@uvsl@hidefootline\@uvsl@hidefootlinefalse
\newif\if@uvsl@hasfooterbar\@uvsl@hasfooterbarfalse
\AddToHook{shipout/background}{%
  \if@uvsl@istitlepage
    \SuspendTagging{uvsl-bg}%
    \begin{tikzpicture}[remember picture,overlay]
    \useasboundingbox (current page.south west) rectangle (current page.north east);
    % Top-left University of Vienna logo
    \node[anchor=west,inner sep=0pt] at ([xshift=5mm,yshift=-.10\paperheight]current page.north west)
      {\uvsl@univielogo[3cm]};
    % Optional top-right header logo
    \ifx\uvsl@logo@header@r\@empty\else
    \node[anchor=west,inner sep=0pt] at ([xshift=.70\paperwidth,yshift=-.10\paperheight]current page.north west)
      {\includegraphics[artifact,width=3cm]{\gPath\uvsl@logo@header@r}};
  \fi
  \ifnum\uvsl@titlebg=0\relax
  \else
    \ifnum\uvsl@titlebg=1\relax
       \fill[uniwienblue] (current page.south west) rectangle ([yshift=.80\paperheight]current page.south east);
       \ifx\uvsl@titlebg@graphic\@empty\else
         \node[anchor=north,inner sep=0pt] at ([yshift=-.425\paperheight]current page.north)
            {\includegraphics[artifact,width=\paperwidth]{\gPath\uvsl@titlebg@graphic}};
       \fi
   \else
     \fill[uniwienblue] (current page.south west) rectangle ([yshift=.825\paperheight]current page.south east);
     \ifx\uvsl@titlebg@graphic\@empty\else
       \node[anchor=north,inner sep=0pt] at ([yshift=-.41\paperheight]current page.north)
          {\includegraphics[artifact,width=\paperwidth]{\gPath\uvsl@titlebg@graphic}};
     \fi
   \fi
  % Bottom white bar if author or footer logos are defined
  \@uvsl@hasfooterbarfalse
  \ifx\@author\@empty\else\@uvsl@hasfooterbartrue\fi
  \ifx\uvsl@logo@footer@r\@empty\else\@uvsl@hasfooterbartrue\fi
  \ifx\uvsl@logo@footer@m\@empty\else\@uvsl@hasfooterbartrue\fi
  \ifx\uvsl@logo@footer@l\@empty\else\@uvsl@hasfooterbartrue\fi
  \if@uvsl@hasfooterbar
    \fill[uniwienwhite] (current page.south west) rectangle ([yshift=0.95cm]current page.south east);
  \fi
  \fi
  % Optional title footer logos
  \ifx\uvsl@logo@footer@r\@empty\else
    \node[anchor=east,inner sep=0pt] at ([xshift=-.03\paperwidth,yshift=.0525\paperheight]current page.south east)
       {\includegraphics[artifact,height=0.6cm]{\gPath\uvsl@logo@footer@r}};
  \fi
  \ifx\uvsl@logo@footer@m\@empty\else
    \node[anchor=east,inner sep=0pt] at ([xshift=-.20\paperwidth,yshift=.0525\paperheight]current page.south east)
      {\includegraphics[artifact,height=0.6cm]{\gPath\uvsl@logo@footer@m}};
  \fi
  \ifx\uvsl@logo@footer@l\@empty\else
    \node[anchor=east,inner sep=0pt] at ([xshift=-.37\paperwidth,yshift=.0525\paperheight]current page.south east)
      {\includegraphics[artifact,height=0.6cm]{\gPath\uvsl@logo@footer@l}};
  \fi
  \end{tikzpicture}%
  \ResumeTagging{uvsl-bg}%
  \fi
}

\AddToHook{shipout/after}{\global\@uvsl@istitlepagefalse}

\DeclareInstance{titlepage}{uniwien2017}{talk}
{
  frame-style = wallpaper,
  horizontal-alignment = left,
  vertical-alignment = top
}

\RenewDocumentCommand\maketitle{ O{} }
{%
  \global\@uvsl@istitlepagetrue
  \begin{frame}[vertical-alignment=top]{}
  \thispagestyle{wallpaper}%
  \raggedright
    \def\and{\quad}%
    \ifnum\uvsl@titlebg=0\relax
      \null\vspace{0.41\paperheight}%
      {\uvsl@font@title\textcolor{uniwienblue}{\@title}\par}%
      \ifx\@subtitle\@empty
        \vspace{0.065\paperheight}%
      \else
        \vspace{0.025\paperheight}%
        {\uvsl@font@subtitle\textcolor{uniwienblack}{\@subtitle}\par}%
      \fi
      \vspace{0.065\paperheight}%
      \UseTaggingSocket{uvsl/artifact/begin}%
      \noindent\hbox{\color{uniwienblack}\rule{\textwidth}{0.4pt}}\par%
      \UseTaggingSocket{uvsl/artifact/end}%
      \ifx\@author\@empty\else
        \vspace{0.03\paperheight}%
        {\uvsl@font@author\textcolor{uniwienblack}{\@author\ifx\uvsl@department\@empty\else\ \textperiodcentered\ \uvsl@department\fi}\par}%
      \fi
    \else
      \ifnum\uvsl@titlebg=1\relax
        \null\vspace{0.015\paperheight}%
      \else
        \null%
      \fi
      {\uvsl@font@title\textcolor{uniwienwhite}{\@title}\par}%
      \ifx\@subtitle\@empty
        \vspace{0.065\paperheight}%
      \else
        \vspace{0.016\paperheight}%
        {\uvsl@font@subtitle\textcolor{uniwienwhite}{\@subtitle}\par}%
      \fi
      \vspace{0.02\paperheight}%
      \UseTaggingSocket{uvsl/artifact/begin}%
      \noindent\makebox[\textwidth][l]{\hspace*{-5mm}\color{uniwienblack}\rule{\paperwidth}{0.4pt}}\par%
      \UseTaggingSocket{uvsl/artifact/end}%
      \ifx\@author\@empty\else
        \ifnum\uvsl@titlebg=2\relax
          \vspace{0.515\paperheight}%
        \else
          \vspace{0.495\paperheight}%
        \fi
        {\uvsl@font@author\textcolor{uniwienblack}{\@author\ifx\uvsl@department\@empty\else\ \textperiodcentered\ \uvsl@department\fi}\par}%
      \fi
    \fi
  \end{frame}%
}


%% ============================================================
%% RUNNING HEADER, FRAMETITLE & FOOTER (uniwien2017)
%% ============================================================


% Running slide header: top-left Uni Wien logo (Artifact) + optional section header
\ExplSyntaxOn
\DeclareTemplateCode{header}{talk}{0}
{
  background-color  = \l__talk_header_bg_tl ,
  color             = \l__talk_header_fg_tl ,
  font              = \l__talk_header_font_tl ,
  height            = \l__talk_header_ht_dim ,
  left-hspace       = \l__talk_header_left_skip ,
  print-frame-title = \l__talk_header_frametitle_bool ,
  right-hspace      = \l__talk_header_right_skip
}
{
  \if@uvsl@istitlepage\else
  \begin{minipage}[b][.9\headheight][t]{\textwidth}
    \UseTaggingSocket{uvsl/artifact/begin}%
    \includegraphics[artifact,width=2.2cm]{univielogo}%
    \UseTaggingSocket{uvsl/artifact/end}%
    \ifx\uvsl@logo@header@r\@empty\else
      \hspace*{.04\paperwidth}%
      \UseTaggingSocket{uvsl/artifact/begin}%
      \includegraphics[artifact,width=2.2cm]{\gPath\uvsl@logo@header@r}%
      \UseTaggingSocket{uvsl/artifact/end}%
    \fi
    \hfill
    \if@uvsl@sectionheader
      \ifnum\value{section}>0\relax
        {\uvsl@font@headline\color{uniwienblue}\uvsl@section@header\ \thesection.\ \insertsection}%
      \fi
    \fi
    \bool_if:NT \l__talk_header_frametitle_bool
      {
        \par\vspace*{5.5mm}%
        \exp_args:Ne \__talk_frame_title:n
          { \exp_not:N \leavevmode \exp_not:N \uvsl@font@frametitle \exp_not:N \color{uniwienblue} \exp_not:V \g__talk_frame_title_tl }\par%
        \tl_if_empty:NF \g__talk_frame_subtitle_tl
          {
            \vspace*{1mm}%
            \bool_if:NTF \g__talk_frame_tag_bool
              {
                \hbox:n
                  {
                    \__talk_header_tag_begin:e
                      {
                        parent = \int_use:N \g__talk_frame_struct_int ,
                        tag    = P ,
                      }
                    \vbox_top_to_wd:nn { \textwidth }
                      {
                        \tagpdfparaOff
                        \leavevmode\uvsl@font@subtitle\color{uniwienblue}\g__talk_frame_subtitle_tl
                      }
                    \__talk_header_tag_end:
                  }
              }
              {
                {\uvsl@font@subtitle\color{uniwienblue}\g__talk_frame_subtitle_tl\par}%
              }
          }
      }
  \end{minipage}%
  \fi
}


% Running slide footer: thin horizontal rule + date | footer text | Slide N
\DeclareTemplateCode{footer}{talk}{0}
{
  background-color = \l__talk_footer_bg_tl ,
  color            = \l__talk_footer_fg_tl ,
  element-order    = \l__talk_footer_order_clist ,
  font             = \l__talk_footer_font_tl ,
  left-hspace      = \l__talk_footer_left_skip ,
  right-hspace     = \l__talk_footer_right_skip ,
  separator        = \l__talk_footer_sep_tl
}
{
  \bool_lazy_and:nnT
    { ! \legacy_if_p:n { @uvsl@istitlepage } }
    { ! \legacy_if_p:n { @uvsl@hidefootline } }
  {
  \noindent
  \begin{minipage}[b]{\textwidth}
    \lineskip=0pt\baselineskip=0pt%
    \UseTaggingSocket{uvsl/artifact/begin}%
     {\color{uniwienblack}\rule{\textwidth}{0.4pt}}%
    \UseTaggingSocket{uvsl/artifact/end}\par
    \vspace*{3pt}%
    {\uvsl@font@footline\color{uniwienblack}\@shortdate}%
    \hfill
    {\uvsl@font@footline\color{uniwienblack}\uvsl@text@footer}%
    \hfill
    {\uvsl@font@footline\color{uniwienblack}%
     \ifx\uvsl@slide@number@label\@empty\else\uvsl@slide@number@label\ \fi
     \thepage%
     \if@uvsl@totalslides
       /\RefProperty{lastpage}{frames}%
     \fi
    }%
  \end{minipage}%
  }
}
\EditInstance{footer}{std}{element-order = { date , author , framenumber }}
\ExplSyntaxOff


%% ============================================================
%% BLOCKS & LISTS (uniwien2017 Style)
%% ============================================================

\RequirePackage[many]{tcolorbox}

\tcbset{
  uvslblock/.style={
    enhanced,
    sharp corners,
    boxrule=0pt,
    boxsep=1.2mm,
    left=2mm,
    right=2mm,
    top=1.2mm,
    bottom=1.2mm,
    toptitle=1mm,
    bottomtitle=1mm,
    lefttitle=2mm,
    fonttitle=\uvsl@font@blocktitle,
    fontupper=\uvsl@font@blockbody,
    before skip=2mm,
    after skip=2mm,
    width=\linewidth,
  }
}

\RenewDocumentEnvironment{block}{ d<> m }
{%
  \begin{tcolorbox}[uvslblock,colback=uniwienblue!10!white,coltext=uniwienblack,coltitle=uniwienwhite,colbacktitle=uniwienblue,title={#2}]%
}{\end{tcolorbox}}

\NewDocumentEnvironment{exampleblock}{ d<> m }
{%
  \begin{tcolorbox}[uvslblock,colback=uniwiengreen!15!white,coltext=uniwienblack,coltitle=uniwienwhite,colbacktitle=uniwiengreen!85!black,title={#2}]%
}{\end{tcolorbox}}

\NewDocumentEnvironment{alertblock}{ d<> m }
{%
  \begin{tcolorbox}[uvslblock,colback=uniwienred!10!white,coltext=uniwienblack,coltitle=uniwienwhite,colbacktitle=uniwienred,title={#2}]%
}{\end{tcolorbox}}

% Bullet & enumerate styling matching beamerinnerthemeuniwien2017
\newcommand*\uvsl@subbullet{%
  \tikz[baseline=-0.5ex]\draw[uniwienblack,fill=uniwienwhite] (0,0) circle (0.4mm);%
}
\renewcommand*\labelitemi{\scriptsize\raisebox{0.5pt}{\color{uniwienblue}\textbullet}}
\renewcommand*\labelitemii{\uvsl@subbullet}
\renewcommand*\labelitemiii{\scriptsize\color{uniwienblack}--}
\renewcommand*\labelenumi{\color{uniwienblue}\arabic{enumi}.}
\renewcommand*\labelenumii{\color{uniwienblue}\arabic{enumi}.\arabic{enumii}.}
\setlength{\leftmargini}{3.3mm}
\setlength{\leftmarginii}{3.0mm}
\setlength{\leftmarginiii}{4.2mm}


%% ============================================================
%% SPECIAL SLIDE ENVIRONMENTS (uniwien2017 Outer Theme)
%% ============================================================

\SetKeys[talk/column]{vertical-alignment=top}

\newlength{\uvsl@myskip}
\newlength{\uvsl@myskipp}
% 1. Classical text frame with width selection and bottom reference line
\NewDocumentEnvironment{textFrame}{ m m m +b }
{%
  \begin{frame}[vertical-alignment=top]{#1}
    \if\relax\detokenize{#1}\relax
      \vspace*{0.15\textheight}%
      \setlength{\uvsl@myskip}{0.12\textheight}%
    \else
      \setlength{\uvsl@myskip}{0pt}%
    \fi
    \begin{columns}[vertical-alignment=top]
      \begin{column}{#2\textwidth}
        \begin{minipage}[t][\dimexpr(0.575\textheight+\uvsl@myskip)\relax]{\linewidth}
           #4
        \end{minipage}\par
        \vspace*{1mm}%
           {\uvsl@font@caption #3\par}%
      \end{column}
      \begin{column}{\dimexpr(\textwidth-#2\textwidth)\relax}
      \end{column}
   \end{columns}
  \end{frame}
}{}

% 2. Two-column text frame with either column headlines or bottom reference lines
\NewDocumentEnvironment{textFrame2}{ m m +m m m +m m }
{%
  \begin{frame}[vertical-alignment=top]{#1}
    \if\relax\detokenize{#1}\relax
      \vspace*{0.15\textheight}%
    \fi
    \if\relax\detokenize{#2}\relax
      \begin{columns}[vertical-alignment=top]
        \begin{column}{0.485\textwidth}
          \begin{minipage}[t][0.575\textheight]{\linewidth}#3\end{minipage}\par
          \vspace*{1mm}%
              {\uvsl@font@caption #4\par}%
        \end{column}
        \begin{column}{0.485\textwidth}
          \begin{minipage}[t][0.575\textheight]{\linewidth}#6\end{minipage}\par
          \vspace*{1mm}%
            {\uvsl@font@caption #7\par}%
        \end{column}
     \end{columns}
    \else
      \begin{columns}[vertical-alignment=top]
        \begin{column}{0.485\textwidth}
           {\uvsl@font@blocktitle\color{uniwienblue}#2\par}%
           \vspace*{2mm}%
           \begin{minipage}[t][0.48\textheight]{\linewidth}#3\end{minipage}
         \end{column}
         \begin{column}{0.485\textwidth}
             {\uvsl@font@blocktitle\color{uniwienblue}#5\par}%
           \vspace*{2mm}%
           \begin{minipage}[t][0.48\textheight]{\linewidth}#6\end{minipage}
         \end{column}
      \end{columns}
    \fi
  \end{frame}
}{}

% 3. Frame with one graphic, caption/reference line, and optional side text
\NewDocumentEnvironment{graphicsFrame}{ m m m m m m +b }
{%
  \ifdim \dimexpr(#3\textwidth)\relax < 0pt
    \global\@uvsl@hidefootlinetrue
    \begin{frame}[vertical-alignment=top]{#1}
      {\uvsl@font@caption #6\par}%
      \vspace*{1mm}%
      \noindent\makebox[\textwidth][l]{\hspace*{-5mm}\includegraphics[alt={#6},width=\paperwidth]{\gPath #5}}%
    \end{frame}
    \global\@uvsl@hidefootlinefalse
  \else
    \ifdim \dimexpr(#3\textwidth)\relax < 0.15\textwidth
      \begin{frame}[vertical-alignment=top]{#1}
        \if\relax\detokenize{#1}\relax
           \vspace*{0.15\textheight}%
           \setlength{\uvsl@myskip}{0.12\textheight}%
        \else
           \setlength{\uvsl@myskip}{0pt}%
        \fi
         \begin{minipage}[c][\dimexpr(0.56\textheight+\uvsl@myskip)\relax][b]{\textwidth}
           \includegraphics[alt={#6},width=\textwidth]{\gPath #5}
        \end{minipage}\par
        \vspace*{1.5mm}%
           {\uvsl@font@caption #6\par}%
      \end{frame}
    \else
      \begin{frame}[vertical-alignment=top]{#1}
        \if\relax\detokenize{#1}\relax
          \vspace*{0.15\textheight}%
          \setlength{\uvsl@myskip}{0.12\textheight}%
        \else
          \setlength{\uvsl@myskip}{0pt}%
        \fi
        \ifthenelse{\equal{#4}{right}}{%
           \begin{columns}[vertical-alignment=top]
              \begin{column}{\dimexpr(\textwidth-#3\textwidth)\relax}
                 \begin{minipage}[c][\dimexpr(0.535\textheight+\uvsl@myskip)\relax][b]{\linewidth}
                    \includegraphics[alt={#6},width=\linewidth]{\gPath #5}
                 \end{minipage}\par
                 \vspace*{1.5mm}%
                    {\uvsl@font@caption #6\par}%
              \end{column}
              \begin{column}{\dimexpr(#3\textwidth)\relax}
                 \ifdim \dimexpr(#3\textwidth)\relax < 0.26\textwidth
                     {\fontsize{8}{11}\selectfont #7\par}%
                 \else
                     #7
                 \fi
              \end{column}
           \end{columns}
        }{%
          \begin{columns}[vertical-alignment=top]
             \begin{column}{\dimexpr(#3\textwidth)\relax}
                \ifdim \dimexpr(#3\textwidth)\relax < 0.26\textwidth
                   {\fontsize{8}{11}\selectfont #7\par}%
                \else
                   #7
                \fi
             \end{column}
             \begin{column}{\dimexpr(\textwidth-#3\textwidth)\relax}
                \begin{minipage}[c][\dimexpr(0.535\textheight+\uvsl@myskip)\relax][b]{\linewidth}
                    \includegraphics[alt={#6},width=\linewidth]{\gPath #5}
                \end{minipage}\par
                \vspace*{1.5mm}%
                    {\uvsl@font@caption #6\par}%
             \end{column}
          \end{columns}
       }%
     \end{frame}
    \fi
  \fi
}{}

% 4. Frame with two graphics and optional side text
\NewDocumentEnvironment{graphicsFrame2}{ m m m m m m +b }
{%
  \ifdim \dimexpr(#2\textwidth)\relax < 0.10\textwidth
    \begin{frame}[vertical-alignment=top]{#1}
       \if\relax\detokenize{#1}\relax
          \vspace*{0.15\textheight}%
          \setlength{\uvsl@myskip}{0.12\textheight}%
       \else
          \setlength{\uvsl@myskip}{0pt}%
       \fi
       \begin{columns}[vertical-alignment=top]
         \begin{column}{0.485\textwidth}
            \begin{minipage}[c][\dimexpr(0.535\textheight+\uvsl@myskip)\relax][b]{\linewidth}
               \includegraphics[alt={#4},width=\linewidth]{\gPath #3}
            \end{minipage}\par
            \vspace*{1.5mm}%
            {\uvsl@font@caption #4\par}%
         \end{column}
         \begin{column}{0.485\textwidth}
            \begin{minipage}[c][\dimexpr(0.535\textheight+\uvsl@myskip)\relax][b]{\linewidth}
               \includegraphics[alt={#6},width=\linewidth]{\gPath #5}
            \end{minipage}\par
            \vspace*{1.5mm}%
            {\uvsl@font@caption #6\par}%
         \end{column}
       \end{columns}
    \end{frame}
  \else
     \begin{frame}[vertical-alignment=top]{#1}
        \if\relax\detokenize{#1}\relax
           \vspace*{0.15\textheight}%
           \setlength{\uvsl@myskip}{0.12\textheight}%
        \else
           \setlength{\uvsl@myskip}{0pt}%
        \fi
        \setlength{\uvsl@myskipp}{0.01\textwidth}%
        \begin{columns}[vertical-alignment=top]
           \begin{column}{\dimexpr(0.485\textwidth - #2\textwidth/2)\relax}
              \begin{minipage}[c][\dimexpr(0.535\textheight+\uvsl@myskip)\relax][b]{\linewidth}
                 \includegraphics[alt={#4},width=\linewidth]{\gPath #3}
              \end{minipage}\par
              \vspace*{1.5mm}%
              {\uvsl@font@caption #4\par}%
           \end{column}
           \begin{column}{\dimexpr(0.485\textwidth - #2\textwidth/2)\relax}
               \begin{minipage}[c][\dimexpr(0.535\textheight+\uvsl@myskip)\relax][b]{\linewidth}
                  \includegraphics[alt={#6},width=\linewidth]{\gPath #5}
               \end{minipage}\par
               \vspace*{1.5mm}%
               {\uvsl@font@caption #6\par}%
           \end{column}
           \begin{column}{\dimexpr(#2\textwidth - \uvsl@myskipp)\relax}
              \ifdim \dimexpr(#2\textwidth)\relax < 0.26\textwidth
                  {\fontsize{8}{11}\selectfont #7\par}%
              \else
                   #7
              \fi
           \end{column}
       \end{columns}
    \end{frame}
  \fi
}{}

% 5. Section divider frame with optional full-width graphic
\NewDocumentCommand\sectionFrame{ m m }
{%
  \global\@uvsl@hidefootlinetrue
  \begin{frame}[vertical-alignment=top]{}
    \if\relax\detokenize{#1}\relax
      \vspace*{0.42\paperheight}%
      {\uvsl@font@tocsec\color{uniwienblue}\insertsection\par}%
      \vskip0.026\paperheight
      {\uvsl@font@tocsubsec #2\par}%
    \else
      \IfFileExists{\gPath #1}{%
        \vspace*{0.08\paperheight}%
        {\uvsl@font@tocsec\color{uniwienblue}\insertsection\par}%
        \vskip0.02\paperheight
        {\uvsl@font@tocsubsec #2\par}%
        \vspace*{0.03\paperheight}%
        \noindent\makebox[\textwidth][l]{\hspace*{-5mm}\includegraphics[alt={\if\relax\detokenize{#2}\relax Section divider\else #2\fi},width=\paperwidth]{\gPath #1}}%
      }{%
        \vspace*{0.42\paperheight}%
        {\uvsl@font@tocsec\color{uniwienblue}\insertsection\par}%
        \vskip0.026\paperheight
        {\uvsl@font@tocsubsec #2\par}%
      }%
    \fi
  \end{frame}%
  \global\@uvsl@hidefootlinefalse
}

\AddToHook{cmd/tableofcontents/before}{\par}
\AddToHook{cmd/tableofcontents/after}{\vspace*{0pt plus 100fil}}

\AddToHook{cmd/section/after}{%
  \if@uvsl@tocatsection
    \begin{frame}{\uvsl@outlinename}
      \tableofcontents
    \end{frame}%
  \fi
}


%% ============================================================
%% LOCALIZATION, BIBLIOGRAPHY & LINGUISTIC HELPERS
%% ============================================================

\RequirePackage{translator}

\languagealias{austrian}{German}
\languagealias{german}{German}
\languagealias{german-at}{German}
\languagealias{german-de}{German}
\languagealias{naustrian}{German}
\languagealias{ngerman}{German}
\deftranslation[to=German]{draft}{ENTWURF}
\deftranslation[to=English]{draft}{DRAFT}
\deftranslation[to=German]{section}{Abschnitt}
\deftranslation[to=English]{section}{section}
\deftranslation[to=German]{footnote}{Anm.}
\deftranslation[to=English]{footnote}{fn.}
\deftranslation[to=German]{example}{Beispiel}
\deftranslation[to=English]{example}{example}
\deftranslation[to=German]{urlaccess}{Abruf am}
\deftranslation[to=English]{urlaccess}{last accessed:}

\if@uvsl@polyglossia
  \if@uvsl@captionp
    \RequirePackage{ragged2e}
  \fi
  \RequirePackage{polyglossia}
\else
  \RequirePackage{babel}[1997/01/23]
\fi

\def\uvsl@bibheading{\refname}
\NewDocumentCommand\Bibheading{ m }
    {\def\uvsl@bibheading{#1}}

\if@uvsl@biblatex
  \if@uvsl@apa
    \RequirePackage[style=apa,natbib=true,sorting=nyvt,sortcites=true,backend=biber]{biblatex}
    \DeclareLanguageMapping{english}{english-apa}
    \DeclareLanguageMapping{german}{german-apa}
    \DeclareLanguageMapping{ngerman}{ngerman-apa}
    \DeclareLanguageMapping{austrian}{austrian-apa}
    \DeclareLanguageMapping{naustrian}{naustrian-apa}
    \DefineBibliographyStrings{german}{andothers={et al\adddot}}
    \DefineBibliographyExtras{german}{\def\finalandcomma{}}
    \DefineBibliographyStrings{ngerman}{andothers={et al\adddot}}
    \DefineBibliographyExtras{ngerman}{\def\finalandcomma{}}
    \DefineBibliographyStrings{austrian}{andothers={et al\adddot}}
    \DefineBibliographyExtras{austrian}{\def\finalandcomma{}}
    \DefineBibliographyStrings{naustrian}{andothers={et al\adddot}}
    \DefineBibliographyExtras{naustrian}{\def\finalandcomma{}}
    \renewcommand{\apashortdash}{~}
    \AddToHook{package/csquotes/after}{\SetCiteCommand{\parencite}}
    \let\citealp\nptextcite
  \else
    \RequirePackage[style=univie-ling,sorting=nyvt,sortcites=true,backend=biber]{biblatex}
    \AddToHook{package/csquotes/after}{\SetCiteCommand{\parencite}}
  \fi
  \DeclarePrintbibliographyDefaults{title=\uvsl@bibheading}
\fi

\def\slash{/\penalty\exhyphenpenalty\hskip\z@skip}

\if@uvsl@microtype
  \RequirePackage{microtype}
\fi


\AddToHook{env/quote/begin}{\small}
\AddToHook{env/quotation/begin}{\small}

\RequirePackage{csquotes}
\ExecuteQuoteOptions{autostyle=tryonce,german=guillemets,austrian=guillemets,maxlevel=3}

\renewcommand{\mkblockquote}[4]{\openautoquote#1\closeautoquote#2#4#3}
\renewcommand{\mkbegdispquote}[2]{\textooquote\advance\csq@qlevel\@ne}
\renewcommand{\mkenddispquote}[2]{\textcoquote\csq@qlevel\@ne#1#2}


\NewDocumentCommand\urlprefix{}{}
\def\uvsl@urldate{}
\NewDocumentCommand\SetURLDate{ m }
   {\gdef\uvsl@urldate{#1}}
   
\AddToHook{begindocument}{
  \RequirePackage[english,ngerman]{isodate}
  \numdate
  \providecommand*\urldate[1]{[\translate{urlaccess} \printdate{#1}]}
  \NewDocumentCommand\weblink{mo}{%
    \url{#1}%
    \IfNoValueTF{#2}%
    {\ifx\uvsl@urldate\empty\else\ \urldate{\uvsl@urldate}\fi}%
    {\ \urldate{#2}}%
  }
}

\if@uvsl@covington
  \RequirePackage{covington}
  \renewcommand{\p@equation}[1]{(#1)}
  % Adjust leftmargin to fit with slides margin
  \setexampleoptions{leftmargin=1.1em}
\fi

\if@uvsl@refsp
  \AtBeginDocument{%
    \RequirePackage{prettyref}
    \newrefformat{sec}{\translate{section}~\ref{#1}}
    \newrefformat{sub}{\translate{section}~\ref{#1}}
    \newrefformat{anm}{\translate{footnote}~\ref{#1}}
    \newrefformat{app}{\appendixname~\ref{#1}}
    \newrefformat{tab}{\tablename~\ref{#1}}
    \newrefformat{fig}{\figurename~\ref{#1}}
    \newrefformat{exa}{\translate{example}~\ref{#1}}
  }
\fi

\if@uvsl@draftmark
  \RequirePackage{draftwatermark}
  \DraftwatermarkOptions{%
    angle=0,
    vpos=10pt,
    anchor=lt,
    fontsize=4ex,
    text={\translate{draft} (\today)}
  }
\fi


%% ============================================================
%% SEMANTIC MARKUP
%% ============================================================

\NewDocumentCommand\SemTag{ m m }
    {\UseTaggingSocket{uvsl/semtag}{#1}{#2}}
    
\NewDocumentCommand\Expression{ m }
    {\SemTag{expression}{\textit{#1}}}
    
\NewDocumentCommand\Concept{ m }
    {\SemTag{concept}{\textsc{#1}}}

\NewDocumentCommand\Meaning{ m }
    {\SemTag{meaning}{\enquote*{#1}}}
    
\NewDocumentCommand\leadingzero{ m }
    {\ifnum #1<10 0\the#1\else\the#1\fi}
    
\AtBeginDocument{%
  \@ifundefined{addto}{}{%
    \addto\captionsngerman{\def\datengerman{\def\today{\leadingzero{\day}.\leadingzero{\month}.\the\year}}}
    \addto\captionsenglish{\def\dateenglish{\def\today{\leadingzero{\day}/\leadingzero{\month}/\the\year}}}
  }%
}
\endinput
%%
%% End of file `univie-ling-slides.cls'.

