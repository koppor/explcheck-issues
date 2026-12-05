%%
%% This is file `luatufte.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% luatufte.dtx  (with options: `class')
%% LuaTufte, derived from kaobook.cls, kao.sty and kaobiblio.sty.
%% Copyright 2020-2021 Federico Marotta. LuaTufte adaptations, 2026.
%% Upstream credits: LaTeXTemplates.com, Ken Arroyo Ohori's doctoral thesis,
%% Tufte-LaTeX, and Vel (vel@latextemplates.com). See reference/kaobook/kaobook.cls.
%% Maintainer: Lukas C. Bossert <lukas@texografie.de>.
%% LPPL 1.3c or later. See MANIFEST.md and CHANGELOG.md.
%% Edit luatufte.dtx and run "tex luatufte.ins" to regenerate this file.
\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{luatufte}[2026/12/02 v0.0.1 LuaLaTeX margin book derived from kaobook]
\ExplSyntaxOn
\sys_if_engine_luatex:F
  {
    \prop_gput:Nnn \g_msg_module_type_prop {luatufte}{Class}
    \msg_new:nnn {luatufte}{wrong-engine}
      {LuaTufte~requires~LuaLaTeX.~Run~lualatex~on~this~document.}
    \msg_fatal:nn {luatufte}{wrong-engine}
  }
