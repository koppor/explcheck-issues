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
%% Tufte-LaTeX, and Vel (vel@latextemplates.com). Original source:
%% https://github.com/fmarotta/kaobook/tree/22225a174f1b667a50c0a80afb48c498e8126dc1
%% Maintainer: Lukas C. Bossert <lukas@texografie.de>.
%% LPPL 1.3c or later. See MANIFEST.md and CHANGELOG.md.
%% Edit luatufte.dtx and run "tex luatufte.ins" to regenerate this file.
\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{luatufte}[2026/12/09 v0.1.0 LuaLaTeX margin book derived from kaobook]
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
\dim_new:N \l__luatufte_top_dim
\tl_new:N \l__luatufte_bottom_tl
\bool_new:N \l__luatufte_margin_check_bool
\bool_new:N \l__luatufte_right_bool
\bool_new:N \l__luatufte_bfive_bool
\cs_new_protected:Npn \__luatufte_measure:nnnn #1#2#3#4
  {
    \bool_set_false:N \l__luatufte_bfive_bool
    \dim_set:Nn \l__luatufte_inner_dim {#1}
    \dim_set:Nn \l__luatufte_outer_dim {#2}
    \keys_set:nn {luatufte}{margin-width=#3,margin-gap=#4,
      top-margin=27mm,bottom-margin=28mm}
  }
\keys_define:nn { luatufte }
  {
    inner-margin .dim_set:N = \l__luatufte_inner_dim,
    outer-margin .dim_set:N = \l__luatufte_outer_dim,
    top-margin .dim_set:N = \l__luatufte_top_dim,
    bottom-margin .tl_set:N = \l__luatufte_bottom_tl,
    margin-width .dim_set:N = \l__luatufte_margin_dim,
    margin-width .initial:n = 48mm,
    margin-gap   .dim_set:N = \l__luatufte_gap_dim,
    margin-gap   .initial:n = 7mm,
    measure .choice:,
    measure / book .code:n =
      {\__luatufte_measure:nnnn {24mm}{17mm}{48mm}{7mm}},
    measure / tufte-a4 .code:n =
      {\__luatufte_measure:nnnn {21.8mm}{20.6mm}{49.4mm}{8.2mm}},
    measure / book-a5 .code:n =
      {\__luatufte_measure:nnnn {12mm}{12mm}{33mm}{5mm}},
    measure / tufte-b5 .code:n =
      {
        \__luatufte_measure:nnnn {11.66mm}{14.69mm}{36.66mm}{7.33mm}
        \dim_set:Nn \l__luatufte_top_dim {13.88mm+42pt}
        \tl_set:Nn \l__luatufte_bottom_tl {\paperheight-13.88mm-42pt-532pt}
        \bool_set_true:N \l__luatufte_bfive_bool
      },
    measure .initial:n = book,
    A5 .code:n = {\keys_set:nn {luatufte}{measure=book-a5}
      \IfClassLoadedTF{scrbook}{\KOMAoptions{paper=a5}}
        {\PassOptionsToClass{a5paper}{scrbook}}},
    B5 .code:n = {\keys_set:nn {luatufte}{measure=tufte-b5}
      \IfClassLoadedTF{scrbook}{\KOMAoptions{paper=b5}}
        {\PassOptionsToClass{b5paper}{scrbook}}},
    wide-caption-order .choices:nn = {source,alignment}
      {\tl_set_eq:NN \l__luatufte_wide_order_tl \l_keys_choice_tl},
    wide-caption-order .initial:n = source,
    color-model .choices:nn = {rgb,cmyk}
      { \tl_set_eq:NN \l__luatufte_color_model_tl \l_keys_choice_tl
        \cs_if_exist:NT \__luatufte_palette: {\__luatufte_palette:} },
    color-model .initial:n = rgb,
    monochrome .bool_set:N = \l__luatufte_monochrome_bool,
    margin-check .choices:nn = {off,warn,error}
      { \tl_set_eq:NN \l__luatufte_margin_check_tl \l_keys_choice_tl
        \bool_set:Nn \l__luatufte_margin_check_bool {!\str_if_eq_p:nn {#1}{off}} },
    margin-check / true .meta:n = {margin-check=warn},
    margin-check / false .meta:n = {margin-check=off},
    margin-check .default:n = warn,
    margin-check .initial:n = off,
    sidenote-numbering .choices:nn = {chapter,continuous}
      {\tl_set_eq:NN \l__luatufte_numbering_tl \l_keys_choice_tl},
    note-numbering .choices:nn = {chapter,continuous}
      {\tl_set_eq:NN \l__luatufte_foot_numbering_tl \l_keys_choice_tl
       \tl_set_eq:NN \l__luatufte_numbering_tl \l_keys_choice_tl},
    note-numbering .initial:n = chapter,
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
      \AtBeginDocument{\LTprintsettings}}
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
\PassOptionsToClass{fontsize=10pt,twoside,open=any,BCOR=3mm}{scrbook}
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
    \dim_set:Nn \l_tmpb_dim {\paperheight-\l__luatufte_top_dim-(\l__luatufte_bottom_tl)}
    \bool_if:nTF
      {
        \dim_compare_p:n { \l_tmpa_dim > 0pt } &&
        \dim_compare_p:n { \l__luatufte_margin_dim > 0pt } &&
        \dim_compare_p:n { \l__luatufte_gap_dim >= 0pt } &&
        \dim_compare_p:n { \l_tmpb_dim > 0pt } &&
        \dim_compare_p:n { \l__luatufte_inner_dim >= 0pt } &&
        \dim_compare_p:n { \l__luatufte_outer_dim >= 0pt } &&
        \dim_compare_p:n { \l__luatufte_top_dim >= 0pt } &&
        \dim_compare_p:n { \l__luatufte_bottom_tl >= 0pt }
      }
      {
        \areaset[current]{\l_tmpa_dim}{\l_tmpb_dim}
      }
      { \ClassError{luatufte}{Invalid~book~dimensions}
          {Check~the~paper~size,~binding~correction,~trim~margins~and~note~column.} }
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
    \bool_if:NT \l__luatufte_bfive_bool
      {
        \dim_set:Nn \headheight {14pt}
        \dim_set:Nn \headsep {28pt}
      }
    \dim_set:Nn \topmargin { \l__luatufte_top_dim - 1in - \headheight - \headsep }
  }
\AfterSettingArea
  { \__luatufte_read_binding: \__luatufte_position_area: }
\NewDocumentCommand \LTsetup { m }
  {
    \keys_set:nn { luatufte } {#1}
    \__luatufte_set_area:
  }
\@onlypreamble\LTsetup
\LTsetup{}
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
\RequirePackage{microtype,xcolor,blindtext}
\NewDocumentCommand{\LTblindtext}{O{\value{blindtext}}}{%
  \textcolor[gray]{0.55}{\blindtext[#1]}}
\ExplSyntaxOn
\cs_new_protected:Npn \__luatufte_palette:
  { \exp_args:NV \selectcolormodel \l__luatufte_color_model_tl
    \str_if_eq:VnTF \l__luatufte_color_model_tl {cmyk}
      { \definecolor{luatufteblue}{cmyk}{.75,.38,0,0}
        \definecolor{luatuftepetrol}{cmyk}{.75,.23,.38,.23} }
      { \definecolor{luatufteblue}{HTML}{407FB7}
        \definecolor{luatuftepetrol}{RGB}{45,127,131} } }
\__luatufte_palette:
\AddToHook{begindocument/before}
  { \bool_if:NT \l__luatufte_monochrome_bool
      {\colorlet{luatufteblue}{black}\colorlet{luatuftepetrol}{black}} }
\ExplSyntaxOff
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
\NewDocumentCommand \LTnewthought { m }
  {
    \LTbreak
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
\DeclareTOCStyleEntries[dynnumwidth,numsep=1em]{tocline}
  {part,chapter,section,subsection,subsubsection,paragraph,subparagraph}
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
\cs_new:Npn \LTthanklesstitle {}
\cs_new:Npn \LTthanklessauthor {}
\cs_new:Npn \LTthanklesspublisher {}
\cs_new_eq:NN \LTplaintitle \LTthanklesstitle
\cs_new_eq:NN \LTplainauthor \LTthanklessauthor
\cs_new_eq:NN \LTplainpublisher \LTthanklesspublisher
\cs_new:Npn \LTdatevalue {\today}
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
\tl_if_in:NnT \@author {\@latex@warning@no@line} {\author{}}
\NewCommandCopy \__luatufte_date:n \date
\NewCommandCopy \__luatufte_publishers:n \publishers
\RenewDocumentCommand \title {O{} m}
  {
    \__luatufte_title:n {#2}
    \tl_gset:Nn \g__luatufte_book_title_tl {#2}
    \__luatufte_metadata:NNnn \LTplaintitle \LTthanklesstitle {#1}{#2}
    \tl_if_blank:nF {#1}{\LTrunningtitle{#1}}
    \cs_if_exist:NT \hypersetup {\hypersetup{pdftitle={\LTplaintitle}}}
  }
\RenewDocumentCommand \author {O{} m}
  {
    \__luatufte_author:n {#2}
    \__luatufte_metadata:NNnn \LTplainauthor \LTthanklessauthor {#1}{#2}
    \cs_if_exist:NT \hypersetup {\hypersetup{pdfauthor={\LTplainauthor}}}
  }
\RenewDocumentCommand \date {m}
  { \__luatufte_date:n {#1} \__luatufte_without_credits:Nn \LTdatevalue {#1} }
\NewDocumentCommand \LTpublisher {O{} m}
  {
    \__luatufte_publishers:n {#2}
    \__luatufte_metadata:NNnn \LTplainpublisher \LTthanklesspublisher {#1}{#2}
  }
\RenewDocumentCommand \publishers {m}{\LTpublisher{#1}}
\NewDocumentCommand \LTnewlinetospace {m}
  {
    \group_begin:
      \RenewDocumentCommand \\ {s o}{\space}
      \cs_set_eq:NN \newline \space
      #1
    \group_end:
  }
\ExplSyntaxOff
\RequirePackage{luacode}
\begin{luacode*}
local function read_line(path)
  local f = io.open(path, "r")
  if not f then return end
  kpse.record_input_file(path)
  local line = f:read("*l")
  f:close()
  return line and line:gsub("\r$", "")
end

local function resolve(base, path)
  if path:match("^/") or path:match("^%a:[/\\]") then return path end
  return base .. "/" .. path
end

local function git_directory()
  local dir = lfs.currentdir():gsub("\\", "/")
  while dir do
    local entry = dir .. "/.git"
    local mode = lfs.attributes(entry, "mode")
    if mode == "directory" then return entry end
    if mode == "file" then
      local path = (read_line(entry) or ""):match("^gitdir: (.+)$")
      return path and resolve(dir, path)
    end
    dir = dir:match("^(.*)/[^/]+$")
  end
end
function luatufte_git_head()
  local dir = git_directory()
  if not dir then return "" end
  local head = read_line(dir .. "/HEAD") or ""
  local ref = head:match("^ref: (refs/.+)$")
  if ref and not ref:find("..", 1, true) then
    local common = resolve(dir, read_line(dir .. "/commondir") or ".")
    head = read_line(common .. "/" .. ref) or ""
    if head == "" then
      local path = common .. "/packed-refs"
      local f = io.open(path, "r")
      if f then
        kpse.record_input_file(path)
        for line in f:lines() do
          local id, name = line:match("^(%x+) ([^%s]+)")
          if name == ref then head = id; break end
        end
        f:close()
      end
      -- A later commit may create a loose ref over a packed one.
      local log = dir .. "/logs/HEAD"
      if lfs.attributes(log, "mode") == "file" then kpse.record_input_file(log) end
    end
  end
  if (#head == 40 or #head == 64) and head:match("^%x+$") then
    return head:sub(1, 12)
  end
  return ""
end
local banner = status.banner:gsub("^This is ", "")
local compiler, distro = banner:match("^(.-)%s+%((.*)%)$")
compiler = (compiler or banner):gsub(", Version ", " ")
if status.development_id then
  compiler = compiler .. " (development ID " .. status.development_id .. ")"
end
token.set_macro("lt@compiler", compiler, "global")
token.set_macro("lt@distribution", distro or "", "global")
\end{luacode*}
\ExplSyntaxOn
\newcommand*\LTcolophonname{Colophon}
\tl_new:N \g__luatufte_git_commit_tl
\bool_new:N \g__luatufte_have_revision_bool
\NewDocumentCommand \LTgitcommit {m}
  {\tl_gset:Nn \g__luatufte_git_commit_tl {#1}
   \bool_gset_true:N \g__luatufte_have_revision_bool}
\cs_new_protected:Npn \__luatufte_colophon_row:nn #1#2
  { \tl_if_blank:nF {#2}
      { \par\addvspace{.65\baselineskip}
        \noindent{\small\sffamily\color{luatuftepetrol}#1}\par\nobreak
        \noindent #2\par } }
\cs_new_protected:Npn \__luatufte_colophon_field:nnN #1#2#3
  { \quark_if_no_value:nTF {#2}
      {\group_begin:
       \cs_set:Npn \and {,~}
       \RenewDocumentCommand \\ {s o} {\space}
       \exp_args:NnV \__luatufte_colophon_row:nn {#1}#3
       \group_end:}
      {\__luatufte_colophon_row:nn {#1}{#2}} }
\keys_define:nn {luatufte/colophon}
  { title .code:n = {\__luatufte_colophon_field:nnN {Title}{#1}\LTthanklesstitle},
    author .code:n = {\__luatufte_colophon_field:nnN {Author}{#1}\LTthanklessauthor},
    publisher .code:n =
      {\__luatufte_colophon_field:nnN {Publisher}{#1}\LTthanklesspublisher},
    date .code:n = {\__luatufte_colophon_field:nnN {Date}{#1}\LTdatevalue},
    git-commit .code:n =
      {\quark_if_no_value:nT {#1}
         {\bool_if:NF \g__luatufte_have_revision_bool
           {\tl_gset:Ne \g__luatufte_git_commit_tl
              {\lua_now:n {tex.sprint(-2,luatufte_git_head())}}
            \bool_gset_true:N \g__luatufte_have_revision_bool}}
       \group_begin: \ttfamily
       \__luatufte_colophon_field:nnN {Git~commit}{#1}\g__luatufte_git_commit_tl
       \group_end:},
    git-commit .default:n = \q_no_value,
    compiler .code:n = {\__luatufte_colophon_field:nnN {Compiler}{#1}\lt@compiler},
    tex-distribution .code:n =
      {\__luatufte_colophon_field:nnN {TeX~distribution}{#1}\lt@distribution},
    compiler .default:n = \q_no_value, tex-distribution .default:n = \q_no_value,
    title .default:n = \q_no_value, author .default:n = \q_no_value,
    publisher .default:n = \q_no_value, date .default:n = \q_no_value,
    edition .code:n = {\__luatufte_colophon_row:nn {Edition}{#1}},
    isbn .code:n = {\__luatufte_colophon_row:nn {ISBN}{#1}},
    license .code:n = {\__luatufte_colophon_row:nn {License}{#1}},
    typefaces .code:n = {\__luatufte_colophon_row:nn {Typefaces}{#1}},
    production .code:n = {\__luatufte_colophon_row:nn {Production}{#1}} }
\cs_new_protected:Npn \__luatufte_colophon_fields:n #1
  { \tl_if_blank:nTF {#1}
      {\keys_set:nn {luatufte/colophon}
         {title,author,publisher,date,git-commit,compiler,tex-distribution}}
      {\keys_set:nn {luatufte/colophon}{#1}} }
\NewDocumentCommand \LTcolophon {O{page} m}
  { \str_case:nnF {#1}
      {
        {page}
          {\addchap*{\LTcolophonname}
           \group_begin:
           \__luatufte_colophon_fields:n {#2}
           \group_end:}
        {margin}
          {\__luatufte_margin:nnn {colophon}{0pt}
             {\footnotesize\RaggedRight
              {\sffamily\bfseries\LTcolophonname\par}\smallskip
              \cs_set_protected:Npn \__luatufte_colophon_row:nn ##1##2
                {\tl_if_blank:nF {##2}
                   {\par\addvspace{.2\baselineskip}
                    \noindent{\normalfont\footnotesize\sffamily
                      \color{luatuftepetrol}##1}\enspace ##2\par}}
              \__luatufte_colophon_fields:n {#2}}}
        {plain}
          {\par\addvspace{\baselineskip}
           {\sffamily\bfseries\LTcolophonname\par}\smallskip
           \group_begin:
           \cs_set_protected:Npn \__luatufte_colophon_row:nn ##1##2
             {\tl_if_blank:nF {##2}
                {\par\noindent{\normalfont\sffamily\color{luatuftepetrol}##1}
                 \enspace ##2\par}}
           \__luatufte_colophon_fields:n {#2}
           \group_end:\par\addvspace{\baselineskip}}
      }
      {\ClassError{luatufte}{Unknown~colophon~placement~'#1'}
         {Use~page,~margin~or~plain~as~the~optional~argument.}} }
\NewDocumentCommand \LTrunningtitle { m }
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
\cs_new_protected:Npn \__luatufte_prelim_anchors:
  {
    \cs_if_exist:NT \Hy@EveryPageAnchor
      { \cs_set_eq:NN \__luatufte_page_anchor: \Hy@EveryPageAnchor
        \cs_set_protected:Npn \Hy@EveryPageAnchor
          { \group_begin:
            \Hy@plainpagesfalse
            \cs_set:Npe \thepage {prelim.\int_eval:n {\ReadonlyShipoutCounter}}
            \__luatufte_page_anchor:
            \group_end: } }
  }
\AddToHook{cmd/titlepage/after}{\__luatufte_prelim_anchors:}
\RenewDocumentCommand \frontmatter {s O{arabic}}
  { \IfBooleanTF{#1}{\__luatufte_frontmatter:*}
      { \tl_if_blank:nF {#2}
          { \clearpage
            \if@twoside
              \group_begin: \__luatufte_prelim_anchors: \cleardoubleoddpage \group_end:
            \fi }
        \__luatufte_frontmatter:[#2] } }
\RenewDocumentCommand \mainmatter {s O{}}
  { \IfBooleanTF{#1}{\__luatufte_mainmatter:*}{\__luatufte_mainmatter:[#2]} }
\cs_new_protected:Npn \__luatufte_short_field:nn #1#2
  {
    \tl_if_empty:NF #2
      { { #1 \bool_if:NTF \l__luatufte_sans_bool
          {\sffamily\LTallcaps{#2}}{\itshape #2} \par } \smallskip }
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

\bool_new:N \l__luatufte_in_title_bool
\NewDocumentCommand \LTmaketitlepage {}
  { \group_begin: \KOMAoptions{titlepage=true}\maketitle \group_end: }
\NewCommandCopy \__luatufte_koma_maketitle:w \maketitle
\RenewDocumentCommand \maketitle { O{1} }
  {
    \bool_set_true:N \l__luatufte_in_title_bool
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
    \bool_set_false:N \l__luatufte_in_title_bool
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
        \tl_if_blank:VF \@author
          { { \cs_set_protected:Npn \and { \par }
              \usekomafont{displayauthor} \MakeUppercase{\@author} \par } }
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
\NewDocumentCommand \LTloadhyperref {}
  { \RequirePackage{hyperref}
    \hypersetup{colorlinks,allcolors=luatufteblue,citecolor=luatuftepetrol} }
\@onlypreamble\LTloadhyperref
\bool_if:NT \l__luatufte_hyper_bool {\LTloadhyperref}
\ExplSyntaxOff
\newkomafont{marginaltext}{\normalfont\footnotesize}
\newkomafont{sidenote}{\usekomafont{marginaltext}}
\newkomafont{marginnote}{\usekomafont{marginaltext}}
\newkomafont{margincitation}{\usekomafont{sidenote}}
\renewcommand*{\marginfont}{\usekomafont{marginnote}}
\RequirePackage{perpage}
\newcounter{sidenote}[chapter]
\providecommand*{\LTsidenoteautorefname}{sidenote}
\providecommand*{\sidenoteautorefname}{\LTsidenoteautorefname}
\providecommand*{\luatufteautorefname}{\sidenoteautorefname}
\ExplSyntaxOn
\AddToHook{begindocument/before}
  {\str_if_eq:VnTF \l__luatufte_notes_tl {foot}
     {\counterwithout*{sidenote}{chapter}
      \renewcommand*\thesidenote{\int_to_alph:n {\value{sidenote}}}
      \MakePerPage{sidenote}}
     {\str_if_eq:VnT \l__luatufte_numbering_tl {continuous}
        {\counterwithout*{sidenote}{chapter}}}
   \str_if_eq:VnT \l__luatufte_foot_numbering_tl {continuous}
     {\counterwithout*{footnote}{chapter}}}
\ExplSyntaxOff
\directlua{
  luatufte_margins = {}
  function luatufte_margins.record(kind, width, height, depth)
    local x, y = pdf.getpos()
    local r = {left=x, right=x+width, top=y+height, bottom=y-depth}
    local page = luatufte_margins.page
    local function warn(message)
      if page.strict then
        tex.error("Class luatufte Error: " .. message .. " on page " .. page.folio,
          {"Adjust the margin material or its vertical offset."})
        return
      end
      texio.write_nl("term and log", "Class luatufte Warning: "
        .. message .. " on page " .. page.folio .. ".")
    end
    for _, other in ipairs(page) do
      if r.left < other.right and other.left < r.right
        and r.bottom < other.top and other.bottom < r.top then
        warn("Margin overlap (" .. other.kind .. ", " .. kind .. ")")
      end
    end
    if r.top > page.top then warn("Margin above text area (" .. kind .. ")") end
    if r.bottom < page.bottom then warn("Margin overflow (" .. kind .. ")") end
    r.kind = kind
    table.insert(page, r)
  end
}
\ExplSyntaxOn
\AddToHook{shipout/before}
  { \bool_if:NT \l__luatufte_margin_check_bool
      { \lua_now:e {luatufte_margins.page = {
          folio = "\luaescapestring{\thepage}",
          strict = \str_if_eq:VnTF \l__luatufte_margin_check_tl {error}{true}{false},
          top = \dim_to_decimal_in_sp:n {\paperheight - 1in - \voffset
            - \topmargin - \headheight - \headsep},
          bottom = \dim_to_decimal_in_sp:n {\paperheight - 1in - \voffset
            - \topmargin - \headheight - \headsep - \textheight} }} } }
\box_new:N \l__luatufte_proof_box
\cs_new_protected:Npn \__luatufte_record_box:nN #1#2
  { \exp_args:Ne \lua_shipout:n
      { luatufte_margins.record("#1",\number\box_wd:N #2,
          \number\box_ht:N #2,\number\box_dp:N #2) } }
\cs_new_protected:Npn \__luatufte_checked:nn #1#2
  {
    \bool_if:NTF \l__luatufte_margin_check_bool
      { \vbox_set_top:Nn \l__luatufte_proof_box
          {\hsize=\marginparwidth \linewidth=\hsize #2\par}
        \noindent\hbox{\__luatufte_record_box:nN {#1}\l__luatufte_proof_box
          \box_use_drop:N \l__luatufte_proof_box} }
      {#2}
  }
\cs_new_protected:Npn \__luatufte_margin:nnn #1#2#3
  {
    \marginpar
      {
        \dim_compare:nNnTF {#2} = {0pt}
          { \__luatufte_checked:nn {#1}{#3} }
          { \noindent \raisebox{\dim_eval:n {0pt - \dim_eval:n {#2}}}
              {\parbox[t]{\marginparwidth}{\__luatufte_checked:nn {#1}{#3}}} }
      }
  }
\cs_new_protected:Npn \__luatufte_note_mark:n #1
  { \textsuperscript{\textcolor{luatuftepetrol}{#1}} }
\NewHook{luatufte/sidenote/begin}
\int_new:N \g__luatufte_note_id_int
\int_new:N \g__luatufte_main_note_id_int
\tl_new:N \g__luatufte_include_prefix_tl
\AddToHook{include/before}
  { \int_gset_eq:NN \g__luatufte_main_note_id_int \g__luatufte_note_id_int
    \int_gzero:N \g__luatufte_note_id_int
    \tl_gset:Ne \g__luatufte_include_prefix_tl {include.\CurrentFilePath\CurrentFile.} }
\AddToHook{include/after}
  { \int_gset_eq:NN \g__luatufte_note_id_int \g__luatufte_main_note_id_int
    \tl_gclear:N \g__luatufte_include_prefix_tl }
\cs_set:Npn \theHsidenote
  {\g__luatufte_include_prefix_tl\int_use:N \g__luatufte_note_id_int}
\tl_new:N \l__luatufte_note_id_tl
\prop_new:N \g__luatufte_pending_marks_prop
\seq_new:N \g__luatufte_pending_ids_seq
\int_new:N \l__luatufte_mark_spacefactor_int
\cs_new_protected:Npn \__luatufte_mark:n #1
  {
    \mode_leave_vertical:
    \int_set:Nn \l__luatufte_mark_spacefactor_int {\tex_spacefactor:D}
    \dim_compare:nNnT {\tex_lastkern:D} = {3sp}
      { \tex_unkern:D \kern3sp \__luatufte_note_mark:n {,} }
    \int_gincr:N \g__luatufte_note_id_int
    \tl_if_blank:nTF {#1}
      { \refstepcounter{sidenote} }
      { \MakeLinkTarget*{sidenote.\theHsidenote} \protected@edef\@currentlabel{#1} }
    \tl_set:Ne \l__luatufte_note_id_tl {\theHsidenote}
    \cs_if_exist:NTF \hyperlink
      {\hyperlink{luatufte.note.\l__luatufte_note_id_tl}
         {\__luatufte_note_mark:n {\@currentlabel}}}
      {\__luatufte_note_mark:n {\@currentlabel}}
    \kern-3sp\kern3sp\relax
    \tex_spacefactor:D = \l__luatufte_mark_spacefactor_int
  }
\tl_new:N \l__luatufte_note_kind_tl
\tl_set:Nn \l__luatufte_note_kind_tl {sidenote}
\cs_new_protected:Npn \__luatufte_note_text:nn #1#2
  {
    \__luatufte_margin:nnn {\l__luatufte_note_kind_tl}{#1}
      { \usekomafont{sidenote} \__luatufte_align:n {sidenote}
        \leavevmode\MakeLinkTarget*{luatufte.note.\l__luatufte_note_id_tl}
        \__luatufte_note_mark:n {\@currentlabel} \enspace
        \UseHook{luatufte/sidenote/begin} #2 \par }
  }
\NewDocumentCommand \LTsidenote {s}
  { \IfBooleanTF{#1}{\__luatufte_unmarked_note:}{\__luatufte_numbered_note:} }
\NewDocumentCommand \__luatufte_unmarked_note: { O{0pt} +m }
  { \__luatufte_position_note:nnn {#2}{#2}{#1} }
\NewDocumentCommand \__luatufte_numbered_note: { O{} O{0pt} +m }
  { \__luatufte_mark:n {#1} \__luatufte_note_text:nn {#2}{#3}
    \kern-3sp\kern3sp\relax }
\NewDocumentCommand \LTsidenotemark { O{} }
  {
    \__luatufte_mark:n {#1}
    \cs_if_eq:NNF \@footnotetext \TX@trial@ftn
      { \seq_gput_right:NV \g__luatufte_pending_ids_seq \l__luatufte_note_id_tl
        \prop_gput:NVV \g__luatufte_pending_marks_prop
          \l__luatufte_note_id_tl \@currentlabel }
  }
\NewDocumentCommand \LTsidenotetext { O{} O{0pt} +m }
  {
    \group_begin:
    \tl_clear:N \l__luatufte_note_id_tl
    \seq_map_inline:Nn \g__luatufte_pending_ids_seq
      {
        \prop_get:NnN \g__luatufte_pending_marks_prop {##1}\@currentlabel
        \bool_if:nT {\tl_if_blank_p:n {#1} || \str_if_eq_p:ee {#1}{\@currentlabel}}
          {\tl_set:Nn \l__luatufte_note_id_tl {##1}\seq_map_break:}
      }
    \tl_if_empty:NTF \l__luatufte_note_id_tl
      {\ClassError{luatufte}{No~matching~LTsidenotemark}
         {Place~the~mark~before~its~text.}}
      { \seq_gremove_all:NV \g__luatufte_pending_ids_seq \l__luatufte_note_id_tl
        \prop_gremove:NV \g__luatufte_pending_marks_prop \l__luatufte_note_id_tl
        \__luatufte_note_text:nn {#2}{#3} }
    \group_end:
  }
\AtEndDocument{\seq_if_empty:NF \g__luatufte_pending_ids_seq
  {\ClassWarningNoLine{luatufte}{LTsidenotemark~without~matching~text}}}
\cs_new_protected:Npn \__luatufte_margin_object:nnn #1#2#3
  {
    \FloatBarrier
    \__luatufte_margin:nnn {margin#1}{#2}
      { \begin{minipage}{\marginparwidth}
          \usekomafont{marginaltext}
          \captionsetup{type=#1,font=footnotesize,
            justification=luatufte,singlelinecheck=false}
          #3
        \end{minipage} }
  }
\NewDocumentEnvironment{LTmarginfigure}{O{0pt} +b}
  { \__luatufte_margin_object:nnn {figure}{#1}{#2} } {}
\NewDocumentEnvironment{LTmargintable}{O{0pt} +b}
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
\NewDocumentEnvironment{LTsidecaptionfigure}{O{tbp} m m}{%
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
\NewDocumentEnvironment{LTwideblock}{}{%
  \par\bigskip\begin{lrbox}{\lt@widebox}%
  \begin{minipage}{\dimexpr\linewidth+\marginparsep+\marginparwidth\relax}%
}{%
  \end{minipage}\end{lrbox}%
  \noindent\UseName{__luatufte_outer:nn}%
    {\makebox[\linewidth][l]{\usebox{\lt@widebox}}}%
    {\makebox[\linewidth][r]{\usebox{\lt@widebox}}}\par\bigskip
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
    \IfNoValueTF{#1}
      {\__luatufte_native_note:{\__luatufte_checked:nn {marginnote}{#2}}[#3]}
      {\__luatufte_native_note:[\__luatufte_checked:nn {marginnote}{#1}]
        {\__luatufte_checked:nn {marginnote}{#2}}[#3]}
    \group_end:
  }
\AddToHook{begindocument/before}
  {
    \bool_if:NT \l__luatufte_right_bool {\@mparswitchfalse}
    \str_if_eq:VnTF \l__luatufte_margin_syntax_tl {tufte}
      { \RenewDocumentCommand \marginnote {O{0pt} +m}
          {\__luatufte_position_note:nnn {#2}{#2}{#1}} }
      { \bool_if:nT {\l__luatufte_right_bool || \l__luatufte_margin_check_bool}
          { \RenewDocumentCommand \marginnote {o +m O{0pt}}
              {\__luatufte_position_note:nnn {#1}{#2}{#3}} } }
  }
\NewDocumentCommand \LTmargintoc { O{0pt} O{section} }
  {
    \IfPackageLoadedTF{etoc}
      { \__luatufte_margin:nnn {chapter~contents}{#1}
          { \usekomafont{marginnote}\RaggedRight
            \etocsettocstyle{}{}\etocsetnexttocdepth{#2}
            \etocsetstyle{section}{}{}{\noindent\etocname\par\smallskip}{}
            \etocsetstyle{subsection}{}{}{\hangindent=1em\noindent
              \hspace*{1em}\etocname\par}{}
            \localtableofcontents } }
      { \ClassError{luatufte}{Load~etoc~to~use~LTmargintoc}
          {Add~\string\usepackage{etoc}~in~the~preamble.} }
  }
\NewDocumentEnvironment{LTfullwidth}{}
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
\NewDocumentEnvironment{LTfullwidthpages}{}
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
\AddToHook{env/theindex/before}{\begin{LTfullwidthpages}}
\AddToHook{env/theindex/after}{\end{LTfullwidthpages}}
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
\NewDocumentCommand \LTsetsidenotefont {m}{\setkomafont{sidenote}{#1}}
\NewDocumentCommand \LTsetmarginnotefont {m}{\setkomafont{marginnote}{#1}}
\NewDocumentCommand \LTsetcitationfont {m}{\setkomafont{margincitation}{#1}}
\NewDocumentCommand \LTsetcaptionfont {m}{\setkomafont{caption}{#1}}
\NewDocumentCommand \LTprintsettings {}
  { \iow_term:e {LuaTufte:~text=\the\textwidth,~margin=\the\marginparwidth,
      ~gap=\the\marginparsep,~chapters=\l__luatufte_chapter_tl,
      ~captions=\l__luatufte_floats_tl,~notes=\l__luatufte_notes_tl,
      ~footnote-numbering=\l__luatufte_foot_numbering_tl,
      ~sidenote-numbering=\l__luatufte_numbering_tl} }
\NewDocumentCommand \LTmorefloats {} {\extrafloats{26}}
\NewDocumentCommand \LTrecalculate {} {\LTsetup{}}
\NewDocumentCommand \LTallcapsspacing {m} { {\__luatufte_tracking:n {12}#1} }
\NewDocumentCommand \LTsmallcapsspacing {m} { {\__luatufte_tracking:n {5}#1} }
\NewDocumentCommand \LTallcaps {m}
  { \LTallcapsspacing{\MakeUppercase{#1}} }
\NewDocumentCommand \LTsmallcaps {m}
  { \LTsmallcapsspacing{\scshape\MakeLowercase{#1}} }
\cs_new_protected:Npn \__luatufte_tracking:n #1
  { \bool_if:NT \l__luatufte_tracking_bool {\addfontfeatures{LetterSpace=#1}} }
\newlength{\LTskipamount}
\setlength{\LTskipamount}{\medskipamount}
\NewDocumentCommand \LTbreak {} {\par\addvspace{\LTskipamount}}
\NewDocumentCommand \LTskip {} {\vspace{\LTskipamount}}
\newkomafont{extract}{\normalfont\small}
\clist_map_inline:nn {quote,quotation,verse}
  { \AddToHook{env/#1/begin}{\usekomafont{extract}} }
\setkomafont{descriptionlabel}{\normalfont\itshape}
\ExplSyntaxOff
\AddToHook{package/listings/after}{%
  \lstloadlanguages{[LaTeX]TeX}%
  \expandafter\lst@AddTo\csname lstlang@tex$latex\endcsname{%
    \lstset{moretexcs={LTblindtext,LTsetup,LTrecalculate,LTprintsettings,LTloadhyperref,
      LTpublisher,LTrunningtitle,LTmaketitlepage,LTnewlinetospace,LTdatevalue,
      LTplaintitle,LTplainauthor,LTplainpublisher,LTthanklesstitle,
      LTthanklessauthor,LTthanklesspublisher,LTgitcommit,LTcolophon,LTcolophonname,
      LTsidenote,LTsidenotemark,LTsidenotetext,LTsidenoteautorefname,LTpagefootnote,
      LTsetsidenotefont,LTsetmarginnotefont,LTsetcitationfont,LTsetcaptionfont,
      LTmargintoc,LTnewthought,LTallcaps,LTsmallcaps,LTallcapsspacing,
      LTsmallcapsspacing,LTbreak,LTskip,LTskipamount,LTmorefloats,
      LTsetcaptionoffset,LTsetfloatalignment,LTforcerectofloat,LTforceversofloat},
      morekeywords={LTmarginfigure,LTmargintable,LTsidecaptionfigure,
        LTwideblock,LTfullwidth,LTfullwidthpages,LTfloatcaptions}}}%
  \lst@AddToHook{DeInit}{%
    \lst@ifdisplaystyle \ifx\lst@float\relax \@nobreakfalse \fi\fi}}
\ExplSyntaxOn
\NewCommandCopy \__luatufte_chapter_line:nnn \chapterlinesformat
\NewCommandCopy \__luatufte_prefix_line:nnn \chapterlineswithprefixformat
\AddToHook{cmd/sectionlinesformat/before}
  {\if@twoside
     \noindent\Ifthispageodd{\raggedright}{\raggedleft}
     \RenewDocumentCommand \\ {s}{\@centercr*}
   \fi}
\NewCommandCopy \__luatufte_original_raggedchapter: \raggedchapter
\renewcommand*\raggedchapter
  {\if@twoside
     \int_if_odd:nTF {\value{page}} {\raggedright} {\raggedleft}
   \else \__luatufte_original_raggedchapter: \fi}
\cs_new_protected:Npn \__luatufte_wide_chapters:
  {
    \RedeclareSectionCommand[beforeskip=50pt,afterskip=40pt]{chapter}
    \RenewDocumentCommand \chapterlinesformat {m m m}
      {\begin{LTwideblock}\raggedchapter
         \tl_if_blank:nF {##2}{{\let\enskip\relax ##2\par}\nobreak}
         \__luatufte_chapter_line:nnn{##1}{}{##3}
       \end{LTwideblock}}
    \RenewDocumentCommand \chapterlineswithprefixformat {m m m}
      {\begin{LTwideblock}\raggedchapter
         \__luatufte_prefix_line:nnn{##1}{##2}{##3}\end{LTwideblock}}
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
    \NewCommandCopy \__luatufte_bottom_mark: \footnotemark
    \NewCommandCopy \__luatufte_bottom_text: \footnotetext
    \RenewDocumentCommand \footnotemark {o}
      { \bool_if:nTF {\str_if_eq_p:ee {\@mpfn}{footnote}
            && ! \l__luatufte_in_title_bool}
          {\IfNoValueTF{##1}{\LTsidenotemark}{\LTsidenotemark[##1]}}
          {\IfNoValueTF{##1}{\__luatufte_bottom_mark:}{\__luatufte_bottom_mark:[##1]}} }
    \RenewDocumentCommand \footnotetext {o +m}
      { \bool_if:nTF {\str_if_eq_p:ee {\@mpfn}{footnote}
            && ! \l__luatufte_in_title_bool
            && ! \seq_if_empty_p:N \g__luatufte_pending_ids_seq}
          {\IfNoValueTF{##1}{\LTsidenotetext{##2}}{\LTsidenotetext[##1]{##2}}}
          {\IfNoValueTF{##1}{\__luatufte_bottom_text:{##2}}
            {\__luatufte_bottom_text:[##1]{##2}}} }
    \RenewDocumentCommand \footnote {o O{0pt} +m}
      {
        \str_if_eq:eeTF {\@mpfn}{footnote}
          {\IfNoValueTF{##1}{\LTsidenote[][##2]{##3}}{\LTsidenote[##1][##2]{##3}}}
          {\IfNoValueTF{##1}{\__luatufte_bottom_note:{##3}}
            {\__luatufte_bottom_note:[##1]{##3}}}
      }
  }
\deffootnote[1.5em]{1.5em}{1em}{\textsuperscript{\thefootnotemark}\enspace}
\NewHook{luatufte/pagefootnote/begin}
\NewDocumentCommand \LTpagefootnote {o +m}
  {
    \group_begin:
    \bool_if:nT {\str_if_eq_p:Vn \l__luatufte_notes_tl {margin}
                  && \str_if_eq_p:ee {\@mpfn}{footnote}}
      {\def\@mpfn{sidenote}\cs_set_eq:NN \thempfn \thesidenote}
    \IfValueTF{#1}
      {\__luatufte_bottom_note:[#1]{\UseHook{luatufte/pagefootnote/begin}#2}}
      {\__luatufte_bottom_note:{\UseHook{luatufte/pagefootnote/begin}#2}}
    \group_end:
  }
\AddToHook{begindocument/end}
  {
    \NewCommandCopy \__luatufte_bottom_note: \footnote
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
\NewDocumentCommand \LTsetcaptionoffset {m}
  { \dim_gset:Nn \g__luatufte_caption_offset_dim {#1} }
\NewDocumentCommand \LTsetfloatalignment {m}
  { \tl_set:Ne \l_tmpa_tl {#1}
    \str_case:VnTF \l_tmpa_tl
      {{t}{}{c}{}{b}{}}
      {\tl_gset_eq:NN \g__luatufte_float_align_tl \l_tmpa_tl}
      {\ClassError{luatufte}{Use~t,~c~or~b~for~float~alignment}{}} }
\NewDocumentCommand \LTforcerectofloat {} {\tl_gset:Nn \g__luatufte_float_side_tl {r}}
\NewDocumentCommand \LTforceversofloat {} {\tl_gset:Nn \g__luatufte_float_side_tl {v}}
\cs_new_protected:Npn \__luatufte_float_box:N #1
  { \raisebox{\str_case:Vn \g__luatufte_float_align_tl
      {{t}{-\height}{c}{\dim_eval:n {(\depth-\height)/2}}{b}{\depth}}}
      {\bool_if:NT \l__luatufte_margin_check_bool
         {\token_if_eq_meaning:NNT #1\g__luatufte_caption_box
           {\box_if_empty:NF #1{\__luatufte_record_box:nN {caption}#1}}}
       \box_use:N #1} }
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
    \begin{LTwideblock}
    \__luatufte_reset_float:
    \__luatufte_caption_syntax:
    \str_if_eq:VnTF \l__luatufte_wide_order_tl {alignment}
      {
        \str_if_eq:nnT {#1}{b}{\LTsetfloatalignment{b}}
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
    \end{LTwideblock}
  }
\NewDocumentEnvironment{LTfloatcaptions}{m}
  {\keys_set:nn {luatufte}{float-captions=#1}}{}
\PassOptionsToPackage{box=none,margin=0pt}{subcaption}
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
\cs_new_protected:Npn \__luatufte_declare_style:nn #1#2
  {
    \DeclareCaptionStyle{#2}
      {box=luatufteouter,width=\marginparwidth,font=footnotesize,
       justification=luatufte,singlelinecheck=false,skip=0pt}
    \cs_new_protected:cpn {fs@#2}
      { \use:c {fs@#1}
        \__luatufte_reset_float:
        \cs_set_protected:Npn \@fs@pre {\__luatufte_styled_row:n {#1}}
        \cs_set_eq:NN \@fs@mid \prg_do_nothing:
        \cs_set_eq:NN \@fs@post \prg_do_nothing: }
    \cs_new_eq:cc {fs@tufte#1}{fs@#2}
    \DeclareCaptionStyle{tufte#1}{style=#2}
    \cs_new:cpn {__luatufte_warn_style_tufte#1:}
      {\__luatufte_deprecated:nn {tufte#1}{#2}}
  }
\AddToHook{package/float/after}
  {
    \__luatufte_declare_style:nn {plain}{lt-plain}
    \__luatufte_declare_style:nn {plaintop}{lt-plain-top}
    \__luatufte_declare_style:nn {ruled}{lt-ruled}
    \__luatufte_declare_style:nn {boxed}{lt-boxed}
    \NewCommandCopy \__luatufte_floatstyle:n \floatstyle
    \renewcommand*\floatstyle[1]
      {\cs_if_exist_use:c {__luatufte_warn_style_#1:}
       \__luatufte_floatstyle:n {#1}}
  }
\AddToHook{package/algorithm/after}
  {
    \str_if_eq:VnT \l__luatufte_floats_tl {outer}
      {
        \cs_set_eq:NN \__luatufte_previous_style: \float@style
        \floatstyle{lt-\ALG@floatstyle}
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
\PassOptionsToPackage{hypcap=true}{subcaption}
\RequirePackage[nostfloats]{hvfloat}
\ExplSyntaxOn
\define@key{hvSet}{ltMargin}[]{
  \bool_if:nTF {\legacy_if_p:n {@twoside} && !\l__luatufte_right_bool}
    {\setkeys{hvSet}{capPos=outer}}
    {\setkeys{hvSet}{capPos=right}
     \if@twocolumn\else\@firstcolumnfalse\fi} }
\ExplSyntaxOff
\hvDefFloatStyle{lt-above}{wide=false,capPos=top,capWidth=w}
\hvDefFloatStyle{lt-below}{wide=false,capPos=bottom,capWidth=w}
\hvDefFloatStyle{lt-outer}{wide,ltMargin,capVPos=top,
  capWidth=n,floatCapSep=\marginparsep}
\begin{luacode*}
local warned = {}
function luatufte_warn_deprecated(old, new)
  if warned[old] then return end
  warned[old] = true
  texio.write_nl("term and log", "Class luatufte Warning: " .. old ..
    " is deprecated; use " .. new .. " on input line " .. tex.inputlineno .. ".")
end
\end{luacode*}
\ExplSyntaxOn
\cs_new:Npn \__luatufte_deprecated:nn #1#2
  {\lua_now:e {luatufte_warn_deprecated("#1","#2")}}
\cs_new_protected:Npn \__luatufte_alias:nn #1#2
  {\cs_new:cpn {#1}
     {\__luatufte_deprecated:nn {#1}{#2}\use:c {#2}}}
\clist_map_inline:nn
  {sidenote,sidenotemark,sidenotetext,pagefootnote,margintoc,
   publisher,runningtitle,maketitlepage,plaintitle,plainauthor,plainpublisher,
   thanklesstitle,thanklessauthor,thanklesspublisher,newlinetospace,
   setsidenotefont,setmarginnotefont,setcitationfont,setcaptionfont,
   setcaptionoffset,setfloatalignment,forcerectofloat,forceversofloat,
   newthought,allcaps,smallcaps,allcapsspacing,smallcapsspacing,morefloats}
  {\__luatufte_alias:nn {#1}{LT#1}}
\__luatufte_alias:nn {LuaTufteSetup}{LTsetup}
\__luatufte_alias:nn {TufteRecalculate}{LTrecalculate}
\__luatufte_alias:nn {PrintTufteSettings}{LTprintsettings}
\__luatufte_alias:nn {TufteLoadHyperref}{LTloadhyperref}
\__luatufte_alias:nn {thedate}{LTdatevalue}
\__luatufte_alias:nn {tuftebreak}{LTbreak}
\__luatufte_alias:nn {tufteskip}{LTskip}
\__luatufte_alias:nn {tufteskipamount}{LTskipamount}
\clist_map_inline:nn
  {marginfigure,margintable,sidecaptionfigure,wideblock,fullwidth,
   fullwidthpages,floatcaptions}
  {\NewEnvironmentCopy{#1}{LT#1}
   \AddToHook{env/#1/before}{\__luatufte_deprecated:nn {#1}{LT#1}}}
\cs_new_eq:NN \__luatufte_sidenote_refname: \sidenoteautorefname
\cs_new_eq:NN \__luatufte_note_refname: \luatufteautorefname
\AtBeginDocument
  {\cs_if_eq:NNF \sidenoteautorefname \__luatufte_sidenote_refname:
     {\__luatufte_deprecated:nn {sidenoteautorefname}{LTsidenoteautorefname}}
   \cs_if_eq:NNF \luatufteautorefname \__luatufte_note_refname:
     {\__luatufte_deprecated:nn {luatufteautorefname}{LTsidenoteautorefname}}}
\ExplSyntaxOff
\endinput
%%
%% End of file `luatufte.cls'.
