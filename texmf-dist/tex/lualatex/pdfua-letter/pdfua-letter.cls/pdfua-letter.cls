%%
%% This is file `pdfua-letter.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% pdfua-letter.dtx  (with options: `class')
%% 
%% This is a generated file.  Do not edit it: edit src/pdfua-letter.dtx and run
%% `make generate'.
%% 
%% Copyright (C) 2026 Erik Nijenhuis
%% 
%% This file may be distributed and/or modified under the conditions of the
%% LaTeX Project Public License, either version 1.3c of this license or (at
%% your option) any later version.  The latest version of this license is in
%% https://www.latex-project.org/lppl.txt
%% 
\NeedsTeXFormat{LaTeX2e}[2026-06-01]
\ProvidesClass{pdfua-letter}
  [2026/12/15 v0.2.0 A letter class targeting PDF/UA-2]
\RequirePackage{iftex}
\RequireLuaTeX
\newif\ifua@strict     \ua@stricttrue
\newif\ifua@window      \ua@windowtrue
\newif\ifua@windowright \ua@windowrightfalse
\newif\ifua@foldmarks  \ua@foldmarksfalse
\newif\ifua@returnrule \ua@returnruletrue
\newif\ifua@caps       \ua@capstrue
\newif\ifua@layout     \ua@layoutfalse
\newif\ifua@headcenter \ua@headcenterfalse
\newif\ifua@asidebelow  \ua@asidebelowfalse
\newif\ifua@asideshrink \ua@asideshrinktrue
\newif\ifua@foldsafe    \ua@foldsafetrue

\DeclareKeys[pdfua-letter]
  {
    strict     .if = ua@strict,
    window     .code = {\ua@setwindow{#1}},
    window     .default:n = left,
    foldmarks  .code = {\ua@setfoldmarks{#1}},
    foldmarks  .default:n = true,
    returnrule .if = ua@returnrule,
    caps       .if = ua@caps,
    foldsafe   .if = ua@foldsafe,
    proof      .if = ua@layout,
    topmatter  .code = {\ua@settopmatter{#1}},
    topmatter  .default:n = left,
    strict     .pass-to-packages = false,
    window     .pass-to-packages = false,
    foldmarks  .pass-to-packages = false,
    returnrule .pass-to-packages = false,
    caps       .pass-to-packages = false,
    foldsafe   .pass-to-packages = false,
    proof      .pass-to-packages = false,
    topmatter  .pass-to-packages = false,
  }
\ExplSyntaxOn
\cs_new_protected:Npn \ua_set_window:n #1
  {
    \str_case:nnF {#1}
      {
        {false} { \ua@windowfalse \ua@windowrightfalse }
        {none}  { \ua@windowfalse \ua@windowrightfalse }
        {true}  { \ua@windowtrue  \ua@windowrightfalse }
        {left}  { \ua@windowtrue  \ua@windowrightfalse }
        {right} { \ua@windowtrue  \ua@windowrighttrue  }
      }
      {
        \ClassError{pdfua-letter}
          { Unknown~window~value~`#1' }
          { Use~left,~right~or~false.~The~window~is~the~one~in~the
            \MessageBreak envelope,~so~this~is~which~side~of~the~page~the
            \MessageBreak address~field~is~set~on. }
      }
  }