\bool_new:N \l__luatufte_fonts_bool
\bool_set_true:N \l__luatufte_fonts_bool
\bool_new:N \l__luatufte_tracking_bool
\bool_set_true:N \l__luatufte_tracking_bool
\bool_new:N \l__luatufte_hyper_bool
\bool_set_true:N \l__luatufte_hyper_bool
\bool_new:N \l__luatufte_toc_bool
\bool_set_true:N \l__luatufte_toc_bool
\dim_new:N \l__luatufte_inner_dim
\dim_new:N \l__luatufte_outer_dim
\bool_new:N \l__luatufte_right_bool
\bool_new:N \l__luatufte_bfive_bool
\cs_new_protected:Npn \__luatufte_measure:nnnn #1#2#3#4
  {
    \bool_set_false:N \l__luatufte_bfive_bool
    \dim_set:Nn \l__luatufte_inner_dim {#1}
    \dim_set:Nn \l__luatufte_outer_dim {#2}
    \keys_set:nn {luatufte}{margin-width=#3,margin-gap=#4}
  }
\keys_define:nn { luatufte }
  {
    margin-width .dim_set:N = \l__luatufte_margin_dim,
    margin-width .initial:n = 48mm,
    margin-gap   .dim_set:N = \l__luatufte_gap_dim,
    margin-gap   .initial:n = 7mm,
    measure .choice:,
    measure / book .code:n =
      {\__luatufte_measure:nnnn {24mm}{17mm}{48mm}{7mm}},
    measure / tufte-a4 .code:n =
      {\__luatufte_measure:nnnn {21.8mm}{20.6mm}{49.4mm}{8.2mm}},
    measure / tufte-b5 .code:n =
      {
        \__luatufte_measure:nnnn {11.66mm}{14.69mm}{36.66mm}{7.33mm}
        \bool_set_true:N \l__luatufte_bfive_bool
      },
    measure .initial:n = book,
    B5 .code:n = {\keys_set:nn {luatufte}{measure=tufte-b5}
      \IfClassLoadedTF{scrbook}{\KOMAoptions{paper=b5}}
        {\PassOptionsToClass{b5paper}{scrbook}}},
    wide-caption-order .choices:nn = {source,alignment}
      {\tl_set_eq:NN \l__luatufte_wide_order_tl \l_keys_choice_tl},
    wide-caption-order .initial:n = source,
    margin-side .choices:nn = {outer,right}
      { \str_if_eq:nnTF {#1}{right}
          {\bool_set_true:N \l__luatufte_right_bool}
          {\bool_set_false:N \l__luatufte_right_bool} },
    wide-captions .choices:nn = {margin,full}
      { \tl_set_eq:NN \l__luatufte_wide_caption_tl \l_keys_choice_tl },
    wide-captions .initial:n = margin,
    marginnote-syntax .choices:nn = {native,tufte}
      { \tl_set_eq:NN \l__luatufte_margin_syntax_tl \l_keys_choice_tl },
    marginnote-syntax .initial:n = native,
    chapter-style .choices:nn = {compact,wide}
      { \tl_set_eq:NN \l__luatufte_chapter_tl \l_keys_choice_tl },
    sections .choices:nn = {numbered,unnumbered}
      { \tl_set_eq:NN \l__luatufte_numbers_tl \l_keys_choice_tl },
    float-captions .choices:nn = {standard,outer}
      { \tl_set_eq:NN \l__luatufte_floats_tl \l_keys_choice_tl },
    note-placement .choices:nn = {foot,margin}
      { \tl_set_eq:NN \l__luatufte_notes_tl \l_keys_choice_tl },
    body-align .choices:nn = {justified,raggedright}
      { \tl_set_eq:NN \l__luatufte_body_tl \l_keys_choice_tl },
    marginals .meta:n = {sidenote=#1,marginnote=#1,citation=#1,caption=#1},
    tufte .meta:n = {chapter-style=wide,float-captions=outer,
      sections=unnumbered,note-placement=margin,
      body-align=raggedright,marginals=auto},
    sfsidenotes .code:n = {\bool_set_true:N \l__luatufte_sans_bool},
    nofonts .code:n = {\bool_set_false:N \l__luatufte_fonts_bool},
    fonts .code:n = {\bool_set_true:N \l__luatufte_fonts_bool},
    nols .code:n = {\bool_set_false:N \l__luatufte_tracking_bool},
    ls .code:n = {\bool_set_true:N \l__luatufte_tracking_bool},
    nohyper .code:n = {\bool_set_false:N \l__luatufte_hyper_bool},
    hyper .code:n = {\bool_set_true:N \l__luatufte_hyper_bool},
    toc .code:n = {\tl_if_empty:nTF {#1}
      {\bool_set_true:N \l__luatufte_toc_bool}{\PassOptionsToClass{toc=#1}{scrbook}}},
    toc .default:n = {},
    notoc .code:n = {\bool_set_false:N \l__luatufte_toc_bool},
    justified .meta:n = {body-align=justified},
    symmetric .code:n = {\keys_set:nn {luatufte}{margin-side=outer}
      \PassOptionsToClass{twoside}{scrbook}},
    nobib .code:n = {},
    notitlepage .code:n = {\PassOptionsToClass{titlepage=false}{scrbook}},
    bidi .code:n = {\bool_set_true:N \l__luatufte_bidi_bool},
    nobidi .code:n = {\bool_set_false:N \l__luatufte_bidi_bool},
    debug .code:n = {\PassOptionsToPackage{draft}{graphicx}
      \AtBeginDocument{\PrintTufteSettings}}
  }
\bool_new:N \l__luatufte_bidi_bool
\bool_new:N \l__luatufte_sans_bool
\clist_map_inline:nn {sidenote,marginnote,citation,caption}
  {
    \keys_define:nn {luatufte}
      {
        #1 .choices:nn = {auto,justified,raggedleft,raggedright,raggedouter}
          { \tl_set_eq:cN {l__luatufte_#1_align_tl} \l_keys_choice_tl },
      }
  }
\keys_set:nn {luatufte}{tufte}
\PassOptionsToClass{a4paper,fontsize=10pt,twoside,open=any,BCOR=3mm}{scrbook}
\DeclareOption*
  {
    \keys_set_known:nVN { luatufte } \CurrentOption \l_tmpa_tl
    \tl_if_empty:NF \l_tmpa_tl
      { \exp_args:NV \PassOptionsToClass \CurrentOption {scrbook} }
  }
\ProcessOptions*\relax
\bool_if:NT \l__luatufte_bidi_bool {\PassOptionsToPackage{bidi=basic}{babel}}
\ExplSyntaxOff
\LoadClass{scrbook}
\KOMAoptions{areasetadvanced,mpinclude,headinclude=false,footinclude=false}
\ExplSyntaxOn
\dim_new:N \l__luatufte_binding_dim
\cs_new_protected:Npn \__luatufte_store_binding:n #1
  { \dim_set:Nn \l__luatufte_binding_dim { \use:n #1 } }
\cs_new_protected:Npn \__luatufte_read_binding:
  { \KOMAoptionOf[\__luatufte_store_binding:n]{typearea.sty}{BCOR} }
\__luatufte_read_binding:
\AfterCalculatingTypearea{\__luatufte_read_binding:}
\cs_new_protected:Npn \__luatufte_set_area:
  {
    \dim_set:Nn \l_tmpa_dim
      { \paperwidth - \l__luatufte_binding_dim
        - \l__luatufte_inner_dim - \l__luatufte_outer_dim
        - \l__luatufte_margin_dim - \l__luatufte_gap_dim }
    \bool_if:nTF
      {
        \dim_compare_p:n { \l_tmpa_dim > 0pt } &&
        \dim_compare_p:n { \l__luatufte_margin_dim > 0pt } &&
        \dim_compare_p:n { \l__luatufte_gap_dim >= 0pt } &&
        \dim_compare_p:n { \paperheight > 55mm }
      }
      {
        \dim_set:Nn \l_tmpb_dim {\paperheight-55mm}
        \bool_if:NT \l__luatufte_bfive_bool {\dim_set:Nn \l_tmpb_dim {532pt}}
        \areaset[current]{\l_tmpa_dim}{\l_tmpb_dim}
      }
      { \ClassError{luatufte}{Invalid~book~dimensions}
          {Check~the~paper~size,~binding~correction,~margin-width~and~margin-gap.} }
  }
\cs_new_protected:Npn \__luatufte_position_area:
  {
    \dim_set_eq:NN \marginparwidth \l__luatufte_margin_dim
    \dim_set_eq:NN \marginparsep \l__luatufte_gap_dim
    \dim_set:Nn \oddsidemargin { \l__luatufte_inner_dim + \l__luatufte_binding_dim - 1in }
    \if@twoside
      \dim_set:Nn \evensidemargin { \paperwidth - \textwidth - \oddsidemargin - 2in }
    \else
      \dim_set_eq:NN \evensidemargin \oddsidemargin
    \fi
    \bool_if:NT \l__luatufte_right_bool
      {\dim_set_eq:NN \evensidemargin \oddsidemargin}
    \dim_set:Nn \headheight {18pt}
    \dim_set:Nn \headsep {6mm}
    \dim_set:Nn \footskip {12mm}
    \dim_set:Nn \topmargin { 27mm - 1in - \headheight - \headsep }
    \bool_if:NT \l__luatufte_bfive_bool
      {
        \dim_set:Nn \topmargin {13.88mm-1in}
        \dim_set:Nn \headheight {14pt}
        \dim_set:Nn \headsep {28pt}
      }
  }
\AfterSettingArea
  { \__luatufte_read_binding: \__luatufte_position_area: }
\NewDocumentCommand \LuaTufteSetup { m }
  {
    \keys_set:nn { luatufte } {#1}
    \__luatufte_set_area:
  }
\@onlypreamble\LuaTufteSetup
\LuaTufteSetup{}
\ExplSyntaxOff
\RequirePackage{unicode-math}
\ExplSyntaxOn
\bool_if:NT \l__luatufte_fonts_bool
  {
\setmainfont{ETbb}[Extension=.otf,UprightFont=*-Regular,
  ItalicFont=*-Italic,BoldFont=*-Bold,BoldItalicFont=*-BoldItalic,Scale=1.06]
\setsansfont{GilliusADF}[Extension=.otf,UprightFont=*-Regular,
  ItalicFont=*-Italic,BoldFont=*-Bold,BoldItalicFont=*-BoldItalic,Scale=MatchLowercase]
\setmonofont{SourceCodePro}[Extension=.otf,UprightFont=*-Regular,
  ItalicFont=*-RegularIt,BoldFont=*-Bold,BoldItalicFont=*-BoldIt,Scale=MatchLowercase]
\setmathfont{texgyrepagella-math.otf}
  }
\ExplSyntaxOff
\RequirePackage{microtype,xcolor}
\definecolor{luatufteblue}{HTML}{204D68}
\definecolor{luatuftepetrol}{HTML}{12686A}
\linespread{1.08}
\setkomafont{disposition}{\normalfont\rmfamily\mdseries}
\ExplSyntaxOn
\cs_new_protected:Npn \__luatufte_part_font:nn #1#2
  { \normalfont \rmfamily \mdseries \linespread{1} \fontsize{#1}{#2} \selectfont }
\setkomafont{part}{\__luatufte_part_font:nn {24pt}{36pt}}
\setkomafont{partprefix}
  {\__luatufte_part_font:nn {11pt}{15pt}\__luatufte_tracking:n {8}}
\RenewDocumentCommand \partformat { }
  { \MakeUppercase{\partname} \nobreakspace \thepart \autodot }
\RenewDocumentCommand \raggedpart { } { \raggedright }
\RedeclareSectionCommand
  [pagestyle=empty,beforeskip=.24\textheight,innerskip=8pt]{part}
\newkomafont{thought}{\normalfont\scshape}
\NewDocumentCommand \newthought { m }
  {
    \tuftebreak
    \noindent { \usekomafont{thought} #1 }
  }
\ExplSyntaxOff
\setkomafont{chapter}{\huge\itshape\color{luatufteblue}}
\setkomafont{section}{\Large\itshape}
\setkomafont{subsection}{\large\itshape}
\ExplSyntaxOn
\bool_if:NT \l__luatufte_toc_bool
  {
\setcounter{tocdepth}{0}
\setkomafont{partentry}{\normalfont\Large\itshape}
\setkomafont{chapterentry}{\normalfont\large\itshape}
\DeclareTOCStyleEntries[
  raggedentrytext,raggedpagenumber,linefill=\quad,
  pagenumberbox=\mbox,pagenumberformat=\normalfont
]{tocline}{part,chapter}
\DeclareTOCStyleEntry[indent=1em,beforeskip=.45\baselineskip]{tocline}{chapter}
\DeclareTOCStyleEntries[level=0,raggedentrytext,raggedpagenumber,
  linefill=\quad,pagenumberbox=\mbox]{tocline}{figure,table}
  }
\ExplSyntaxOff
\RedeclareSectionCommand[beforeskip=0pt,afterskip=1.1\baselineskip]{chapter}
\setkomafont{caption}{\small}
\setkomafont{captionlabel}{\itshape\color{luatuftepetrol}}
\RequirePackage{scrlayer-scrpage}
\ExplSyntaxOn
\tl_new:N \g__luatufte_book_title_tl
\tl_new:N \g__luatufte_running_title_tl
\cs_new_eq:NN \__luatufte_untitled: \@title
\AtBeginDocument
  {
    \cs_if_eq:NNF \@title \__luatufte_untitled:
      { \tl_gset_eq:NN \g__luatufte_book_title_tl \@title }
  }
\cs_new:Npn \thanklesstitle {}
\cs_new:Npn \thanklessauthor {}
\cs_new:Npn \thanklesspublisher {}
\cs_new_eq:NN \plaintitle \thanklesstitle
\cs_new_eq:NN \plainauthor \thanklessauthor
\cs_new_eq:NN \plainpublisher \thanklesspublisher
\cs_new:Npn \thedate {\today}
\cs_new_protected:Npn \__luatufte_without_credits:Nn #1#2
  {
    \group_begin:
      \cs_set_eq:NN \thanks \use_none:n
      \cs_set:Npn \and {\exp_not:N \and}
      \cs_set:Npn \\ {\exp_not:N \\}
      \protected@xdef #1 {#2}
    \group_end:
  }
\cs_new_protected:Npn \__luatufte_metadata:NNnn #1#2#3#4
  {
    \__luatufte_without_credits:Nn #2 {#4}
    \tl_if_blank:nTF {#3}{\cs_gset_eq:NN #1 #2}{\cs_gset:Npn #1 {#3}}
  }
\NewCommandCopy \__luatufte_title:n \title
\NewCommandCopy \__luatufte_author:n \author
\NewCommandCopy \__luatufte_date:n \date
\NewCommandCopy \__luatufte_publishers:n \publishers
\RenewDocumentCommand \title {O{} m}
  {
    \__luatufte_title:n {#2}
    \tl_gset:Nn \g__luatufte_book_title_tl {#2}
    \__luatufte_metadata:NNnn \plaintitle \thanklesstitle {#1}{#2}
    \tl_if_blank:nF {#1}{\runningtitle{#1}}
    \cs_if_exist:NT \hypersetup {\hypersetup{pdftitle={\plaintitle}}}
  }
\RenewDocumentCommand \author {O{} m}
  {
    \__luatufte_author:n {#2}
    \__luatufte_metadata:NNnn \plainauthor \thanklessauthor {#1}{#2}
    \cs_if_exist:NT \hypersetup {\hypersetup{pdfauthor={\plainauthor}}}
  }
\RenewDocumentCommand \date {m}
  { \__luatufte_date:n {#1} \__luatufte_without_credits:Nn \thedate {#1} }
\NewDocumentCommand \publisher {O{} m}
  {
    \__luatufte_publishers:n {#2}
    \__luatufte_metadata:NNnn \plainpublisher \thanklesspublisher {#1}{#2}
  }
\RenewDocumentCommand \publishers {m}{\publisher{#1}}
\NewDocumentCommand \newlinetospace {m}
  {
    \group_begin:
      \RenewDocumentCommand \\ {s o}{\space}
      \cs_set_eq:NN \newline \space
      #1
    \group_end:
  }
\NewDocumentCommand \runningtitle { m }
  { \tl_gset:Nn \g__luatufte_running_title_tl {#1} }
\cs_new_protected:Npn \__luatufte_book_head:
  {
    \group_begin:
      \cs_set_eq:NN \thanks \use_none:n
      \RenewDocumentCommand \footnote { o +m } { }
      \cs_set_eq:NN \label \use_none:n
      \RenewDocumentCommand \\ { s o } { \space }
      \cs_set_eq:NN \newline \space
      \tl_if_empty:NTF \g__luatufte_running_title_tl
        { \tl_use:N \g__luatufte_book_title_tl }
        { \tl_use:N \g__luatufte_running_title_tl }
    \group_end:
  }
\clearpairofpagestyles
\automark{chapter}
\cs_new_protected:Npn \__luatufte_head_width:
  {
    \bool_if:NTF \l__luatufte_right_bool
      {\exp_args:Ne \KOMAoptions
        {headwidth=textwithmarginpar\c_colon_str 0pt\c_colon_str 0pt}}
      {\KOMAoptions{headwidth=textwithmarginpar}}
  }
\__luatufte_head_width:
\AfterSettingArea{\__luatufte_head_width:}
\lehead[\pagemark]{\pagemark\if@mainmatter\quad\__luatufte_book_head:\fi}
\rohead[\pagemark]{\if@mainmatter\leftmark\quad\fi\pagemark}
\ExplSyntaxOff
\setkomafont{pageheadfoot}{\normalfont\scshape\small}
\pagestyle{scrheadings}
\raggedbottom
%% Independent LuaTufte title layout. See MANIFEST.md for the design reference.
\ExplSyntaxOn
\newkomafont{displayauthor}{\normalfont\sffamily\LARGE
  \__luatufte_tracking:n {14}\color{luatuftepetrol}}
\newkomafont{displaysubtitle}{\normalfont\Large\itshape}
\newkomafont{displayimprint}{\normalfont\sffamily\large
  \__luatufte_tracking:n {12}}
\newkomafont{displaydate}{\normalfont\small}
\newkomafont{displaytitle}{\normalfont\sffamily\mdseries
  \fontsize{36}{42}\selectfont\__luatufte_tracking:n {12}}

\NewCommandCopy \__luatufte_frontmatter: \frontmatter
\NewCommandCopy \__luatufte_mainmatter: \mainmatter
\RenewDocumentCommand \frontmatter {s O{arabic}}
  { \IfBooleanTF{#1}{\__luatufte_frontmatter:*}{\__luatufte_frontmatter:[#2]} }
\RenewDocumentCommand \mainmatter {s O{}}
  { \IfBooleanTF{#1}{\__luatufte_mainmatter:*}{\__luatufte_mainmatter:[#2]} }
\cs_new_protected:Npn \__luatufte_short_field:nn #1#2
  {
    \tl_if_empty:NF #2
      { { #1 \bool_if:NTF \l__luatufte_sans_bool
          {\sffamily\allcaps{#2}}{\itshape #2} \par } \smallskip }
  }
\cs_set_protected:Npn \@maketitle
  {
    \par \raggedright \setlength{\parindent}{0pt}
    \cs_set_protected:Npn \and {\par}
    \cs_set_eq:NN \footnote \thanks
    \AddToNoCaseChangeList{\thanks\footnote}
    \__luatufte_short_field:nn {\small} \@titlehead
    \__luatufte_short_field:nn {\large} \@subject
    \__luatufte_short_field:nn {\LARGE} \@title
    \__luatufte_short_field:nn {\large} \@subtitle
    \__luatufte_short_field:nn {\Large} \@author
    \__luatufte_short_field:nn {\large} \@date
    \__luatufte_short_field:nn {\small} \@publishers
    \__luatufte_short_field:nn {\small} \@dedication
    \medskip
  }

\NewDocumentCommand \maketitlepage {}
  { \group_begin: \KOMAoptions{titlepage=true}\maketitle \group_end: }
\NewCommandCopy \__luatufte_koma_maketitle:w \maketitle
\RenewDocumentCommand \maketitle { O{1} }
  {
    \bool_if:nTF
      {
        \legacy_if_p:n { @titlepage } &&
        ! \legacy_if_p:n { @titlepageiscoverpage } &&
        \tl_if_empty_p:N \@extratitle && \tl_if_empty_p:N \@frontispiece &&
        \tl_if_empty_p:N \@uppertitleback && \tl_if_empty_p:N \@lowertitleback &&
        \tl_if_empty_p:N \@dedication
      }
      { \__luatufte_title_page:n {#1} }
      { \__luatufte_koma_maketitle:w [#1] }
  }
\cs_new_protected:Npn \__luatufte_title_page:n #1
  {
    \begin{titlepage}
      \setcounter{page}{#1} \setcounter{footnote}{0}
      \cs_set:Npn \thefootnote { \fnsymbol{footnote} }
      \cs_set_eq:NN \footnote \thanks
      \AddToNoCaseChangeList{\thanks\footnote}
      \setlength{\parindent}{0pt}
      \dim_set:Nn \l_tmpa_dim { -\marginparsep - \marginparwidth }
      \bool_if:nTF { \legacy_if_p:n { @twoside } && ! \l__luatufte_right_bool
          && ! \int_if_odd_p:n {#1} }
        { \begin{addmargin}[\l_tmpa_dim]{0pt} }
        { \begin{addmargin}[0pt]{\l_tmpa_dim} }
        \raggedright
        \tl_if_empty:NF \@titlehead
          { { \usekomafont{titlehead} \@titlehead \par } \medskip }
        { \cs_set_protected:Npn \and { \par }
          \usekomafont{displayauthor} \MakeUppercase{\@author} \par }
        \vspace{.22\textheight}
        \tl_if_empty:NF \@subject
          { { \usekomafont{subject} \@subject \par } \smallskip }
        { \usekomafont{displaytitle} \MakeUppercase{\@title} \par }
        \tl_if_empty:NF \@subtitle
          { \medskip { \usekomafont{displaysubtitle} \@subtitle \par } }
        \vfill
        { \usekomafont{displayimprint} \MakeUppercase{\@publishers} \par }
        { \usekomafont{displaydate} \@date \par }
      \end{addmargin}
      \@thanks \tl_gclear:N \@thanks
    \end{titlepage}
    \setcounter{footnote}{0}
  }
\ExplSyntaxOff
\RequirePackage{caption,marginnote,placeins}
\ExplSyntaxOn
\NewDocumentCommand \TufteLoadHyperref {}
  { \RequirePackage{hyperref}
    \hypersetup{colorlinks,allcolors=luatufteblue,citecolor=luatuftepetrol} }
\@onlypreamble\TufteLoadHyperref
\bool_if:NT \l__luatufte_hyper_bool {\TufteLoadHyperref}
\ExplSyntaxOff
\newkomafont{marginaltext}{\normalfont\footnotesize}
\newkomafont{sidenote}{\usekomafont{marginaltext}}
\newkomafont{marginnote}{\usekomafont{marginaltext}}
\newkomafont{margincitation}{\usekomafont{sidenote}}
\renewcommand*{\marginfont}{\usekomafont{marginnote}}
\newcounter{sidenote}[chapter]
\ExplSyntaxOn
\cs_new_protected:Npn \__luatufte_margin:nn #1#2
  {
    \marginpar
      {
        \dim_compare:nNnTF {#1} = {0pt}
          { #2 }
          { \noindent \raisebox{\dim_eval:n {0pt - \dim_eval:n {#1}}}
              {\parbox[t]{\marginparwidth}{#2}} }
      }
  }
\cs_new_protected:Npn \__luatufte_note_mark:n #1
  { \textsuperscript{\textcolor{luatuftepetrol}{#1}} }
\NewHook{luatufte/sidenote/begin}
\NewDocumentCommand \sidenote { O{} O{0pt} +m }
  {
    \mode_leave_vertical:
    \dim_compare:nNnT {\tex_lastkern:D} = {3sp}
      { \tex_unkern:D \kern3sp \__luatufte_note_mark:n {,} }
    \tl_if_blank:nTF {#1}
      { \refstepcounter{sidenote} }
      { \MakeLinkTarget{} \protected@edef\@currentlabel{#1} }
    \__luatufte_note_mark:n {\@currentlabel}
    \__luatufte_margin:nn {#2}
      { \usekomafont{sidenote} \__luatufte_align:n {sidenote}
        \__luatufte_note_mark:n {\@currentlabel} \enspace
        \UseHook{luatufte/sidenote/begin} #3 \par }
    \kern-3sp\kern3sp
  }
\cs_new_protected:Npn \__luatufte_margin_object:nnn #1#2#3
  {
    \FloatBarrier
    \__luatufte_margin:nn {#2}
      { \begin{minipage}{\marginparwidth}
          \usekomafont{marginaltext}
          \captionsetup{type=#1,font=footnotesize,
            justification=luatufte,singlelinecheck=false}
          #3
        \end{minipage} }
  }
\NewDocumentEnvironment{marginfigure}{O{0pt} +b}
  { \__luatufte_margin_object:nnn {figure}{#1}{#2} } {}
\NewDocumentEnvironment{margintable}{O{0pt} +b}
  { \__luatufte_margin_object:nnn {table}{#1}{#2} } {}
\ExplSyntaxOff
\ExplSyntaxOn
\cs_new_protected:Npn \__luatufte_start_beside:n #1
  {
    \bool_if:NTF \l__luatufte_right_bool
      {\begin{captionbeside}{#1}[r]
        [\dimexpr\linewidth+\marginparsep+\marginparwidth\relax][0pt]}
      {\begin{captionbeside}{#1}[o]
        [\dimexpr\linewidth+\marginparsep+\marginparwidth\relax][0pt]*}
  }
\ExplSyntaxOff
\NewDocumentEnvironment{sidecaptionfigure}{O{tbp} m m}{%
  \UseName{__luatufte_figure_start:}[#1]
  \setlength{\columnsep}{\marginparsep}%
  \captionsetup{font=footnotesize,justification=luatufte,
    singlelinecheck=false}
  \UseName{__luatufte_start_beside:n}{#2}%
    \begin{minipage}{\linewidth}\centering
}{%
    \end{minipage}%
  \end{captionbeside}\label{#3}%
  \UseName{__luatufte_figure_end:}
}
\newsavebox{\lt@widebox}
\NewDocumentEnvironment{wideblock}{}{%
  \par\begin{lrbox}{\lt@widebox}%
  \begin{minipage}{\dimexpr\linewidth+\marginparsep+\marginparwidth\relax}%
}{%
  \end{minipage}\end{lrbox}%
  \noindent\UseName{__luatufte_outer:nn}%
    {\makebox[\linewidth][l]{\usebox{\lt@widebox}}}%
    {\makebox[\linewidth][r]{\usebox{\lt@widebox}}}\par
}
\RequirePackage{framed,ragged2e}
\ExplSyntaxOn
\cs_new_protected:Npn \__luatufte_outer:nn #1#2
  { \bool_if:nTF {\legacy_if_p:n {@twoside} && ! \l__luatufte_right_bool}
      {\Ifthispageodd{#1}{#2}}{#1} }
\NewCommandCopy \__luatufte_native_note: \marginnote
\cs_new_protected:Npn \__luatufte_position_note:nnn #1#2#3
  {
    \group_begin:
    \bool_if:NT \l__luatufte_right_bool {\@twosidefalse}
    \IfNoValueTF{#1}{\__luatufte_native_note:{#2}[#3]}
      {\__luatufte_native_note:[#1]{#2}[#3]}
    \group_end:
  }
\AddToHook{begindocument/before}
  {
    \bool_if:NT \l__luatufte_right_bool {\@mparswitchfalse}
    \str_if_eq:VnTF \l__luatufte_margin_syntax_tl {tufte}
      { \RenewDocumentCommand \marginnote {O{0pt} +m}
          {\__luatufte_position_note:nnn {#2}{#2}{#1}} }
      { \bool_if:NT \l__luatufte_right_bool
          { \RenewDocumentCommand \marginnote {o +m O{0pt}}
              {\__luatufte_position_note:nnn {#1}{#2}{#3}} } }
  }
\NewDocumentEnvironment{fullwidth}{}
  {
    \par
    \cs_set_protected:Npn \FrameCommand ##1
      { \makebox[\textwidth][\bool_if:nTF
          {\legacy_if_p:n {@twoside} && ! \l__luatufte_right_bool
            && ! \int_if_odd_p:n {\c@page}}
          {r}{l}]{##1} }
    \MakeFramed{\advance\hsize\dimexpr\marginparwidth+\marginparsep\relax
      \FrameRestore}
  }
  { \endMakeFramed }
\NewDocumentEnvironment{fullwidthpages}{}
  {
    \clearpage
    \dim_set:Nn \l_tmpa_dim {\marginparwidth+\marginparsep}
    \dim_add:Nn \textwidth {\l_tmpa_dim}
    \bool_if:NF \l__luatufte_right_bool {\dim_sub:Nn \evensidemargin {\l_tmpa_dim}}
    \dim_set_eq:NN \linewidth \textwidth
    \dim_set_eq:NN \columnwidth \textwidth
    \dim_set_eq:NN \hsize \textwidth
    \dim_zero:N \marginparwidth \dim_zero:N \marginparsep
  }
  { \clearpage }
\ExplSyntaxOff
\RequirePackage[columns=3]{idxlayout}
\AddToHook{env/theindex/before}{\begin{fullwidthpages}}
\AddToHook{env/theindex/after}{\end{fullwidthpages}}
\ExplSyntaxOn
\cs_new_protected:Npn \__luatufte_align:nn #1#2
  {
    \str_case_e:nn {\tl_use:c {l__luatufte_#1_align_tl}}
      {
        {auto}{\str_if_eq:VnTF \l__luatufte_body_tl {justified}
          {\justifying}{\RaggedRight}}
        {justified}{\justifying}
        {raggedleft}{\RaggedLeft}
        {raggedright}{\RaggedRight}
        {raggedouter}{#2}
      }
  }
\cs_new_protected:Npn \__luatufte_align:n #1
  { \__luatufte_align:nn {#1}{\__luatufte_outer:nn {\RaggedRight}{\RaggedLeft}} }
\RenewDocumentCommand \raggedleftmarginnote { }
  { \__luatufte_align:nn {marginnote}{\RaggedLeft} }
\RenewDocumentCommand \raggedrightmarginnote { }
  { \__luatufte_align:nn {marginnote}{\RaggedRight} }
\DeclareCaptionJustification{luatufte}{\__luatufte_align:n {caption}}
\captionsetup{format=plain,indention=0pt,parindent=0pt,
  justification=luatufte,singlelinecheck=false}
\AddToHook{package/tabularray/after}
  {
    \SetTblrTemplate{caption}{simple}
    \SetTblrTemplate{capcont}{simple}
    \SetTblrStyle{caption}{halign=l,indent=0pt,hang=0pt}
  }
\NewDocumentCommand \setsidenotefont {m}{\setkomafont{sidenote}{#1}}
\NewDocumentCommand \setmarginnotefont {m}{\setkomafont{marginnote}{#1}}
\NewDocumentCommand \setcitationfont {m}{\setkomafont{margincitation}{#1}}
\NewDocumentCommand \setcaptionfont {m}{\setkomafont{caption}{#1}}
\NewDocumentCommand \PrintTufteSettings {}
  { \iow_term:e {LuaTufte:~text=\the\textwidth,~margin=\the\marginparwidth,
      ~gap=\the\marginparsep,~chapters=\l__luatufte_chapter_tl,
      ~captions=\l__luatufte_floats_tl,~notes=\l__luatufte_notes_tl} }
\NewDocumentCommand \morefloats {} {\extrafloats{26}}
\NewDocumentCommand \TufteRecalculate {} {\LuaTufteSetup{}}
\NewDocumentCommand \allcapsspacing {m} { {\__luatufte_tracking:n {12}#1} }
\NewDocumentCommand \smallcapsspacing {m} { {\__luatufte_tracking:n {5}#1} }
\NewDocumentCommand \allcaps {m}
  { \allcapsspacing{\MakeUppercase{#1}} }
\NewDocumentCommand \smallcaps {m}
  { \smallcapsspacing{\scshape\MakeLowercase{#1}} }
\cs_new_protected:Npn \__luatufte_tracking:n #1
  { \bool_if:NT \l__luatufte_tracking_bool {\addfontfeatures{LetterSpace=#1}} }
\newlength{\tufteskipamount}
\setlength{\tufteskipamount}{\medskipamount}
\NewDocumentCommand \tuftebreak {} {\par\addvspace{\tufteskipamount}}
\NewDocumentCommand \tufteskip {} {\vspace{\tufteskipamount}}
\newkomafont{extract}{\normalfont\small}
\clist_map_inline:nn {quote,quotation,verse}
  { \AddToHook{env/#1/begin}{\usekomafont{extract}} }
\setkomafont{descriptionlabel}{\normalfont\itshape}
\ExplSyntaxOff
\ExplSyntaxOn
\NewCommandCopy \__luatufte_chapter_line:nnn \chapterlinesformat
\NewCommandCopy \__luatufte_prefix_line:nnn \chapterlineswithprefixformat
\cs_new_protected:Npn \__luatufte_wide_chapters:
  {
    \RedeclareSectionCommand[beforeskip=50pt,afterskip=40pt]{chapter}
    \RenewDocumentCommand \chapterlinesformat {m m m}
      {\begin{wideblock}
         \tl_if_blank:nF {##2}{##2\par\nobreak}
         \__luatufte_chapter_line:nnn{##1}{}{##3}
       \end{wideblock}}
    \RenewDocumentCommand \chapterlineswithprefixformat {m m m}
      {\begin{wideblock}\__luatufte_prefix_line:nnn{##1}{##2}{##3}\end{wideblock}}
  }
\AddToHook{begindocument/before}
  {
    \setkomafont{paragraph}{\normalfont\itshape}
    \str_if_eq:VnT \l__luatufte_numbers_tl {unnumbered}{\setcounter{secnumdepth}{-1}}
    \str_if_eq:VnT \l__luatufte_chapter_tl {wide}{\__luatufte_wide_chapters:}
    \bool_if:NT \l__luatufte_sans_bool {\addtokomafont{marginaltext}{\sffamily}}
  }
\cs_new_protected:Npn \__luatufte_margin_footnotes:
  {
    \NewCommandCopy \__luatufte_bottom_note: \footnote
    \RenewDocumentCommand \footnote {o O{0pt} +m}
      {
        \str_if_eq:eeTF {\@mpfn}{footnote}
          {\IfNoValueTF{##1}{\sidenote[][##2]{##3}}{\sidenote[##1][##2]{##3}}}
          {\IfNoValueTF{##1}{\__luatufte_bottom_note:{##3}}
            {\__luatufte_bottom_note:[##1]{##3}}}
      }
  }
\AddToHook{begindocument/end}
  {
    \str_if_eq:VnT \l__luatufte_body_tl {raggedright}{\RaggedRight}
    \str_if_eq:VnT \l__luatufte_notes_tl {margin}{\__luatufte_margin_footnotes:}
  }
\ExplSyntaxOff
\ExplSyntaxOn
\box_new:N \g__luatufte_caption_box
\box_new:N \l__luatufte_object_box
\dim_new:N \g__luatufte_caption_offset_dim
\tl_new:N \g__luatufte_float_align_tl
\tl_new:N \g__luatufte_float_side_tl
\dim_new:N \l__luatufte_legend_width_dim
\dim_new:N \l__luatufte_caption_shift_dim
\NewDocumentCommand \__luatufte_offset_caption: {s o o +m}
  {
    \dim_zero:N \l__luatufte_caption_shift_dim
    \IfValueT{#3}
      {\tl_if_blank:nF {#3}
         {\dim_set:Nn \l__luatufte_caption_shift_dim {#3}}}
    \IfBooleanTF{#1}{\__luatufte_native_caption:*{#4}}
      {
        \IfNoValueTF{#2}{\__luatufte_native_caption:{#4}}
          {\bool_if:nTF {\tl_if_blank_p:n {#2} && ! \tl_if_novalue_p:n {#3}}
             {\__luatufte_native_caption:{#4}}
             {\__luatufte_native_caption:[{#2}]{#4}}}
      }
  }
\cs_new_protected:Npn \__luatufte_caption_syntax:
  {
    \cs_set_eq:NN \__luatufte_native_caption: \caption
    \cs_set_eq:NN \caption \__luatufte_offset_caption:
  }
\DeclareCaptionBox{luatufteflow}
  {\dim_compare:nNnF {\l__luatufte_caption_shift_dim} = {0pt}
     {\vspace*{\l__luatufte_caption_shift_dim}}#2}
\box_new:N \l__luatufte_shifted_caption_box
\DeclareCaptionBox{luatufteouter}
  { \vbox_gset:Nn \g__luatufte_caption_box
      { \box_use_drop:N \g__luatufte_caption_box
        \hsize=\l__luatufte_legend_width_dim \linewidth=\hsize
        \dim_compare:nNnTF {\l__luatufte_caption_shift_dim} = {0pt}
          {#2\par}
          {\vbox_set:Nn \l__luatufte_shifted_caption_box {#2\par}
           \hbox{\raisebox{-\l__luatufte_caption_shift_dim}[\height][\depth]
             {\box_use_drop:N \l__luatufte_shifted_caption_box}}} } }
\NewDocumentCommand \setcaptionoffset {m}
  { \dim_gset:Nn \g__luatufte_caption_offset_dim {#1} }
\NewDocumentCommand \setfloatalignment {m}
  { \str_case:nnF {#1}
      {{t}{}{c}{}{b}{}}
      {\ClassError{luatufte}{Use~t,~c~or~b~for~float~alignment}{}}
    \tl_gset:Nn \g__luatufte_float_align_tl {#1} }
\NewDocumentCommand \forcerectofloat {} {\tl_gset:Nn \g__luatufte_float_side_tl {r}}
\NewDocumentCommand \forceversofloat {} {\tl_gset:Nn \g__luatufte_float_side_tl {v}}
\cs_new_protected:Npn \__luatufte_float_box:N #1
  { \raisebox{\str_case:Vn \g__luatufte_float_align_tl
      {{t}{-\height}{c}{\dim_eval:n {(\depth-\height)/2}}{b}{\depth}}}{\box_use:N #1} }
\cs_new_protected:Npn \__luatufte_caption_position:
  { \raisebox{-\g__luatufte_caption_offset_dim}
      {\__luatufte_float_box:N \g__luatufte_caption_box} }
\cs_new_protected:Npn \__luatufte_float_row:n #1
  {
    \str_if_eq:nnTF {#1}{r}
      {\makebox[\linewidth][l]{\__luatufte_float_box:N \l__luatufte_object_box
         \hspace{\marginparsep}\__luatufte_caption_position:}}
      {\makebox[\linewidth][r]{\__luatufte_caption_position:
         \hspace{\marginparsep}\__luatufte_float_box:N \l__luatufte_object_box}}
  }
\cs_new_protected:Npn \__luatufte_reset_float:
  {
    \dim_gzero:N \g__luatufte_caption_offset_dim
    \box_gclear:N \g__luatufte_caption_box
    \tl_gset:Nn \g__luatufte_float_align_tl {t}
    \tl_gclear:N \g__luatufte_float_side_tl
    \dim_set_eq:NN \l__luatufte_legend_width_dim \marginparwidth
    \dim_zero:N \l__luatufte_caption_shift_dim
  }
\cs_new_protected:Npn \__luatufte_float_begin:
  {
    \__luatufte_reset_float:
    \hbox_set:Nw \l__luatufte_object_box
    \begin{minipage}{\linewidth}
    \__luatufte_caption_syntax:
    \captionsetup{box=luatufteouter,width=\marginparwidth,
      justification=luatufte,singlelinecheck=false,skip=0pt}
  }
\cs_new_protected:Npn \__luatufte_float_end:
  {
    \end{minipage}\hbox_set_end:
    \noindent
    \tl_if_empty:NTF \g__luatufte_float_side_tl
      {\__luatufte_outer:nn {\__luatufte_float_row:n {r}}{\__luatufte_float_row:n {v}}}
      {\exp_args:NV \__luatufte_float_row:n \g__luatufte_float_side_tl}
    \par
  }
\cs_new_protected:Npn \__luatufte_wide_caption:
  {
    \str_if_eq:VnT \l__luatufte_wide_caption_tl {margin}
      { \dim_compare:nNnT {\marginparwidth} > {0pt}
          {
            \dim_set:Nn \l_tmpa_dim {\linewidth-\marginparwidth}
            \__luatufte_outer:nn
              {\captionsetup{twoside=false,margin={\l_tmpa_dim,0pt}}}
              {\captionsetup{twoside=false,margin={0pt,\l_tmpa_dim}}}
          } }
  }
\cs_new_protected:Npn \__luatufte_start_wide:n #1
  {
    \begin{wideblock}
    \__luatufte_reset_float:
    \__luatufte_caption_syntax:
    \str_if_eq:VnTF \l__luatufte_wide_order_tl {alignment}
      {
        \str_if_eq:nnT {#1}{b}{\setfloatalignment{b}}
        \str_if_eq:VnT \l__luatufte_wide_caption_tl {full}
          {\dim_set_eq:NN \l__luatufte_legend_width_dim \linewidth}
        \dim_compare:nNnT {\marginparwidth} = {0pt}
          {\dim_set_eq:NN \l__luatufte_legend_width_dim \linewidth}
        \vbox_set:Nw \l__luatufte_object_box
        \captionsetup{box=luatufteouter,width=\l__luatufte_legend_width_dim,
          singlelinecheck=false,skip=0pt}
      }
      {\captionsetup{box=luatufteflow}\__luatufte_wide_caption:}
  }
\cs_new_protected:Npn \__luatufte_place_wide_legend:
  {
    \noindent\makebox[\linewidth]
      [\tl_if_empty:NTF \g__luatufte_float_side_tl
        {\l__luatufte_wide_edge_tl}
        {\str_if_eq:VnTF \g__luatufte_float_side_tl {r}{r}{l}}]
      {\raisebox{-\g__luatufte_caption_offset_dim}
        {\box_use:N \g__luatufte_caption_box}}\par
  }
\tl_new:N \l__luatufte_wide_edge_tl
\cs_new_protected:Npn \__luatufte_end_wide:
  {
    \str_if_eq:VnT \l__luatufte_wide_order_tl {alignment}
      {
        \par\vbox_set_end:
        \__luatufte_outer:nn
          {\tl_set:Nn \l__luatufte_wide_edge_tl {r}}
          {\tl_set:Nn \l__luatufte_wide_edge_tl {l}}
        \box_if_empty:NTF \g__luatufte_caption_box
          {\box_use:N \l__luatufte_object_box}
          {\str_if_eq:VnTF \g__luatufte_float_align_tl {b}
             {\__luatufte_place_wide_legend: \smallskip
              \box_use:N \l__luatufte_object_box}
             {\box_use:N \l__luatufte_object_box \smallskip
              \__luatufte_place_wide_legend:}}
      }
    \end{wideblock}
  }
\clist_map_inline:nn {figure,table}
  {
    \cs_new_eq:cc {__luatufte_#1_start:}{#1}
    \cs_new_eq:cc {__luatufte_#1_end:}{end#1}
    \cs_new_eq:cc {__luatufte_#1_double:}{#1*}
    \cs_new_eq:cc {__luatufte_#1_enddouble:}{end#1*}
    \RenewDocumentEnvironment{#1}{o}
      {
        \IfNoValueTF{##1}{\use:c {__luatufte_#1_start:}}
          {\use:c {__luatufte_#1_start:}[##1]}
        \str_if_eq:VnTF \l__luatufte_floats_tl {outer}
          {
            \str_if_eq:nnT {##1}{H}
              {\cs_if_exist:NT \float@endH
                 {\cs_set_protected:cpn {end#1}
                    {\__luatufte_float_end: \float@endH}}}
            \__luatufte_float_begin:
          }
          {\__luatufte_caption_syntax: \captionsetup{box=luatufteflow}}
      }
      { \str_if_eq:VnT \l__luatufte_floats_tl {outer}
          {\__luatufte_float_end:}
        \use:c {__luatufte_#1_end:} }
    \RenewDocumentEnvironment{#1*}{O{tbp}}
      { \if@twocolumn \use:c {__luatufte_#1_double:}[##1]
        \else \use:c {__luatufte_#1_start:}[##1]
          \cs_set_eq:Nc \__luatufte_close_wide: {__luatufte_#1_end:}
          \str_if_eq:nnT {##1}{H}
            {\cs_if_exist:NT \float@endH
               {\cs_set_eq:NN \__luatufte_close_wide: \float@endH}}
          \__luatufte_start_wide:n {##1}\fi }
      { \if@twocolumn \use:c {__luatufte_#1_enddouble:}
        \else \__luatufte_end_wide: \__luatufte_close_wide:\fi }
  }
\cs_new_protected:Npn \__luatufte_styled_row:n #1
  {
    \vbox_set:Nn \l__luatufte_object_box
      {
        \use:c {fs@#1}
        \@fs@pre \vbox_unpack_drop:N \@currbox \@fs@post
      }
    \vbox_unpack_drop:N \@floatcapt
    \box_clear:N \@currbox
    \noindent\__luatufte_outer:nn
      {\__luatufte_float_row:n {r}}{\__luatufte_float_row:n {v}}\par
  }
\AddToHook{package/float/after}
  {
    \clist_map_inline:nn {plain,plaintop,ruled,boxed}
      {
        \DeclareCaptionStyle{tufte#1}
          {box=luatufteouter,width=\marginparwidth,font=footnotesize,
           justification=luatufte,singlelinecheck=false,skip=0pt}
        \cs_new_protected:cpn {fs@tufte#1}
          {
            \use:c {fs@#1}
            \__luatufte_reset_float:
            \cs_set_protected:Npn \@fs@pre {\__luatufte_styled_row:n {#1}}
            \cs_set_eq:NN \@fs@mid \prg_do_nothing:
            \cs_set_eq:NN \@fs@post \prg_do_nothing:
          }
      }
  }
\AddToHook{package/algorithm/after}
  {
    \str_if_eq:VnT \l__luatufte_floats_tl {outer}
      {
        \cs_set_eq:NN \__luatufte_previous_style: \float@style
        \floatstyle{tufte\ALG@floatstyle}
        \restylefloat{algorithm}
        \cs_set_eq:NN \float@style \__luatufte_previous_style:
      }
    \NewCommandCopy \__luatufte_list_algorithms: \listofalgorithms
    \RenewDocumentCommand \listofalgorithms {}
      {\group_begin:
         \int_set:Nn \c@tocdepth {\int_max:nn {1}{\c@tocdepth}}
         \__luatufte_list_algorithms:
       \group_end:}
  }
\ExplSyntaxOff
\endinput
%%
%% End of file `luatufte.cls'.