\cs_new_eq:NN \ua@setwindow \ua_set_window:n
\cs_new_protected:Npn \ua_set_topmatter:n #1
  {
    \str_case:nnF {#1}
      {
        {left}   { \ua@headcenterfalse }
        {center} { \ua@headcentertrue  }
        {centre} { \ua@headcentertrue  }
      }
      {
        \ClassError{pdfua-letter}
          { Unknown~topmatter~value~`#1' }
          { Use~left~or~center. }
      }
  }
\cs_new_eq:NN \ua@settopmatter \ua_set_topmatter:n
\ExplSyntaxOff
\newcommand\ua@foldmarklist{105mm,210mm}
\newcommand\ua@foldpreset{auto}
\ExplSyntaxOn
\cs_new_protected:Npn \ua_set_foldmarks:n #1
  {
    \str_case:nnF {#1}
      {
        {false}  { \ua@foldmarksfalse }
        {none}   { \ua@foldmarksfalse \gdef\ua@foldpreset{}
                   \gdef\ua@foldmarklist{} }
        {true}   { \ua@foldmarkstrue \gdef\ua@foldpreset{auto} }
        {din}    { \ua@foldmarkstrue \gdef\ua@foldpreset{din} }
        {thirds} { \ua@foldmarkstrue \gdef\ua@foldpreset{thirds} }
        {half}   { \ua@foldmarkstrue \gdef\ua@foldpreset{half} }
      }
      {
        \ClassError{pdfua-letter}
          { Unknown~foldmarks~value~`#1' }
          { Use~din,~thirds,~half~or~false,~or~give~the~distances~from~the
            \MessageBreak top~edge~with~
            \string\pdfualetterfoldmarks{99mm,198mm}. }
      }
  }
\cs_new_eq:NN \ua@setfoldmarks \ua_set_foldmarks:n
\ExplSyntaxOff
\newcommand\pdfualetterfoldmarks[1]{%
  \ua@foldmarkstrue\gdef\ua@foldpreset{}\gdef\ua@foldmarklist{#1}}
\DeclareUnknownKeyHandler[pdfua-letter]
  {\PassOptionsToClass{\CurrentOption}{article}}
\PassOptionsToClass{a4paper}{article}
\PassOptionsToClass{11pt}{article}
\ProcessKeyOptions[pdfua-letter]
\LoadClass{article}
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{fontspec}
\RequirePackage{lastpage}
\PassOptionsToPackage{hidelinks}{hyperref}
\RequirePackage{hyperref}
\ifua@layout\RequirePackage{xcolor}\fi
\newcommand\ua@metadataline{%
  \noexpand\DocumentMetadata\string{lang=en,pdfversion=2.0,%
  pdfstandard=ua-2,tagging=on\string}}
\ExplSyntaxOn
\cs_new:Npn \ua_mm:n #1
  { \fp_eval:n { round ( \dim_to_decimal_in_unit:nn {#1} {1mm} , 1 ) } mm }
\cs_new_eq:NN \ua@mm \ua_mm:n
\ExplSyntaxOff
\ExplSyntaxOn
\cs_new_protected:Npn \ua_resolve_folds:
  {
    \bool_set:Nn \l_tmpa_bool
      { \dim_compare_p:n { \dim_abs:n { \paperheight - 297mm } < 0.5mm } }
    \exp_args:No \str_if_eq:nnT { \ua@foldpreset } { auto }
      {
        \bool_if:NTF \l_tmpa_bool
          { \gdef \ua@foldpreset { din } }
          { \gdef \ua@foldpreset { thirds } }
      }
    \exp_args:No \str_case:nn { \ua@foldpreset }
      {
        { din }
          {
            \gdef \ua@foldmarklist { 105mm,210mm }
            \bool_if:NF \l_tmpa_bool
              {
                \ClassWarning{pdfua-letter}
                  { foldmarks=din~puts~the~creases~at~105~and
                    \MessageBreak 210mm,~which~DIN~5008~gives~for~A4.
                    \MessageBreak This~paper~is~\ua@mm\paperheight\space tall:
                    \MessageBreak use~foldmarks=thirds,~or~give~the
                    \MessageBreak distances~with~
                    \string\pdfualetterfoldmarks }
              }
          }
        { thirds }
          {
            \xdef \ua@foldmarklist
              { \ua@mm { \paperheight / 3 } , \ua@mm { \paperheight * 2 / 3 } }
          }
        { half }
          { \xdef \ua@foldmarklist { \ua@mm { \paperheight / 2 } } }
      }
    \xdef \ua@punchmark { \ua@mm { \paperheight / 2 } }
  }
\cs_new_eq:NN \ua@resolvefolds \ua_resolve_folds:
\ExplSyntaxOff
\ua@resolvefolds
\newcommand\ua@require[2]{%
  \ifua@strict
    \ClassError{pdfua-letter}{#1}{#2}%
  \else
    \ClassWarning{pdfua-letter}{#1\MessageBreak#2}%
  \fi}
\IfDocumentMetadataTF{}{%
  \ua@require
    {No \string\DocumentMetadata\space was given}
    {A PDF/UA-2 letter needs this as the first line of the file:
     \MessageBreak\ua@metadataline}}

\newif\ifua@tagging
\ExplSyntaxOn
\tl_if_eq:eeT { \GetDocumentProperty{document/tagging} } { active }
  { \ua@taggingtrue }
\tl_if_eq:eeF { \GetDocumentProperty{document/tagging} } { active }
  {
    \ua@require
      { Tagging~is~not~active }
      { Add~tagging=on~to~\string\DocumentMetadata.
        \MessageBreak Without~it~the~PDF~has~no~structure~tree~at~all. }
  }
\tl_if_empty:eT { \GetDocumentProperty{document/pdfstandard-UA} }
  {
    \ua@require
      { No~PDF/UA~standard~is~declared }
      { Add~pdfstandard=ua-2~to~\string\DocumentMetadata.
        \MessageBreak The~structure~tree~is~built~either~way,~but~nothing
        \MessageBreak in~the~file~claims~it~conforms. }
  }
\tl_if_empty:eT { \GetDocumentProperty{document/lang} }
  {
    \ua@require
      { No~document~language~is~declared }
      { Add~lang=<tag>~to~\string\DocumentMetadata,~e.g.~lang=en~or~lang=nl.
        \MessageBreak ISO~14289-2~clause~8.10.1~requires~it. }
  }
\ExplSyntaxOff
\ExplSyntaxOn
\IfDocumentMetadataTF
  {
    \pdfmeta_standard_verify:nF { only_pdfa_embed_content }
      {
        \@ifpackagelater { tagpdf } { 2026/11/15 } { }
          {
            \ua@require
              { This~tagpdf~embeds~files~PDF/A~forbids }
              { The~declared~PDF/A~standard~fails~on~the~CSS~style~hints
                \MessageBreak an~older~tagpdf~attaches.~Update~TeX~Live
                \MessageBreak (tagpdf~2026-11-15~or~later). }
          }
      }
  }
  { }
\ExplSyntaxOff
\providecommand\tagstructbegin[1]{}
\providecommand\tagstructend{}
\providecommand\tagmcbegin[1]{}
\providecommand\tagmcend{}
\providecommand\tagpdfparaOn{}
\providecommand\tagpdfparaOff{}
\providecommand\tagpdfsetup[1]{}
\tagpdfsetup{newattribute=%
  {pdfualetter-desc-list}{/O /List /ListNumbering /Description}}
\AddToHook{begindocument/before}{%
  \@ifundefined{AssignStructureRole}{}{%
    \AssignStructureRole{sec/1/title}{H2}%
    \AssignStructureRole{sec/2/title}{H3}%
    \AssignStructureRole{sec/3/title}{H4}%
    \AssignStructureRole{sec/4/title}{H5}%
    \AssignStructureRole{sec/5/title}{H6}}}
\DeclareKeys[pdfua-letter/labels]
  {
    subject .store = \ua@lbl@subject,
    yourref .store = \ua@lbl@yourref,
    ourref  .store = \ua@lbl@ourref,
    encl    .store = \ua@lbl@encl,
    cc      .store = \ua@lbl@cc,
    ps      .store = \ua@lbl@ps,
    page    .store = \ua@lbl@page,
    pageof  .store = \ua@lbl@pageof,
    return  .store = \ua@lbl@return,
  }
\newcommand\pdfualetterlabels[1]{\SetKeys[pdfua-letter/labels]{#1}}
\pdfualetterlabels{
  subject = Subject,
  yourref = Your reference,
  ourref  = Our reference,
  encl    = Encl.,
  cc      = Cc,
  ps      = P.S.,
  page    = Page,
  pageof  = of,
  return  = Return address,
}
\newlength\pdfualetterwindowtop   \setlength\pdfualetterwindowtop{45mm}
\newlength\pdfualetteraddresswidth \setlength\pdfualetteraddresswidth{85mm}
\newlength\pdfualetterwindowwidth  \setlength\pdfualetterwindowwidth{90mm}
\newlength\pdfualetterwindowheight \setlength\pdfualetterwindowheight{45mm}
\newlength\pdfualetterrulesep      \setlength\pdfualetterrulesep{0.5mm}
\newlength\pdfualetterreturnsep    \setlength\pdfualetterreturnsep{3mm}
\newlength\pdfualetterrulewidth    \setlength\pdfualetterrulewidth{0.4pt}
\newlength\pdfualetterheadrulesep   \setlength\pdfualetterheadrulesep{1mm}
\newlength\pdfualetterheadrulewidth \setlength\pdfualetterheadrulewidth{0.4pt}
\newlength\pdfualetterlayoutrule   \setlength\pdfualetterlayoutrule{0.2pt}
\newcommand\pdfualetterlayoutwindowcolor{blue!55}
\newcommand\pdfualetterlayoutfieldcolor{red!60}
\newcommand\pdfualetterlayoutheadcolor{green!45!black}
\newcommand\pdfualetterlayoutasidecolor{orange!85!black}
\newcommand\pdfualetterlayoutframecolor{black!45}
\newcommand\pdfualetterlayoutpagecolor{black!22}
\newcommand\pdfualetterlayoutrulercolor{black!75}
\newcommand\pdfualetteraddressfont{\sffamily}
\newcommand\pdfualetterreturnfont{\footnotesize}
\newcommand\pdfualetterrecipientfont{\small}
\newcommand\pdfualetterasidealign{\raggedright}
\newlength\pdfualettersignaturegap \setlength\pdfualettersignaturegap{15mm}
\newlength\pdfualetterlabelwidth   \setlength\pdfualetterlabelwidth{28mm}

\newlength\pdfualetterkixbarwidth \setlength\pdfualetterkixbarwidth{0.505mm}
\newlength\pdfualetterkixtracker  \setlength\pdfualetterkixtracker{1.27mm}
\newlength\pdfualetterkixreach    \setlength\pdfualetterkixreach{3.15mm}
\newlength\pdfualetterkixgap      \setlength\pdfualetterkixgap{5pt plus 1fil}
\newlength\pdfualetterfieldfill  \setlength\pdfualetterfieldfill{0pt plus 1fill}

\geometry{left=25mm,right=20mm,top=20mm,bottom=25mm,
          headheight=14pt,headsep=8mm,footskip=12mm}

\setlength\parindent{0pt}
\setlength\parskip{\medskipamount}
\newcommand\ua@sendername{}
\newcommand\ua@senderaddress{}
\newcommand\ua@sendercontact{}
\newif\ifua@haslogo
\newcommand\ua@logo{}
\newcommand\ua@logoalt{}
\newcommand\ua@returnaddress{}
\newcommand\ua@kix{}
\newcommand\ua@recipient{}
\newcommand\ua@place{}
\newcommand\ua@subject{}
\newcommand\ua@yourref{}
\newcommand\ua@ourref{}
\newcommand\ua@signature{}
\newcommand\ua@signaturegraphic{}

\newcommand\sendername[1]{\renewcommand\ua@sendername{#1}}
\newcommand\senderaddress[1]{\renewcommand\ua@senderaddress{#1}}
\newcommand\sendercontact[1]{\renewcommand\ua@sendercontact{#1}}
\newcommand\pdfualetterlogo[2][]{%
  \def\ua@logoalt{#1}%
  \ifx\ua@logoalt\@empty
    \ua@require
      {\string\pdfualetterlogo\space has no alternative text}%
      {Write \string\pdfualetterlogo[Example Works logo]{#2}.
       \MessageBreak ISO 14289-2 clause 8.5 requires /Alt on a Figure,
       \MessageBreak and a logo is the first thing in the reading order.}%
  \fi
  \renewcommand\ua@logo{#2}\ua@haslogotrue}
\newcommand\returnaddress[1]{\renewcommand\ua@returnaddress{#1}}
\newcommand\kixcode[1]{\renewcommand\ua@kix{#1}}
\newcommand\recipient[1]{\renewcommand\ua@recipient{#1}}
\newcommand\place[1]{\renewcommand\ua@place{#1}}
\newcommand\subject[1]{\renewcommand\ua@subject{#1}}
\newcommand\yourref[1]{\renewcommand\ua@yourref{#1}}
\newcommand\ourref[1]{\renewcommand\ua@ourref{#1}}
\newcommand\signature[1]{\renewcommand\ua@signature{#1}}
\newcommand\signaturegraphic[2][]{%
  \def\ua@sigalt{#1}%
  \ifx\ua@sigalt\@empty
    \ua@require
      {\string\signaturegraphic\space has no alternative text}%
      {Write \string\signaturegraphic[A scanned signature]{#2}.
       \MessageBreak ISO 14289-2 clause 8.5 requires /Alt on a Figure.}%
  \fi
  \renewcommand\ua@signaturegraphic{{#1}{#2}}}
\newcommand\ua@doctitle{}
\RenewDocumentCommand\title{m}{\renewcommand\ua@doctitle{#1}}

\AddToHook{begindocument/before}{%
  \ifx\ua@doctitle\@empty
    \ifx\ua@subject\@empty
      \ua@require
        {The document has no title}%
        {Set \string\subject{...} or \string\title{...}.
         \MessageBreak ISO 14289-2 clause 8.11.1 requires a dc:title
         \MessageBreak in the XMP metadata, and a validator fails
         \MessageBreak on rule 8.11.1-1 without it.}%
    \else
      \let\ua@doctitle\ua@subject
    \fi
  \fi
  \hypersetup{pdftitle={\ua@doctitle}}}
\newcommand\ua@flat[3][]{%
  \par\tagpdfparaOff
  \tagstructbegin{tag=#2,#1}\tagmcbegin{}%
  \noindent#3%
  \tagmcend\tagstructend
  \par\tagpdfparaOn}
\newcommand\ua@block[3][]{%
  \par\tagstructbegin{tag=#2,#1}%
  \begingroup#3\par\endgroup
  \tagstructend\par}
\ExplSyntaxOn
\cs_generate_variant:Nn \seq_set_split:Nnn { Nno }
\cs_new_protected:Npn \ua_lines:Nn #1#2 % #1 capitals?, #2 lines
  {
    \group_begin:
      \dim_zero:N \parskip \dim_zero:N \parindent
      \seq_set_split:Nno \l__ua_lines_seq { \\ } {#2}
      \seq_map_inline:Nn \l__ua_lines_seq
        { \__ua_line:Nn #1 {##1} }
    \group_end:
  }
\dim_new:N \g__ua_widest_dim
\cs_new_protected:Npn \ua_widest_reset: { \dim_gzero:N \g__ua_widest_dim }
\tl_new:N \l__ua_widest_line_tl
\cs_new_protected:Npn \__ua_widest_strip:w [#1] #2 \q_stop
  { \tl_set:Nn \l__ua_widest_line_tl {#2} }
\cs_new_protected:Npn \ua_widest:nn #1#2
  {
    \seq_set_split:Nno \l__ua_lines_seq { \\ } {#2}
    \seq_map_inline:Nn \l__ua_lines_seq
      {
        \tl_set:Nn \l__ua_widest_line_tl {##1}
        \tl_if_head_eq_charcode:nNT {##1} [
          {
            \exp_after:wN \__ua_widest_strip:w
              \l__ua_widest_line_tl \q_stop
          }
        \tl_if_empty:NF \l__ua_widest_line_tl
          {
            \hbox_set:Nn \l_tmpa_box { #1 \l__ua_widest_line_tl }
            \dim_compare:nNnT { \box_wd:N \l_tmpa_box } > \g__ua_widest_dim
              { \dim_gset:Nn \g__ua_widest_dim { \box_wd:N \l_tmpa_box } }
          }
      }
  }
\cs_new_eq:NN \ua@widestreset \ua_widest_reset:
\cs_new_eq:NN \ua@widest      \ua_widest:nn
\cs_new_eq:NN \ua@widest@dim  \g__ua_widest_dim
\cs_new_protected:Npn \__ua_line:Nn #1#2
  {
    \tl_if_head_eq_charcode:nNTF {#2} [
      { \__ua_line_skip:Nw #1 #2 \q_stop }
      { \__ua_line_set:Nn #1 {#2} }
  }
\cs_new_protected:Npn \__ua_line_skip:Nw #1 [#2] #3 \q_stop
  { \par \vskip #2\relax \nointerlineskip \__ua_line_set:Nn #1 {#3} }
\cs_new_protected:Npn \__ua_line_set:Nn #1#2
  {
    \tl_if_blank:nF {#2}
      {
        \bool_if:NTF #1
          { \ua@flat[actualtext={#2}]{P}{\MakeUppercase{#2}} }
          { \ua@flat{P}{#2} }
      }
  }
\cs_new_protected:Npn \ua_lines_plain:n #1 { \ua_lines:Nn \c_false_bool {#1} }
\cs_new_protected:Npn \ua_lines_caps:n  #1 { \ua_lines:Nn \c_true_bool  {#1} }
\cs_new_eq:NN \ua@lines     \ua_lines_plain:n
\cs_new_eq:NN \ua@linescaps \ua_lines_caps:n
\ExplSyntaxOff
\ExplSyntaxOn
\cs_new_protected:Npn \ua_item:nn #1#2 % #1 label (may be empty), #2 body
  {
    \par \tagpdfparaOff
    \tagstructbegin{tag=LI}
    \hangindent \pdfualetterlabelwidth \hangafter \c_one_int \noindent
    \tl_if_blank:nTF {#1}
      { \hbox_to_wd:nn { \pdfualetterlabelwidth } { } }
      {
        \tagstructbegin{tag=Lbl}\tagmcbegin{}
        \hbox_to_wd:nn { \pdfualetterlabelwidth } { #1 \hfil }
        \tagmcend \tagstructend
      }
    \tagstructbegin{tag=LBody}\tagmcbegin{}
    #2
    \tagmcend \tagstructend
    \tagstructend
    \par \tagpdfparaOn
  }
\cs_new_eq:NN \ua@item \ua_item:nn
\seq_new:N \l__ua_lines_seq
\bool_new:N \l__ua_first_bool
\cs_new_protected:Npn \ua_labelled_list:nnn #1#2#3 % title, label, lines
  {
    \par
    \tagstructbegin{tag=L,attribute-class=pdfualetter-desc-list,title={#1}}
    \group_begin:
      \dim_zero:N \parskip \dim_zero:N \parindent \raggedright
      \seq_set_split:Nnn \l__ua_lines_seq { \\ } {#3}
      \bool_set_true:N \l__ua_first_bool
      \seq_map_inline:Nn \l__ua_lines_seq
        {
          \tl_if_blank:nF {##1}
            {
              \bool_if:NTF \l__ua_first_bool
                {
                  \ua_item:nn {#2} {##1}
                  \bool_set_false:N \l__ua_first_bool
                }
                { \ua_item:nn {} {##1} }
            }
        }
    \group_end:
    \par \tagstructend
  }
\cs_new_eq:NN \ua@labelledlist \ua_labelled_list:nnn
\ExplSyntaxOff
\ExplSyntaxOn
\prop_new:N \g__ua_kix_prop
\prop_gset_from_keyval:Nn \g__ua_kix_prop
  {
    0 = ssll, 1 = sdul, 2 = sdlu, 3 = dsul, 4 = dslu, 5 = dduu,
    6 = sudl, 7 = slsl, 8 = sldu, 9 = dusl,
    A = dudu, B = dlsu, C = suld, D = slud, E = slls, F = duud,
    G = duls, H = dlus, I = usdl, J = udsl, K = uddu, L = lssl,
    M = lsdu, N = ldsu, O = usld, P = udud, Q = udls, R = lsud,
    S = lsls, T = ldus, U = uudd, V = ulsd, W = ulds, X = lusd,
    Y = luds, Z = llss,
  }
\tl_new:N \g__ua_kix_pattern_tl
\tl_new:N \l__ua_kix_tmp_tl

\cs_new_protected:Npn \__ua_kix_bar:n #1
  {
    \str_case:nn {#1}
      {
        {s} { \rule{\pdfualetterkixbarwidth}{\pdfualetterkixtracker} }
        {u} { \rule{\pdfualetterkixbarwidth}{\pdfualetterkixreach} }
        {d} { \rule[\dimexpr\pdfualetterkixtracker-\pdfualetterkixreach\relax]
                   {\pdfualetterkixbarwidth}{\pdfualetterkixreach} }
        {l} { \rule[\dimexpr\pdfualetterkixtracker-\pdfualetterkixreach\relax]
                   {\pdfualetterkixbarwidth}
                   {\dimexpr2\pdfualetterkixreach-\pdfualetterkixtracker\relax} }
      }
    \kern\pdfualetterkixbarwidth
  }
\cs_new_protected:Npn \__ua_kix_bars:n #1
  { \str_map_function:nN {#1} \__ua_kix_bar:n }
\cs_new_protected:Npn \__ua_kix_char:n #1
  {
    \prop_get:NnNTF \g__ua_kix_prop {#1} \l__ua_kix_tmp_tl
      {
        \tl_gput_right:NV \g__ua_kix_pattern_tl \l__ua_kix_tmp_tl
        \exp_args:NV \__ua_kix_bars:n \l__ua_kix_tmp_tl
      }
      {
        \ClassError{pdfua-letter}
          { The~KIX~code~contains~`#1' }
          { A~KIX~code~is~digits~and~capital~letters~only:~the~postcode
            \MessageBreak without~its~space,~the~house~number,~and~any
            \MessageBreak addition~separated~by~X.~For~example
            \MessageBreak \string\kixcode{6525AJ127XE2X08}. }
      }
  }
\cs_new_protected:Npn \ua_kix:n #1
  {
    \tl_gclear:N \g__ua_kix_pattern_tl
    \dim_compare:nNnT
      { \int_eval:n { 8 * \str_count:n {#1} } \pdfualetterkixbarwidth }
      > { \pdfualetteraddresswidth }
      {
        \ClassWarning{pdfua-letter}
          { The~KIX~code~is~\ua@mm { \int_eval:n { 8 * \str_count:n {#1} }
              \pdfualetterkixbarwidth } ~wide,~more~than
            \MessageBreak \string\pdfualetteraddresswidth\space at~
              \ua@mm\pdfualetteraddresswidth,~so~it~reaches
            \MessageBreak past~the~edge~of~the~window~and~will~not~scan }
      }
    \str_map_function:nN {#1} \__ua_kix_char:n
  }
\cs_generate_variant:Nn \str_uppercase:n { e }
\cs_new_protected:Npn \ua_kix_draw:
  { \exp_args:Ne \ua_kix:n { \str_uppercase:e { \ua@kix } } }
\cs_new_eq:NN \ua@kixdraw \ua_kix_draw:
\ExplSyntaxOff
\newcommand\ua@kixblock{%
  \ifx\ua@kix\@empty\else
    \par\nointerlineskip\vskip\pdfualetterkixgap
    \tagpdfparaOff
    \noindent\tagmcbegin{artifact=page}%
      \ua@kixdraw
    \tagmcend
    \par\tagpdfparaOn
  \fi}
\newcommand\ua@artifact[2][pagination]{%
  \tagpdfparaOff\tagmcbegin{artifact=#1}#2\tagmcend\tagpdfparaOn}

\newcommand\ps@pdfualetter{%
  \renewcommand\@oddhead{%
    \ifnum\value{page}>\@ne
      \ua@artifact{\small\ua@subject\hfill
        \ua@lbl@page\ \thepage\ \ua@lbl@pageof\ \pageref{LastPage}%
        \llap{\raisebox{-\pdfualetterheadrulesep}[\z@][\z@]{%
          \rule{\textwidth}{\pdfualetterheadrulewidth}}}}%
    \fi}%
  \let\@evenhead\@oddhead
  \renewcommand\@oddfoot{}%
  \let\@evenfoot\@oddfoot}
\pagestyle{pdfualetter}
\AddToHook{shipout/background}{%
  \ifnum\value{page}=\@ne
    \ifua@foldmarks
      \@for\ua@mark:=\ua@foldmarklist\do{%
        \put(5mm,-\ua@mark){\ua@artifact[page]{\rule{4mm}{0.4pt}}}}%
      \put(5mm,-\ua@punchmark){\ua@artifact[page]{\rule{6mm}{0.4pt}}}%
    \fi
    \ifua@layout \ua@layoutproof \fi
  \fi}
\newlength\pdfualetterwindowinset \setlength\pdfualetterwindowinset{2mm}
\newlength\pdfualetterheadroom    \setlength\pdfualetterheadroom{20mm}
\ExplSyntaxOn
\dim_new:N \l__ua_env_height_dim
\dim_new:N \l__ua_env_wintop_dim
\dim_new:N \l__ua_env_winheight_dim
\dim_new:N \l__ua_env_winwidth_dim
\dim_new:N \l__ua_env_panel_dim
\dim_new:N \l__ua_env_width_dim
\dim_new:N \l__ua_env_winedge_dim
\bool_new:N \l__ua_env_haveedge_bool
\dim_new:N \l__ua_env_slack_dim
\bool_new:N \l__ua_env_haveslack_bool
\dim_new:N \l__ua_env_sideslack_dim
\bool_new:N \l__ua_env_havesideslack_bool
\bool_new:N \l__ua_env_seatbottom_bool
\bool_set_true:N \l__ua_env_seatbottom_bool
\bool_new:N \l__ua_env_frombottom_bool
\clist_new:N \l__ua_env_folds_clist

\keys_define:nn { pdfua-letter / envelope }
  {
    height        .dim_set:N = \l__ua_env_height_dim,
    window-height .dim_set:N = \l__ua_env_winheight_dim,
    window-width  .dim_set:N = \l__ua_env_winwidth_dim,
    width         .dim_set:N = \l__ua_env_width_dim,
    window-edge   .code:n    =
      {
        \dim_set:Nn \l__ua_env_winedge_dim {#1}
        \bool_set_true:N \l__ua_env_haveedge_bool
      },
    slack         .code:n    =
      {
        \dim_set:Nn \l__ua_env_slack_dim {#1}
        \bool_set_true:N \l__ua_env_haveslack_bool
      },
    side-slack    .code:n    =
      {
        \dim_set:Nn \l__ua_env_sideslack_dim {#1}
        \bool_set_true:N \l__ua_env_havesideslack_bool
      },
    window-top    .code:n    =
      {
        \dim_set:Nn \l__ua_env_wintop_dim {#1}
        \bool_set_false:N \l__ua_env_frombottom_bool
      },
    window-bottom .code:n    =
      {
        \dim_set:Nn \l__ua_env_wintop_dim {#1}
        \bool_set_true:N \l__ua_env_frombottom_bool
      },
    fold          .dim_set:N = \l__ua_env_panel_dim,
    seat          .choice:,
    seat / bottom .code:n    = { \bool_set_true:N  \l__ua_env_seatbottom_bool },
    seat / top    .code:n    = { \bool_set_false:N \l__ua_env_seatbottom_bool },
  }
\cs_new_protected:Npn \ua_envelope:n #1
  {
    \dim_zero:N \l__ua_env_panel_dim
    \dim_zero:N \l__ua_env_winwidth_dim
    \dim_zero:N \l__ua_env_width_dim
    \bool_set_false:N \l__ua_env_haveedge_bool
    \bool_set_false:N \l__ua_env_haveslack_bool
    \bool_set_false:N \l__ua_env_havesideslack_bool
    \keys_set:nn { pdfua-letter / envelope } {#1}
    \dim_compare:nNnT \l__ua_env_panel_dim = \c_zero_dim
      {
        \clist_set:No \l__ua_env_folds_clist { \ua@foldmarklist }
        \clist_if_empty:NTF \l__ua_env_folds_clist
          {
            \dim_set:Nn \l__ua_env_panel_dim { \paperheight }
            \ClassWarning{pdfua-letter}
              { No~fold~marks,~so~the~whole~sheet~is~taken~to~go~in~flat.
                \MessageBreak Set~foldmarks=din~(or~thirds,~or~half),~or~give
                \MessageBreak fold=<distance>~to~\string\pdfualetterenvelope. }
          }
          {
            \dim_set:Nn \l__ua_env_panel_dim
              { \clist_item:Nn \l__ua_env_folds_clist {1} }
          }
      }
    \bool_if:NT \l__ua_env_frombottom_bool
      {
        \dim_set:Nn \l__ua_env_wintop_dim
          { \l__ua_env_height_dim - \l__ua_env_wintop_dim
            - \l__ua_env_winheight_dim }
      }
    \dim_set:Nn \l_tmpa_dim { \l__ua_env_height_dim - \l__ua_env_panel_dim }
    \dim_compare:nNnT \l_tmpa_dim < \c_zero_dim
      {
        \ClassWarning{pdfua-letter}
          { The~folded~letter~is~\ua@mm{-\l_tmpa_dim}~taller~than~the
            \MessageBreak envelope.~Fold~it~smaller~or~post~it~in~a~bigger~one }
        \dim_zero:N \l_tmpa_dim
      }
    \bool_if:NF \l__ua_env_seatbottom_bool { \dim_zero:N \l_tmpa_dim }
    \bool_if:NT \l__ua_env_haveslack_bool
      {
        \bool_if:NT \l__ua_env_seatbottom_bool
          { \dim_sub:Nn \l_tmpa_dim { \l__ua_env_slack_dim } }
        \dim_sub:Nn \l__ua_env_winheight_dim { \l__ua_env_slack_dim }
      }
    \dim_set:Nn \l_tmpb_dim { \l__ua_env_wintop_dim - \l_tmpa_dim }
    \setlength \pdfualetterwindowheight { \l__ua_env_winheight_dim }
    \dim_compare:nNnT \l__ua_env_winwidth_dim > \c_zero_dim
      { \setlength \pdfualetterwindowwidth { \l__ua_env_winwidth_dim } }
    \setlength \pdfualetterwindowtop { \l_tmpb_dim }
    \ClassInfo{pdfua-letter}
      { The~envelope~window~shows~the~page~from~\ua@mm\l_tmpb_dim\space to~
        \ua@mm{\l_tmpb_dim+\l__ua_env_winheight_dim}.
        \MessageBreak \string\pdfualetterwindowtop\space set~to~
        \ua@mm\pdfualetterwindowtop }
    \dim_compare:nNnT { \l_tmpb_dim } < { \pdfualetterheadroom }
      {
        \ClassWarning{pdfua-letter}
          { The~window~works~out~at~\ua@mm\l_tmpb_dim\space down~the~page,
            \MessageBreak which~is~above~the~letterhead.~That~usually~means
            \MessageBreak the~window~was~measured~from~the~other~edge:~try
            \MessageBreak window-bottom~where~you~gave~window-top }
      }
    \bool_if:NTF \l__ua_env_haveedge_bool
      { \__ua_envelope_across: }
      {
        \bool_lazy_or:nnT
          { \dim_compare_p:nNn \l__ua_env_width_dim > \c_zero_dim }
          { \l__ua_env_havesideslack_bool }
          {
            \ClassWarning{pdfua-letter}
              { width~and~side-slack~need~window-edge~too:
                \MessageBreak they~say~how~far~the~letter~slides,
                \MessageBreak not~where~the~window~is.~Nothing~is
                \MessageBreak moved~across~the~page }
          }
      }
  }
\cs_new_protected:Npn \__ua_envelope_across:
  {
    \dim_zero:N \l_tmpa_dim
    \dim_compare:nNnT \l__ua_env_width_dim > \c_zero_dim
      {
        \dim_set:Nn \l_tmpa_dim { \l__ua_env_width_dim - \paperwidth }
        \dim_compare:nNnT \l_tmpa_dim < \c_zero_dim
          {
            \ClassWarning{pdfua-letter}
              { The~envelope~is~narrower~than~the~paper:~it~is
                \MessageBreak \ua@mm\l__ua_env_width_dim\space wide~and~the~paper
                \MessageBreak \ua@mm\paperwidth.~Fold~it~the~other~way }
            \dim_zero:N \l_tmpa_dim
          }
      }
    \bool_if:NTF \l__ua_env_havesideslack_bool
      { \dim_set_eq:NN \l_tmpb_dim \l__ua_env_sideslack_dim }
      { \dim_set_eq:NN \l_tmpb_dim \l_tmpa_dim }
    \dim_set:Nn \l__ua_env_winedge_dim
      { \l__ua_env_winedge_dim - ( \l_tmpa_dim - \l_tmpb_dim ) / 2 }
    \setlength \pdfualetterwindowwidth
      { \dimexpr \pdfualetterwindowwidth - \l_tmpb_dim \relax }
    \ClassInfo{pdfua-letter}
      { Across~the~page~the~window~shows~\ua@mm\pdfualetterwindowwidth
        \MessageBreak wherever~the~letter~lies,~from~\ua@mm\l__ua_env_winedge_dim
        \space from~the
        \MessageBreak paper's~\ifua@windowright right\else left\fi\space edge,
        \space with~\ua@mm\l_tmpb_dim\space of~play }
    \dim_set:Nn \l_tmpb_dim
      { \pdfualetterwindowwidth - 2 \pdfualetterwindowinset }
    \dim_compare:nNnT \l_tmpb_dim < \pdfualetteraddresswidth
      { \setlength \pdfualetteraddresswidth { \l_tmpb_dim } }
    \dim_set:Nn \l_tmpb_dim
      { \l__ua_env_winedge_dim + \pdfualetterwindowinset
        + ( \pdfualetterwindowwidth - 2 \pdfualetterwindowinset
            - \pdfualetteraddresswidth ) / 2 }
    \ifua@windowright
      \setlength \pdfualetterheaderright { \l_tmpb_dim }
    \else
      \setlength \pdfualetterheaderleft { \l_tmpb_dim }
    \fi
    \ClassInfo{pdfua-letter}
      { \string\pdfualetterheader\ifua@windowright right\else left\fi
        \space set~to~\ua@mm\l_tmpb_dim\space and
        \MessageBreak \string\pdfualetteraddresswidth\space to~
        \ua@mm\pdfualetteraddresswidth }
  }
\NewDocumentCommand \pdfualetterenvelope { m } { \ua_envelope:n {#1} }
\ExplSyntaxOff
\newdimen\ua@dimx
\newdimen\ua@dimy
\newdimen\ua@dimw
\newdimen\ua@dimt
\newdimen\ua@dimh
\newdimen\ua@dimv
\newcommand\ua@layoutrect[4]{% x, y of the top edge, width, height
  \put(#1,-\dimexpr#2+#4\relax)
    {\ua@artifact[page]{\fboxsep\z@\fboxrule\pdfualetterlayoutrule
       \fbox{\vbox to #4{\hbox to #3{}\vfil}}}}}
\newcommand\ua@layoutlabel[3]{% x, y, text
  \put(#1,-#2){\ua@artifact[page]{\sffamily\tiny #3}}}

\newcount\ua@tick
\newcount\ua@ticklast
\newcommand\ua@setticks[2]{% from, to
  \ua@tick=\numexpr\dimexpr#1\relax/\dimexpr1mm\relax\relax
  \ua@ticklast=\numexpr\dimexpr#2\relax/\dimexpr1mm\relax\relax
  \ifnum\ua@tick<\z@ \ua@tick=\z@ \fi}
\newcommand\ua@iftens[3]{% ten, five, other
  \ifnum\numexpr(\ua@tick/10)*10\relax=\ua@tick #1%
  \else\ifnum\numexpr(\ua@tick/5)*5\relax=\ua@tick #2%
  \else #3\fi\fi}
\newcommand\ua@rulerlabel{\sffamily\fontsize{5}{5}\selectfont
  \the\ua@tick}
\newcommand\ua@hruler[3]{% y, from, to
  \ua@setticks{#2}{#3}%
  \ifdim\ua@ticklast mm>\paperwidth
    \ua@ticklast=\numexpr\paperwidth/\dimexpr1mm\relax\relax
  \fi
  \@whilenum\ua@tick<\numexpr\ua@ticklast+1\relax\do{%
    \put(\ua@tick mm,-#1)
      {\ua@artifact[page]{\rule{0.1mm}{\ua@iftens{3mm}{2mm}{1.2mm}}}}%
    \ua@iftens
      {\put(\dimexpr\ua@tick mm+0.5mm\relax,-\dimexpr#1-1.5mm\relax)
         {\ua@artifact[page]{\ua@rulerlabel}}}{}{}%
    \advance\ua@tick\@ne}}
\newcommand\ua@vruler[3]{% x, from, to
  \ua@setticks{#2}{#3}%
  \@whilenum\ua@tick<\numexpr\ua@ticklast+1\relax\do{%
    \put(#1,-\ua@tick mm)
      {\ua@artifact[page]{\rule{\ua@iftens{3mm}{2mm}{1.2mm}}{0.1mm}}}%
    \ua@iftens
      {\put(\dimexpr#1+3.4mm\relax,-\dimexpr\ua@tick mm+0.6mm\relax)
         {\ua@artifact[page]{\ua@rulerlabel}}}{}{}%
    \advance\ua@tick\@ne}}
\newcommand\ua@rulers{%
  \color{\pdfualetterlayoutrulercolor}%
  \ua@hruler{\dimexpr\ua@dimy+\pdfualetterwindowheight/2\relax}
    {\dimexpr\ua@dimv-25mm\relax}{\dimexpr\ua@dimx-1mm\relax}%
  \ua@hruler{\dimexpr\ua@dimy+\pdfualetterwindowheight/2\relax}
    {\dimexpr\ua@dimx+\ua@fieldwidth\relax}
    {\dimexpr\ua@dimv+\pdfualetterwindowwidth+25mm\relax}%
  \ua@vruler{\dimexpr\ua@dimx+\ua@fieldwidth-8mm\relax}
    {\dimexpr\ua@dimy-10mm\relax}
    {\dimexpr\ua@dimy+\pdfualetterwindowheight+10mm\relax}}
\newcommand\ua@layoutproof{%
  \ua@dimx=\pdfualetterheaderleft                    % left edge of the header
  \ifua@windowright
    \advance\ua@dimx \dimexpr\pdfualetterheaderwidth-\ua@fieldwidth\relax
  \fi
  \ua@dimy=\pdfualetterwindowtop                     % top edge of the window
  % The window is centred on the field, which is the only horizontal relation
  % between the two that the class knows anything about.
  \ua@dimv=\dimexpr\ua@dimx-(\pdfualetterwindowwidth-\ua@fieldwidth)/2\relax
  \ifua@window
  \begingroup
    \color{\pdfualetterlayoutwindowcolor}%
    \ua@layoutrect{\ua@dimv}{\ua@dimy}
      {\pdfualetterwindowwidth}{\pdfualetterwindowheight}%
    \ua@layoutlabel{\ua@dimv}
      {\dimexpr\ua@dimy+\pdfualetterwindowheight+3.5mm\relax}
      {window \ua@mm\pdfualetterwindowwidth\ \texttimes
        \ua@mm\pdfualetterwindowheight}%
  \endgroup
  \begingroup\ua@rulers\endgroup
  \fi
  \ua@dimt=\pdfualetterheadertop
  \ua@dimh=\pdfualetterheaderleft
  \begingroup
    \color{\pdfualetterlayoutpagecolor}%
    \ua@layoutrect{\dimexpr1in+\oddsidemargin\relax}
      {\dimexpr1in+\voffset+\topmargin+\headheight+\headsep\relax}
      {\textwidth}{\textheight}%
    \ua@layoutlabel{\dimexpr1in+\oddsidemargin\relax}
      {\dimexpr1in+\voffset+\topmargin+\headheight+\headsep+\textheight
        +3.5mm\relax}
      {text block \ua@mm\textwidth\ \texttimes \ua@mm\textheight\ at
       \ua@mm{\dimexpr1in+\oddsidemargin\relax},
       \ua@mm{\dimexpr1in+\voffset+\topmargin+\headheight+\headsep\relax}}%
  \endgroup
  \begingroup
    \color{\pdfualetterlayoutframecolor}%
    \ua@layoutrect{\ua@dimh}{\ua@dimt}{\pdfualetterheaderwidth}
      {\dimexpr\ua@headerbottom-\ua@dimt\relax}%
    \ua@layoutlabel{\ua@dimh}
      {\dimexpr\ua@headerbottom+3.5mm\relax}
      {header \ua@mm\pdfualetterheaderwidth\ \texttimes
       \ua@mm{\dimexpr\ua@headerbottom-\ua@dimt\relax}}%
  \endgroup
  \begingroup
    \color{\pdfualetterlayoutheadcolor}%
    \ua@layoutrect{\ua@dimh}{\ua@dimt}{\ua@headwd}{\ua@headht}%
    \ua@layoutlabel{\ua@dimh}{\dimexpr\ua@dimt-1.2mm\relax}
      {topmatter \ua@mm\ua@headwd\ \texttimes \ua@mm\ua@headht}%
  \endgroup
  \begingroup
    \color{\pdfualetterlayoutasidecolor}%
    \ifua@windowright
      \ua@dimw=\ua@asidem
    \else
      \ua@dimw=\dimexpr\paperwidth-\ua@asidem-\ua@asidewd\relax
    \fi
    \ua@layoutrect{\ua@dimw}{\ua@asidetopy}{\ua@asidewd}{\ua@asideht}%
    \ua@layoutlabel{\ua@dimw}{\dimexpr\ua@asidetopy-1.2mm\relax}
      {aside \ua@mm\ua@asidewd\ \texttimes \ua@mm\ua@asideht}%
  \endgroup
  \begingroup
    \color{\pdfualetterlayoutfieldcolor}%
    \ua@layoutrect{\ua@dimx}{\ua@fieldtopy}{\ua@fieldwidth}{\ua@fieldbox}%
    \ua@layoutlabel{\ua@dimv}
      {\dimexpr\ua@dimy+\pdfualetterwindowheight+6.5mm\relax}
      {field \ua@mm\ua@fieldwidth\ \texttimes \ua@mm\ua@fieldbox\ in
       \ua@mm\ua@fieldroom\ of room, content \ua@mm\ua@fieldheight,
       \ua@mm{\dimexpr\ua@fieldbox-\ua@fieldheight\relax} spread,
       \ua@mm\pdfualetterwindowinset\ margin}%
    \ifua@window
    \ifua@windowright
      \put(\dimexpr\ua@dimx+\ua@fieldwidth\relax,-\pdfualetterwindowtop)
        {\ua@artifact[page]{\rule{\dimexpr\paperwidth-\ua@dimx-\ua@fieldwidth
           \relax}{\pdfualetterlayoutrule}}}%
      \ua@layoutlabel{\dimexpr\ua@dimx+\ua@fieldwidth+1.5mm\relax}
        {\dimexpr\pdfualetterwindowtop-1.2mm\relax}%
        {top \ua@mm\pdfualetterwindowtop}%
    \else
      \put(0pt,-\pdfualetterwindowtop)
        {\ua@artifact[page]{\rule{\ua@dimx}{\pdfualetterlayoutrule}}}%
      \ua@layoutlabel{1.5mm}{\dimexpr\pdfualetterwindowtop-1.2mm\relax}
        {window top \ua@mm\pdfualetterwindowtop}%
    \fi
    \fi
  \endgroup}
\newcommand\opening[1]{%
  \thispagestyle{pdfualetter}%
  \ua@headerframe
  \ua@letterhead
  \ua@buildfield
  \ua@placehead
  \ua@placefield
  \par\vspace{\baselineskip}%
  \ua@dateline
  \ua@refblock
  \ua@foldbreak
  \ua@subjectline
  \ua@flat[title={Salutation}]{P}{#1}%
  \par\medskip}
\newif\ifua@hashead
\newsavebox\ua@headbox
\newsavebox\ua@headleft
\newsavebox\ua@headright
\newcommand\ua@asideroom{%
  \dimexpr\paperwidth-\ua@asidem
          -\ifua@windowright\pdfualetterheaderright\else\pdfualetterheaderleft\fi
          -\pdfualetterwindowwidth-\pdfualetterheadgap\relax}
\newlength\pdfualetterasidewidth  \setlength\pdfualetterasidewidth{\maxdimen}
\newlength\pdfualetterheadgap     \setlength\pdfualetterheadgap{5mm}
\newlength\pdfualetterfoldclearance \setlength\pdfualetterfoldclearance{3mm}
\newlength\pdfualetterheaderleft   \setlength\pdfualetterheaderleft{25mm}
\newlength\pdfualetterheaderright  \setlength\pdfualetterheaderright{20mm}
\newlength\pdfualetterheadertop    \setlength\pdfualetterheadertop{20mm}
\newlength\pdfualetterasidemargin \setlength\pdfualetterasidemargin{\maxdimen}
\newdimen\ua@asidex
\newdimen\ua@asidem
\newlength\pdfualetterheaderwidth  \setlength\pdfualetterheaderwidth{\z@}
\newdimen\ua@headershift
\newlength\pdfualetterlogoheight  \setlength\pdfualetterlogoheight{15mm}
\newcommand\ua@letterhead{%
  \ua@hasheadfalse
  \ifx\ua@sendername\@empty\else\ua@hasheadtrue\fi
  \ifx\ua@senderaddress\@empty\else\ua@hasheadtrue\fi
  \ifx\ua@sendercontact\@empty\else\ua@hasheadtrue\fi
  \@tempdima=\pdfualetterasidewidth
  \ifdim\@tempdima=\maxdimen
    \@tempdima=\ua@asideroom
    \ua@asideshrinktrue
  \else
    \ua@asideshrinkfalse
    \ifdim\@tempdima>\ua@asideroom
      \ClassWarning{pdfua-letter}{%
        \string\pdfualetterasidewidth\space is \ua@mm\pdfualetterasidewidth,
        \MessageBreak more than the \ua@mm\ua@asideroom\space beside the
        \MessageBreak window. Honoured as given}%
    \fi
  \fi
  \ifua@haslogo\ua@hasheadtrue\fi
  \setbox\ua@headleft\vtop{%
    \ifua@headcenter
      \hsize\textwidth
    \else
      \ifua@windowright\hsize\@tempdima\else\hsize\pdfualetterwindowwidth\fi
    \fi
    \linewidth\hsize \parindent\z@ \ua@topalign
    \ifua@headcenter\centering\else\raggedright\fi
    \pdfualetteraddressfont
    \ifua@hashead
      \ifua@haslogo
        \ua@logoblock
      \else
        \ua@senderblock
      \fi
    \fi}%
  \ifua@asideshrink
    \ua@widestreset
    \ifua@haslogo
      \ua@widest{\pdfualetteraddressfont\bfseries}{\ua@sendername}%
      \ua@widest{\pdfualetteraddressfont}{\ua@senderaddress}%
    \fi
    \ua@widest{\pdfualetteraddressfont\small}{\ua@sendercontact}%
    \ifdim\ua@widest@dim<\@tempdima \@tempdima=\ua@widest@dim \fi
  \fi
  \setbox\ua@headright\vtop{%
    \hsize\@tempdima
    \linewidth\hsize \parindent\z@ \ua@topalign \pdfualetteraddressfont
    \pdfualetterasidealign
    \ifua@hashead
      \ifua@haslogo\ua@senderblock\fi
      \ifx\ua@sendercontact\@empty\else
        \ua@block[title={Sender contact}]{Aside}{%
          \small\ua@lines{\ua@sendercontact}}%
      \fi
    \fi}%
  \xdef\ua@headwd{\the\wd\ua@headleft}%
  \xdef\ua@headht{\the\dimexpr\ht\ua@headleft+\dp\ua@headleft\relax}%
  \xdef\ua@asidewd{\the\wd\ua@headright}%
  \xdef\ua@asideht{\the\dimexpr\ht\ua@headright+\dp\ua@headright\relax}}

\newcommand\ua@topalign{\hrule height\z@\relax\prevdepth\maxdimen}
\newcommand\ua@senderblock{%
  \ua@block[title={Sender}]{Div}{%
    \ifx\ua@sendername\@empty\else
      \ua@flat{P}{\textbf{\ua@sendername}}%
    \fi
    \ifx\ua@senderaddress\@empty\else
      \ua@lines{\ua@senderaddress}%
    \fi}}

\newcommand\ua@logoblock{%
  \par\tagpdfparaOff
  \noindent\expandafter\ua@logoinc\expandafter{\ua@logoalt}%
  \par\tagpdfparaOn}
\newcommand\ua@logoinc[1]{%
  \includegraphics[alt={#1},height=\pdfualetterlogoheight]{\ua@logo}}
\newcommand\ua@fieldtopy{0pt}
\AddToHook{begindocument/before}{%
  \ifdim\pdfualetterheaderwidth=\z@
    \setlength\pdfualetterheaderwidth
      {\dimexpr\paperwidth-\pdfualetterheaderleft-\pdfualetterheaderright\relax}%
  \fi
  \ifdim\pdfualetterasidemargin=\maxdimen
    \ifua@windowright
      \ua@asidem=\pdfualetterheaderleft
    \else
      \ua@asidem=\pdfualetterheaderright
    \fi
  \else
    \ua@asidem=\pdfualetterasidemargin
  \fi}
\newcommand\ua@headerframe{%
  \ua@headershift=\dimexpr\pdfualetterheaderleft-1in-\oddsidemargin\relax}
\newcommand\ua@placehead{%
  \null\vskip-\topskip\nointerlineskip
  \@tempdimc=\dimexpr1in+\voffset+\topmargin+\headheight+\headsep\relax
  \vskip\dimexpr\pdfualetterheadertop-\@tempdimc\relax
  \nointerlineskip
  \@tempdimc=\pdfualetterheadertop
  \@tempdimb=\ua@headht
  \ifua@window
    \xdef\ua@fieldtopy{%
      \the\dimexpr\pdfualetterwindowtop+\pdfualetterwindowinset\relax}%
  \else
    \xdef\ua@fieldtopy{%
      \the\dimexpr\@tempdimc+\@tempdimb+2\baselineskip\relax}%
  \fi
  \@tempdima=\ua@fieldtopy
  \advance\@tempdima -\@tempdimc
  \advance\@tempdima -\baselineskip
  \advance\@tempdima \ht\ua@addrbox
  \ifdim\@tempdimb>\@tempdima
    \ifua@window \ua@overfullhead \fi
    \@tempdima=\@tempdimb
  \fi
  \ua@asidebelowfalse
  \ifua@headcenter\ua@asidebelowtrue\fi
  \ifua@windowright\ua@asidebelowtrue\fi
  \moveright\ua@headershift\vbox to \@tempdima{%
    \hsize\pdfualetterheaderwidth
    \ifua@asidebelow
      \box\ua@headleft
      \nointerlineskip\vskip\pdfualetterheadgap\nointerlineskip
      \xdef\ua@asidetopy{%
        \the\dimexpr\@tempdimc+\ua@headht+\pdfualetterheadgap\relax}%
      \ua@asideoverlay
    \else
      \xdef\ua@asidetopy{\the\@tempdimc}%
      \nointerlineskip
      \ua@asideoverlay
      \box\ua@headleft
    \fi
    \vss}}

\newcommand\ua@asidetopy{0pt}
\newcommand\ua@asideoverlay{%
  \nointerlineskip
  \dp\ua@headright\z@
  \ifua@windowright
    \ua@asidex=\dimexpr\ua@asidem-\pdfualetterheaderleft\relax
  \else
    \ua@asidex=\dimexpr\paperwidth-\ua@asidem-\wd\ua@headright
                       -\pdfualetterheaderleft\relax
  \fi
  \moveright\ua@asidex\hbox{\box\ua@headright}%
  \nointerlineskip}
\newcommand\ua@overfullhead{%
  \ClassWarning{pdfua-letter}{%
    The topmatter is taller than the space above
    \MessageBreak \string\pdfualetterwindowtop, so the recipient address
    \MessageBreak will not sit in an envelope window. Shorten it,
    \MessageBreak raise \string\pdfualetterwindowtop, or set window=false}}
\newsavebox\ua@addrbox
\newsavebox\ua@tmpbox
\newcommand\ua@fieldheight{0pt}
\newcommand\ua@fieldbox{0pt}
\newcommand\ua@fieldrise{0pt}
\newcommand\ua@fieldwidth{0pt}
\newcommand\ua@headwd{0pt}
\newcommand\ua@headht{0pt}
\newcommand\ua@asidewd{0pt}
\newcommand\ua@asideht{0pt}
\newcommand\ua@buildfield{%
  \ifua@window
    \ifdim\pdfualetteraddresswidth>\pdfualetterwindowwidth
      \ClassWarning{pdfua-letter}{%
        \string\pdfualetteraddresswidth\space is \ua@mm\pdfualetteraddresswidth,
        \MessageBreak wider than the envelope window at
        \MessageBreak \ua@mm\pdfualetterwindowwidth}%
    \fi
  \fi
  \setbox\ua@addrbox\vbox{%
    \hsize\pdfualetteraddresswidth
    \linewidth\hsize \columnwidth\hsize
    \parindent\z@ \parskip\z@ \raggedright \pdfualetteraddressfont
    \ua@returnline
    \ua@recipientblock
    \ua@kixblock
    \par\nointerlineskip\vskip\pdfualetterfieldfill}%
  \@tempdimc=\dp\ua@addrbox
  \@tempdima=\ht\ua@addrbox \advance\@tempdima\@tempdimc
  \xdef\ua@fieldheight{\the\@tempdima}%
  \ua@stretchfield
  \@tempdimb=\ht\ua@addrbox \advance\@tempdimb\dp\ua@addrbox
  \xdef\ua@fieldbox{\the\@tempdimb}%
  \xdef\ua@fieldrise{\the\ht\ua@addrbox}%
  \xdef\ua@fieldwidth{\the\wd\ua@addrbox}%
  \ifua@window
    \ifdim\@tempdima>\ua@fieldroom \ua@overfullwindow \fi
  \fi
}
\newcommand\ua@fieldroom{%
  \dimexpr\pdfualetterwindowheight-2\pdfualetterwindowinset\relax}
\newcommand\ua@stretchfield{%
  \ifua@window
    \ifdim\@tempdima<\ua@fieldroom
      \setbox\ua@addrbox
        \vtop to \dimexpr\ua@fieldroom-\@tempdimc\relax
          {\unvbox\ua@addrbox}%
    \else
      \setbox\ua@addrbox\vtop{\unvbox\ua@addrbox}%
    \fi
  \else
    \setbox\ua@addrbox\vtop{\unvbox\ua@addrbox}%
  \fi}
\newcommand\ua@placefield{%
  \ifua@window
    \ifua@windowright
      \moveright\ua@headershift
        \hbox to \pdfualetterheaderwidth{\hfil\box\ua@addrbox}%
    \else
      \moveright\ua@headershift
        \hbox to \pdfualetterheaderwidth{\box\ua@addrbox\hfil}%
    \fi
  \else
    \box\ua@addrbox
  \fi}

\newcommand\ua@overfullwindow{%
  \ClassWarning{pdfua-letter}{%
    The address field is \ua@mm\ua@fieldheight\space tall, which is
    \MessageBreak \ua@mm{\dimexpr\ua@fieldheight-\ua@fieldroom\relax}
    \MessageBreak more than it has room for: the window is
    \MessageBreak \ua@mm\pdfualetterwindowheight\space less
    \MessageBreak \ua@mm\pdfualetterwindowinset\space of margin at each edge.
    \MessageBreak Shorten the address, drop a line from the return
    \MessageBreak address, or lower \string\pdfualetterwindowinset}}

\newcommand\ua@returnline{%
  \ifx\ua@returnaddress\@empty\else
    \setbox\ua@headleft\hbox{\pdfualetteraddressfont\pdfualetterreturnfont
                             \ua@returnaddress}%
    \ifdim\wd\ua@headleft>\hsize \ua@longreturn \fi
    \ua@block[title={Return address}]{Aside}{%
      \ua@flat{P}{\pdfualetterreturnfont\ua@returnaddress}}%
    \par\nointerlineskip
    \ifua@returnrule
      \vskip\pdfualetterrulesep
      \tagpdfparaOff
      \noindent\tagmcbegin{artifact=layout}%
        \rule{\hsize}{\pdfualetterrulewidth}%
      \tagmcend
      \par\tagpdfparaOn
      \nointerlineskip
    \fi
    \vskip\pdfualetterreturnsep\nointerlineskip
  \fi}
\newcommand\ua@longreturn{%
  \ClassWarning{pdfua-letter}{%
    The return address is \ua@mm{\wd\ua@headleft} wide, more than
    \MessageBreak \string\pdfualetteraddresswidth\space at \ua@mm\hsize, so it
    \MessageBreak wraps and pushes the recipient down. A return address
    \MessageBreak needs no company name: the street and the postcode are
    \MessageBreak what it is for}}

\newcommand\ua@recipientblock{%
  \ifx\ua@recipient\@empty
    \ua@require
      {The letter has no recipient}%
      {Set \string\recipient{...} in the preamble.}%
  \else
    \ua@block[title={Recipient}]{Div}{%
      \raggedright\pdfualetterrecipientfont
      \ifua@caps
        \let\ua@linesnow\ua@linescaps
      \else
        \let\ua@linesnow\ua@lines
      \fi
      \ua@linesnow{\ua@recipient}}%
  \fi}

\newcommand\ua@dateline{%
  \par
  \@tempdima=\dimexpr1in+\voffset+\topmargin+\headheight+\headsep
                   +\pagetotal\relax
  \ifdim\@tempdima<\dimexpr\ua@asidetopy+\ua@asideht\relax
    \@tempdimb=\pdfualetterwindowwidth
  \else
    \@tempdimb=\pdfualetterheaderwidth
  \fi
  \moveright\ua@headershift\vbox{%
  \hsize\@tempdimb \linewidth\hsize \parindent\z@
  \ua@flat[title={Date line}]{P}{%
    \hfill
    \ifx\ua@place\@empty\else\ua@place,\ \fi
    \@date}%
  \par}}

\newcommand\ua@refblock{%
  \ifx\ua@yourref\@empty\ifx\ua@ourref\@empty\else\ua@refblock@\fi\else
    \ua@refblock@\fi}
\newcommand\ua@refblock@{%
  \moveright\ua@headershift\vbox{%
  \hsize\pdfualetterwindowwidth \linewidth\hsize \parindent\z@
  \par\tagstructbegin{tag=L,attribute-class=pdfualetter-desc-list,
                      title={References}}%
  \begingroup
    \setlength\parskip{0pt}\setlength\parindent{0pt}\raggedright
    \ifx\ua@yourref\@empty\else
      \ua@refitem{\ua@lbl@yourref}{\ua@yourref}\fi
    \ifx\ua@ourref\@empty\else
      \ua@refitem{\ua@lbl@ourref}{\ua@ourref}\fi
  \endgroup
  \par\tagstructend}%
  \par\vspace{\baselineskip}}
\newcommand\ua@refitem[2]{\ua@item{#1}{#2}}

\newcommand\ua@headerbottom{0pt}
\newcommand\ua@foldbreak{%
  \par
  \xdef\ua@headerbottom{%
    \the\dimexpr1in+\voffset+\topmargin+\headheight+\headsep+\pagetotal\relax}%
  \ifdim\dimexpr\ua@asidetopy+\ua@asideht\relax>\ua@headerbottom\relax
    \ua@asideoverruns
  \fi
  \ifua@foldsafe
    \ifx\ua@foldmarklist\@empty\else
      \@tempdima=\ua@firstfold\relax
      \@tempdimb=\ua@headerbottom\relax
      \setbox\ua@tmpbox\vbox{%
        \hsize\textwidth \parindent\z@ \pdfualetterasidealign
        \textbf{\ua@subject}\par}%
      \@tempdimc=\dimexpr\ht\ua@tmpbox+\dp\ua@tmpbox+3\baselineskip\relax
      \ifdim\@tempdimb>\@tempdima
        \ua@pastfold
      \else
        \ifdim\@tempdima<\dimexpr\@tempdimb+\@tempdimc\relax
          \vskip\dimexpr\@tempdima-\@tempdimb+\pdfualetterfoldclearance\relax
        \fi
      \fi
    \fi
  \fi}
\newcommand\ua@asideoverruns{%
  \ClassWarning{pdfua-letter}{%
    The aside reaches \ua@mm{\dimexpr\ua@asidetopy+\ua@asideht
      -\ua@headerbottom\relax} past the header,
    \MessageBreak so it runs over the body of the letter. Shorten it,
    \MessageBreak or set \string\pdfualetterasidewidth\space wider so it
    \MessageBreak takes fewer lines}}
\newcommand\ua@pastfold{%
  \ClassWarning{pdfua-letter}{%
    The date and reference fields reach \ua@mm{\dimexpr\@tempdimb-\@tempdima
      \relax} past the
    \MessageBreak first fold at \ua@mm\@tempdima, so the subject cannot be
    \MessageBreak put below it. Shorten the address field, raise
    \MessageBreak \string\pdfualetterwindowtop, or set foldsafe=false}}
\ExplSyntaxOn
\cs_new:Npn \ua_first_fold: { \clist_item:en { \ua@foldmarklist } {1} }
\cs_new_eq:NN \ua@firstfold \ua_first_fold:
\ExplSyntaxOff
\newcommand\ua@subjectline{%
  \ifx\ua@subject\@empty\else
    \ua@flat[title={Subject}]{H1}{\textbf{\ua@subject}}%
    \par\vspace{\baselineskip}%
  \fi}
\newcommand\closing[1]{%
  \par
  \ifua@tagging\UseTaggingSocket{sec/end}{-10}\fi
  \medskip
  \ua@block[title={Closing}]{Div}{%
    \ua@flat{P}{#1}%
    \ua@signatureblock}%
  \par\medskip}

\newcommand\ua@signatureblock{%
  \ifx\ua@signaturegraphic\@empty
    \vspace*{\pdfualettersignaturegap}%
  \else
    \expandafter\ua@signaturegraphic@\ua@signaturegraphic
  \fi
  \ifx\ua@signature\@empty\else
    \ua@block[title={Signatory}]{Div}{%
      \raggedright\ua@lines{\ua@signature}}%
  \fi}
\newcommand\ua@signaturegraphic@[2]{%
  \par\tagpdfparaOff
  \noindent\includegraphics[alt={#1},height=\pdfualettersignaturegap]{#2}%
  \par\tagpdfparaOn}
\newcommand\encl[1]{%
  \ua@labelledlist{Enclosures}{\ua@lbl@encl}{#1}\par\medskip}
\newcommand\cc[1]{%
  \ua@labelledlist{Copies}{\ua@lbl@cc}{#1}\par\medskip}
\newcommand\ps[1]{%
  \ua@block[title={Postscript}]{Div}{\ua@flat{P}{\ua@lbl@ps\ #1}}\par\medskip}
\endinput
%%
%% End of file `pdfua-letter.cls'.
