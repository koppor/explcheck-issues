% !TEX encoding = UTF-8 Unicode
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%  This file provides the asmeconf LaTeX class for formatting conference papers according to 
%%  ASME conference requirements as represented on ASME's conference web pages in 2026.
%%
%%  This file's version and date:
	\def\asmeconfversionno{1.48}
	\def\asmeconfversiondate{2026/12/06}
%%
%%  Author: John H. Lienhard, V
%%          Department of Mechanical Engineering
%%          Massachusetts Institute of Technology
%%          Cambridge, MA 02139-4307 USA
%%
%%  This LaTeX template was designed to approach the following aims:
%%
%%          1. Match ASME's current layout and font specifications
%%          2. With asmeconf.bst, match ASME's reference formats including DOI & URL (replaces asmems4.bst)
%%          3. Provide hyperref compatibility for hyperlinks, PDF bookmarks, and metadata
%%          4. Set author names in either the traditional grid or the more recent inline style
%%          5. Support citations, footnotes, and boldface, sans serif math in section headings
%%          6. Provide line numbers for editing and review
%%          7. Support balancing length of columns on last page
%%          8. Provide copyright footer for federal employees and contractors
%%          9. Support archival PDF/A standards
%%         10. Enable various math features from the newtx or unicode-math/fontspec packages
%%         11. Support inclusion of passages in languages other than English
%%
%%  This class is compatible with either pdfLaTeX or LuaLaTeX. Fontspec and unicode-math will load automatically 
%%  with LuaLaTeX. To use LuaLaTeX without fontspec and unicode-math, call the [nofontspec] option.
%%
%%	Use an up-to-date LaTeX distribution: 2022/06/01 or later.
%%  A complete LaTeX installation is also recommended: asmeconf loads ~20 packages in addition to the LaTeX format.
%%	All packages required by the class are in TeX Live and CTAN (https://ctan.org/). 
%%
%%  Commands for entering conference headers and author names are specific to this class.
%%  See asmeconf-template.tex for details.
%%
%%  The class defines abstract (with keywords), abstract* (no keywords), and nomenclature environments. 
%%  The nomenclature has an optional argument to control the space between the entries and the definitions.
%%
% =========================================================
%%
%% LICENSE:
%%
%% Copyright (c) 2019-2026 John H. Lienhard
%%
%% Permission is hereby granted, free of charge, to any person obtaining a copy of this software and 
%% associated documentation files (the "Software"), to deal in the Software without restriction, 
%% including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, 
%% and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, 
%% subject to the following conditions:
%%
%% The above copyright notice and this permission notice shall be included in all copies or 
%% substantial portions of the Software.
%%
%% The Software is provided "as is", without warranty of any kind, express or implied, including but 
%% not limited to the warranties of merchantability, fitness for a particular purpose, and noninfringement. 
%% In no event shall the authors or copyright holders be liable for any claim, damages, or other liability, 
%% whether in an action of contract, tort or otherwise, arising from, out of, or in connection with the 
%% Software or the use or other dealings in the Software.
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{asmeconf}[\asmeconfversiondate\space\asmeconfversionno\space ASME Conference Paper LaTeX Template (JHL)]
 
\@ifl@t@r\fmtversion{2022/06/01}{}{%
  \ClassError{asmeconf}
  {LaTeX format \fmtversion\space is too old\MessageBreak asmeconf requires a format dated 2022-06-01\MessageBreak
   or later; older formats will cause errors}
  {Please update your LaTeX distribution.\MessageBreak TeX Live is free: https://www.tug.org/texlive/}%
  \@@end % hard stop
}

\newif\ifpdftex % user command
\newif\ifPDFtex % *deprecated* user macro
\ExplSyntaxOn
    \str_const:Nn \ClassName {asmeconf}
    \msg_new:nnn { \ClassName } { notagpdftex } { Run~lualatex,~not~pdflatex,~when\\
	       tagging~is~used~in~\iow_char:N\\DocumentMetadata.} 
    \msg_new:nnn { \ClassName } { unsupported-engine }
        {  This~class~requires~pdflatex~or~lualatex.\\ Please~rerun~with~one~of~those~engines. }
    \prop_gput:Nnn \g_msg_module_type_prop { \ClassName } { Class } % matches \msg_...:nn { \ClassName } calls
    \prop_gput:NVn \g_msg_module_type_prop \ClassName     { Class } % matches the literal name asmeconf
    \sys_if_engine_pdftex:TF  
		{ 
          \let\ifasmeconf@pdftex\iftrue 
		  \pdftextrue
          \PDFtextrue
          \tag_if_active:T { \msg_error:nn  { \ClassName } { notagpdftex } }
        }{
          \let\ifasmeconf@pdftex\iffalse 
        }
    \bool_lazy_or:nnF { \sys_if_engine_pdftex_p: } { \sys_if_engine_luatex_p: }
        { \msg_fatal:nn { \ClassName } { unsupported-engine } }
    %
\ExplSyntaxOff

\RequirePackage{etoolbox}% using \patchcmd in footnote, nocasechange, & lineno codes


%%%%%%%%%%%%%  Compatibility code for older distributions  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\providecommand\IfFormatAtLeastTF{\@ifl@t@r\fmtversion}%  compare version to date; \If... added to latex 2020/10/01

% the following will be dropped as time goes by ... 

% If latex release is pre-2022/07/03, need to load textcase package
\ifx\AddToNoCaseChangeList\@undefined % updated 2022/07/03, see https://github.com/John02139/asmeconf/issues/5 
	\RequirePackage{textcase}         % allows uppercase titles and captions without errors from math and citations
	\ClassNoteNoLine{\ClassName}{Loading textcase for a pre-2022/07/03 release}
\else
    \AddToNoCaseChangeList{\eqref \footnote}
\fi

\ExplSyntaxOn
  \cs_generate_variant:Nn \tl_set:Nn   {Ne}  % not def'd in TL 2022
  \cs_generate_variant:Nn \tl_gset:Nn  {Ne}  % not def'd in TL 2022
  \cs_generate_variant:Nn \seq_item:Nn {NV}  % not def'd in TL 2023
  \cs_generate_variant:Nn \cs_gset:Npn {Npe} % not def'd in 2023-06-30 LaTeX3    
  \cs_if_exist:NF \IfInstanceExistsTF        % added to latex 2024-06-01
      { 
       \cs_new:Npn \IfInstanceExistsTF { \use_iv:nnnn } 
      }
  \cs_if_exist:NF \regex_if_match:NnTF       % New: 2025-05-14
      {
       \cs_new_eq:NN  \regex_if_match:NnTF \regex_match:NnTF
       \cs_new_eq:NN  \regex_if_match:NnF  \regex_match:NnF
       \cs_new_eq:NN  \regex_if_match:NnT  \regex_match:NnT
      }
  \cs_if_exist:NF \exp_after:w { \cs_new_eq:NN \exp_after:w \exp_after:wN  } % \exp_after:w added in l3kernel 2026-09-09
\ExplSyntaxOff

% Other backward compatibility code: class options (near line 306), babel (near lines 397, 801), captions (near lines 591, 635),
%                                    headings (near lines 1554, 1709), nocasechange (near line 1692), lineno (near line 1898)

%%%%%%%%%%%%%  Tagging related  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ExplSyntaxOn

%% In case tagging is not loaded, edited 2026/12/05.
\cs_if_exist:NF   \tag_struct_begin:n
	{ 
	  \cs_new_protected:Npn \tag_struct_begin:n  #1 { \scan_stop: } 
	  \cs_new_protected:Nn  \tag_struct_end:        { \scan_stop: } 
	}
\cs_if_exist:NF   \tag_mc_begin:n
	{ 
	  \cs_new_protected:Npn \tag_mc_begin:n      #1 { \scan_stop: } 
	  \cs_new_protected:Nn  \tag_mc_end:            { \scan_stop: } 
	}
\cs_if_exist:NF   \tagpdfsetup
	{ 
	  \cs_new_protected:Npn \tagpdfsetup	     #1 { \scan_stop: } 
	}
\cs_if_exist:NF   \tagpdfparaOff
	{ 
	  \cs_new_protected:Npn \tagpdfparaOff          { \scan_stop: }
	  \cs_new_protected:Npn \tagpdfparaOn           { \scan_stop: }
	}
\cs_if_exist:NF   \tag_mc_begin_pop:n
	{ 
	  \cs_new_protected:Npn \tag_mc_begin_pop:n  #1 { \scan_stop: }
	  \cs_new_protected:Npn \tag_mc_end_push:       { \scan_stop: }
	}
	
%%%  Custom tags for this class  %%%%%

\cs_if_exist:NT  \tag_if_active:T {
  \tag_if_active:T {
    \tagpdfsetup { role/user-NS = asmeconf }
    
    \tagpdfsetup { role/new-tag = { Conference_information/Sect      } } % rev from Div 2026/12/01
    \tagpdfsetup { role/new-tag = { Paper_number/Sect                } } % rev from Div 2026/12/01
    
    \tagpdfsetup { role/new-tag = { Authors_affiliations/Sect        } } % rev from Div 2026/12/01; made plural, 2026/12/02
    \tagpdfsetup { role/new-tag = { Author_affiliation/Sect          } } % new meaning, 2026/12/02; for author blocks in grid layout
    \tagpdfsetup { role/new-tag = { Authors/Div                      } } % for inline layout
    \tagpdfsetup { role/new-tag = { Affiliations/Div                 } } % for inline layout
    \tagpdfsetup { role/new-tag = { Affiliation_number/Span          } } % for inline layout
    
    \tagpdfsetup { role/new-tag = { Keywords/Part                    } }

    \tagpdfsetup { role/new-tag = { Nomenclature_list/Sect           } } % rev from Div 2026/12/01
    \tagpdfsetup { role/new-tag = { Nomenclature_entry_heading/Span  } }    
  }
}
% Note: Div and Span are non-semantic text-grouping elements.


%%%  CSS styling, if pdf is tagged and rendered into HTML  %%%%%

\tag_if_active:T  % 2025/11/02
  { 
    % Can include some css to style the html-rendered document
    \msg_new:nnn    { \ClassName } { no-css-file } {I~can't~find~the~file~asmeconf-style.css.\\
    This~optional~file~provides~CSS~style~if~the~tagged~PDF~is~rendered~into~HTML.~
    								You~can~ignore~this~note~if~you~don't~want~styling.}
    \msg_new:nnn    { \ClassName } { css-file-loaded } {The~file~asmeconf-style.css~has~been~loaded.}
    \file_if_exist:nTF {asmeconf-style.css}
     {
        \tagpdfsetup {
            css-list-add = { asmeconf-style.css } % attach this css to the pdf
            }
        \msg_note:nn { \ClassName } { css-file-loaded } 
      }{  
        \msg_note:nn { \ClassName } { no-css-file } 
      }
  }

\ExplSyntaxOff


%%%%%%%%%%%%%  Options for the class  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%% Some helper code first

%% Related to loading other alphabets for Cyrillic, Greek, and Vietnamese text
\newif\ifac@cyrillic
\newif\ifac@greek
\newif\ifac@vietnamese
\newif\ifac@mainset

\newcommand*\ac@TtwoA{}
\newcommand*\ac@LGR{}
\newcommand*\ac@Tfive{}

\ExplSyntaxOn
\str_new:N      \g__asmeconf_main_str
\str_gset:Nn    \g__asmeconf_main_str {english}
\clist_const:Nn \c__asmeconf_cyrillic_clist
    { russian, belarusian, bulgarian, macedonian, serbianc, ukrainian }

\msg_new:nnn  { \ClassName } { mainlang }
	{ Selecting~#1~as~the~primary~language }
\msg_new:nnn  { \ClassName } { mathalfa }    
	{ Former~mathalfa~option~has~been~dropped;~instead,~load~mathalpha~package~in~your~preamble }
\msg_new:nnnn { \ClassName } { nogreekmain } 
	{ To~set~Greek~as~the~main~language,~you~should~use~LuaLaTeX~not~PDFTeX.~
	  You~will~need~the~NotoSerif~and~NotoSans~fonts }
	{ Under~pdfTeX,~asmeconf~is~not~compatible~with~Greek~as~the~main~language.~Greek~text~will~not~be~set~correctly.}

%% Set main language	 
\cs_new_protected:Nn \__asmeconf_setupmain:n {% revised 2026/11/26
    \str_gset:Nn \g__asmeconf_main_str {#1}%
    \global\ac@mainsettrue 
    \str_case:nnF {#1}
	  {
	    {english} { }
	    {vietnamese}
	      {
	        \PassOptionsToPackage{vietnamese.noencoding}{babel}% suppress unneeded warning about encoding
	        \global\ac@vietnamesetrue
	        \gdef\ac@Tfive{T5}
	      }
	    {greek}
	      {
	        \ifasmeconf@pdftex
	          \msg_error:nn { \ClassName } { nogreekmain }
              \str_gset:Nn \g__asmeconf_main_str {english}
	        \else
	          \global\ac@greektrue
	          \gdef\ac@LGR{LGR}
	        \fi
	      }
	  }
	  {% all other languages: check for Cyrillic
        \clist_map_inline:Nn \c__asmeconf_cyrillic_clist	    
	      {
	        \str_if_eq:nnT {##1} {#1}
	          {
	            \gdef\ac@TtwoA{T2A}
	            \global\ac@cyrillictrue
	            \clist_map_break:
	          }
	      }
	  }
	  \PassOptionsToPackage{ main=\g__asmeconf_main_str }{babel}
      \msg_note:nnV { \ClassName } { mainlang } \g__asmeconf_main_str
}

%% for later use
\clist_const:Nn \c__asmeconf_keys_clist % must match the keys in \DeclareKeys
  { balance, colorlinks, contractor, govt, govtsome, grid, lineno, loadscripts,
    main, mathalfa, nofontspec, nofoot, nohead, unboldcaption, widetext }


\cs_if_exist:NTF \@raw@classoptionslist
    { \tl_if_in:NnT \@raw@classoptionslist {mathalfa} { \msg_warning:nn { \ClassName } { mathalfa-hint } } }
    { \msg_note:nn { \ClassName } { mathalfa-hint } }
\msg_new:nnn { \ClassName } { mathalfa-hint }
    {
     If~you~see~the~error~"Use~of~\iow_char:N\\
     ???~doesn't~match~its~definition"~or~"Misplaced~'='~in~key-value~input",\\
     remove~the~deprecated~option~[mathalfa=...]~from~\iow_char:N\\documentclass.
    }


%%% Now create options and keys
\IfFormatAtLeastTF{2022/11/01}{
    \DeclareKeys[\ClassName]
    {
		balance 		.if	 	 = asmeconf@balance ,% Option to balance column height on last page [balance]
		balance 		.usage	 = load ,
		colorlinks		.code	 = \PassOptionsToPackage{colorlinks=#1}{hyperref} ,% Option to have colored hyperlinks, rather than black [colorlinks]
        colorlinks      .code    = \tl_if_blank:nTF {#1}
                                   { \PassOptionsToPackage{colorlinks}{hyperref} }
                                   { \PassOptionsToPackage{colorlinks=#1}{hyperref} } ,		
        colorlinks		.usage	 = load ,
		contractor 		.if		 = asmeconf@contractor ,% Option for government contractor copyright notice [contractor]
		contractor 		.usage	 = load ,
		govt 			.if	 	 = asmeconf@govt ,% Option for copyright notice if all authors are government employees [govt]
		govt 			.usage	 = load ,
		govtsome 		.if		 = asmeconf@govtsome ,% Option for copyright notice if some (not all) authors are government employees [govtsome]
		govtsome 		.usage	 = load ,
		grid 			.if	 	 = asmeconf@grid ,% Option to convert inline author data to a grid of authors [grid]
		grid 			.usage	 = load ,
		lineno 			.if	 	 = asmeconf@lineno ,% Option to obtain line numbers [lineno] 
		lineno 			.usage	 = load ,
		loadscripts 	.if	 	 = asmeconf@loadscripts ,% Option to load support for 19 languages in non-Latin scripts [loadscripts] 
		loadscripts		.usage	 = load , 
		main			.code	 = \__asmeconf_setupmain:n { #1 },% set main language (for babel)
        main 			.usage	 = load ,
        mathalfa		.code	 = \msg_warning:nn { \ClassName } { mathalfa },% Warn about old [mathalfa= ] keyvalue; an imperfect fix. 2025/04/07 
		mathalfa		.usage	 = load ,
		nofontspec 		.if		 = asmeconf@nofontspec ,% Option NOT to use fontspec package under luaLaTeX [nofontspec]
		nofontspec 		.usage	 = load ,
		nofoot 			.if	 	 = asmeconf@nofoot ,% Option to omit the footer [nofoot]
		nofoot 			.usage	 = load ,
		nohead 			.if	 	 = asmeconf@nohead ,% Option to omit the conference headers [nohead]
		nohead 			.usage	 = load ,
		unboldcaption 	.if 	 = asmeconf@unboldcaption ,% Option for caption text not to use boldface type [unboldcaption]
		unboldcaption 	.usage	 = load,
        widetext        .if      = asmeconf@widetext ,
        widetext        .usage   = load ,
    } 
	\DeclareUnknownKeyHandler[\ClassName]{\relax}% ignore non-key options here; \DeclareOption* reports unknowns
	\ProcessKeyOptions[\ClassName]
}{% And more compatibility code for distributions pre-2022/11     
    \RequirePackage{kvoptions}
    \SetupKeyvalOptions{
       family=\ClassName,
       prefix=asmeconf@,
       setkeys=\kvsetkeys,
    }
    
    %%% set key [colorlinks] to have colored hyperlinks, rather than black links (use a key with new pdfmanagement)
    \define@key{\ClassName}{colorlinks}[true]
        {\PassOptionsToPackage{colorlinks=#1}{hyperref}}
    %% Option for caption text not to use boldface type [unboldcaption]
    \DeclareBoolOption{unboldcaption}
    %% Option to obtain line numbers [lineno] 
    \DeclareBoolOption{lineno}
    %% Option to balance column height on last page [balance] 
    \DeclareBoolOption{balance}
    %% Option to convert inline author data to a grid of authors [grid]
    \DeclareBoolOption{grid}
    %% Option to omit the footer [nofoot]
    \DeclareBoolOption{nofoot}
    %% Option to omit the conference headers [nohead]
    \DeclareBoolOption{nohead}
    %% Option for copyright notice if all authors are government employees [govt]
    \DeclareBoolOption{govt}
    %% Option for copyright notice if some (not all) authors are government employees [govtsome]
    \DeclareBoolOption{govtsome}
    %% Option for government contractor copyright notice [contractor]
    \DeclareBoolOption{contractor}
    %% Option NOT to use fontspec package under luaLaTeX [nofontspec]
    \DeclareBoolOption{nofontspec} 
    %% Option to load support for 19 languages in non-Latin scripts [loadscripts] 
    \DeclareBoolOption{loadscripts}
    %% Option to load asmewide.sty for two-column wide material [widetext] 
    \DeclareBoolOption{widetext}
    %% Key to set main language
    \define@key{\ClassName}{main}{% remove default 2024/07/26, to avoid conflict with subsequent logic
          \PassOptionsToPackage{#1}{babel}% Adding #1 resolves conflicts among some Cyrillic-script .ldf files
                                          % unless they are called as class options, babel .ini mechanism is
                                          % used, which does not have that conflict.
    	  \__asmeconf_setupmain:n { #1 }
    }
    %% the key [mathalfa= ] was dropped with v1.41; instead, load the mathalpha package in your preamble
    \define@key{\ClassName}{mathalfa}{%
	   	  \msg_warning:nn { \ClassName } { mathalfa }
    }      

    \DeclareDefaultOption{}% ignore non-key options here; \DeclareOption* reports unknowns
    \ProcessKeyvalOptions{\ClassName}

    %% Turn off these keys now that we're done with them
    \clist_map_inline:Nn \c__asmeconf_keys_clist
      { \DisableKeyvalOption[action=ignore,class=\ClassName]{\ClassName}{#1} }    
}

%% if main language was not chosen explicitly, ensure default to English for older versions.
\ifac@mainset\else
%\IfFormatAtLeastTF{2025/06/01}{}{
  	\PassOptionsToPackage{main=USenglish}{babel} % USenglish, rather than en-US, for backward compatibility
	\ClassNoteNoLine{\ClassName}{Selecting~US~English~as~babel's~primary~language,\MessageBreak~since~main=~not~set}%
%	}
\fi

\ExplSyntaxOff


%% if wideequations option called, load asmewide package. Needs LaTeX format 2025-11-01 or later.
\ifasmeconf@widetext
  \RequirePackage{asmewide}
\fi

%%%%%%%%%  Various font-related options  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% switches for fontspec, from [nofontspec] option
\newif\ifac@fontspec
\newif\ifFontspecLoaded % so user can test in .tex file; CamelCased 2025/04/12
\newif\ifScriptsLoaded  % so user can test in .tex file

\ifasmeconf@pdftex
	\ifasmeconf@nofontspec
		\ClassWarningNoLine{\ClassName}{The [nofontspec] option requires LuaLaTeX. \MessageBreak It will be ignored under pdfLaTeX}%
	\fi
    % at this point: asmeconf@pdftex is true and ac@fontspec is false; asmeconf@nofontspec is unchanged and not used again.
    \ifasmeconf@loadscripts
		\ClassWarningNoLine{\ClassName}{The [loadscripts] option requires LuaLaTeX. \MessageBreak It will be ignored under pdfLaTeX}%
	\fi
	\asmeconf@loadscriptsfalse
\else
	\ifasmeconf@nofontspec
		\ClassWarningNoLine{\ClassName}{The [nofontspec] option has been issued. \MessageBreak LuaLaTeX will run without fontspec and unicode-math}%
    	\ifasmeconf@loadscripts
    		\ClassNoteNoLine{\ClassName}{The [loadscripts] option requires fontspec. \MessageBreak It will be ignored with the [nofontspec] option}%
    	\fi
		\asmeconf@loadscriptsfalse
	\else
		\ac@fontspectrue
		\FontspecLoadedtrue
		\ifasmeconf@loadscripts\ScriptsLoadedtrue\fi
	\fi
\fi

%% dropped class option [largesc] and made it the default (pdftex only). 2025/03/16
\ifasmeconf@pdftex
	\PassOptionsToPackage{largesc=true}{newtxtext}% largesc is a boolean key in newtxtext
\fi

%% option for upright integral signs, rather than default slanted integrals, [upint]
\def\asmeconf@upint{}% default slanted integrals in STIX Two Math font with unicode-math
\DeclareOption{upint}{%
	\ifac@fontspec
		\def\asmeconf@upint{+ss08}% upright integrals in STIX Two Math font and Lete Sans Math fonts
	\else
		\PassOptionsToPackage{upint}{newtxmath}% this option exists in newtxmath
	\fi
}

%% option to hyphenate the inconsolata typewriter font [hyphenate] and to issue a warning when that's done.
\DeclareOption{hyphenate}{%
	\ifac@fontspec
		\ClassWarningNoLine{\ClassName}{hyphenate option is not supported under fontspec.\MessageBreak It will be ignored}%
	\else
		\PassOptionsToPackage{hyphenate}{inconsolata}% hyphenate is a key via xkeyval in inconsolata
		\ClassNoteNoLine{\ClassName}{Allowing hyphenation of typewriter font}%
	\fi
}
%% option for monospacing in inconsolata typewriter font [mono]. (Does not work with Inconsolata-Bold)
\def\asmeconf@MonoNotMono{WordSpace={1,1,1}}
\DeclareOption{mono}{%
	\ifac@fontspec
		\def\asmeconf@MonoNotMono{WordSpace={1,0,0},PunctuationSpace={3}}% NB: these are the default WordSpace values
	\else
		\PassOptionsToPackage{mono}{inconsolata}% mono is a key via xkeyval in inconsolata
	\fi
}
%% option for unslashed zero in inconsolata typewriter font [var0].
\def\asmeconf@ttzero{}% for Inconsolatazi4; default uses slashed zero, +ss02 uses regular zero
\DeclareOption{var0}{%
	\ifac@fontspec
		\def\asmeconf@ttzero{+ss02}% stylistic alternate for regular zero
	\else
		\PassOptionsToPackage{var0}{inconsolata}% var0 is a key via xkeyval in inconsolata
	\fi
}


%%%%%%%%%%%%%   More Language options  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\DeclareOption{greek}{%
	\PassOptionsToPackage{greek}{babel}%
	\global\ac@greektrue
	\gdef\ac@LGR{LGR}
}

\DeclareOption{vietnamese}{%
	\PassOptionsToPackage{vietnamese,vietnamese.noencoding}{babel}% noencoding suppresses unnecessary warning about inputenc
	\global\ac@vietnamesetrue
	\gdef\ac@Tfive{T5}
}

\DeclareOption{japanese}{
	\ifac@fontspec	
		\ClassWarningNoLine{\ClassName}{[japanese] option is no longer needed; \MessageBreak use [loadscripts] option instead}%
	\else
		\ClassWarningNoLine{\ClassName}{Japanese script is supported only under LuaLaTeX \MessageBreak with the [loadscripts] option}%
	\fi
}


\ExplSyntaxOn

%% Cyrillic languages
\clist_map_inline:Nn \c__asmeconf_cyrillic_clist
  {
    \DeclareOption{#1}
      {
        \PassOptionsToPackage{#1}{babel}
        \gdef\ac@TtwoA{T2A}
        \global\ac@cyrillictrue
      }
  }
\ExplSyntaxOff

% Several languages do not have .ldf files to load. Babel will call these on demand.

\DeclareOption{arabic}{\ClassError{\ClassName}{Do not specify "arabic" as a class option}{Instead, give the option [bidi=basic] and specify "arabic" when you call the language within your document.}}

\DeclareOption{chinese}{\ClassError{\ClassName}{Do not specify "chinese" as a class option}{Instead, specify either "chinese-simplified" or "chinese-traditional" when you call the language within your document. No class option is needed.}}

\ExplSyntaxOn
    \msg_new:nnnn { \ClassName } { no-lang-option }
        { Do~not~specify~"#1"~as~a~class~option }
          { Instead,~specify~"#1"~when~you~call~the~language~within~your~document.~No~class~option~is~needed. }
    \clist_map_inline:nn
          { bengali, chinese-simplified, chinese-traditional, hindi, korean, marathi, tamil }
          { \DeclareOption{#1}{ \msg_error:nnn { \ClassName } { no-lang-option } {#1} } }
\ExplSyntaxOff

%% Unknown options: ignore known keys; send anything else to LaTeX's unused-option list.
%% Packages that use an option (e.g., babel for language names) will remove it from list;
%% LaTeX warns about the rest at \begin{document}.
\ExplSyntaxOn

\cs_new_protected:Npn \__asmeconf_option_check:w #1 = #2 \q_stop
  { \clist_if_in:NnF \c__asmeconf_keys_clist {#1} { \OptionNotUsed } }
  
\DeclareOption*
  { \exp_last_unbraced:NV \__asmeconf_option_check:w \CurrentOption = \q_stop }

\ExplSyntaxOff

\ProcessOptions \relax %% end of options section


%%%%%%%%%  Load article class  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\LoadClass[twoside,10pt]{article}% twocolumn is initiated in \__asmeconf_maketitlepage:
% Even/odd page layout is not used in ASME's specs, although the papers are printed in two-sided format.


%%%%%%%%%%%%%  Geometry, graphics, colors, bibliography %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% conform to ASME required margins
\RequirePackage[letterpaper, left=0.5in, right=0.5in, top=0.5in, bottom = 1in, footskip=0.5in, columnsep=0.38in]{geometry}
\setlength\parindent{0.25in}

\RequirePackage{graphicx} % removed obsolete options, 2023/11/19
\RequirePackage[dvipsnames,svgnames,x11names]{xcolor}
% to use the [table] option of xcolor put \PassOptionsToPackage{table}{xcolor} before \DocumentClass

\RequirePackage[sort&compress,numbers]{natbib} 
\setlength\bibsep{1pt plus 1pt minus 1pt}


%%%%%%%%%%%%  Table related %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{booktabs}
\RequirePackage{array} 

\RequirePackage{dcolumn}% alignment on decimal places
% d{x.y}: align on "." with x digits before and y after; d{-1} centers on "." 
  \newcolumntype{d}[1]{D{.}{.}{#1}}
  % NB: d{} conflicts with babel's Spanish option, which makes "." active. Either
  %     (a) use column type ,{x.y} with a decimal comma, as in "12,234"; or
  %     (b) keep d{} by giving \PassOptionsToPackage{spanish.nodecimaldot}{babel} before \documentclass.
  %     With \DocumentMetadata + natbib, Spanish shorthands also cause a hooks error on \@lbibitem;
  %     use es-noshorthands in place of es-nodecimaldot, or \PassOptionsToPackage{shorthands=off}{babel}.
  \newcolumntype{,}[1]{D{,}{,}{#1}}


%%%%%%%%%  Caption related  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Needs to come before babel messes with the captions, to keep uppercase text.

% use caption package only for formats 2025/11/01; changed 2026/11/06
\IfFormatAtLeastTF{2025/11/01}{}{\RequirePackage{caption}}

\ExplSyntaxOn

% Extra space below table captions (tables have their captions on top)
\cs_new_protected:Npn \__asmeconf_table_caption_skip:
  { \str_if_eq:VnT \@captype { table } { \skip_vertical:n { 0.5\baselineskip } } }
  
% Zero the skip above a table caption
\cs_new_protected:Npn \__asmeconf_table_caption_above:
  { \skip_zero:N \abovecaptionskip }

\IfPackageLoadedTF{caption}
  {
    \tag_if_active:TF
      {
        % Patches caption so that asmeconf validates as PDF 2.0/UA-2.
        % See: https://github.com/latex3/tagging-project/issues/720#issuecomment-2386568711
        \RemoveFromHook{begindocument}[latex-lab-testphase-float]
        \socket_new_plug:nnn{tagsupport/parbox/before}{caption}
          {
           \tagpdfparaOn % restart para tagging
           \tl_if_empty:NTF \@current@float@struct
             { \tag_struct_begin:n{tag=Caption,firstkid} }
             { \tag_struct_begin:n{tag=Caption,parent=\@current@float@struct,firstkid} }
          }
        \socket_new_plug:nnn{tagsupport/parbox/after}{caption}
          { \tag_struct_end: }
        \tl_gput_right:Nn \caption@beginex@hook % hook in the caption package
          {
            \tagpdfparaOff % leavevmode in parbox should not start paragraph structure
            \socket_assign_plug:nn{tagsupport/parbox/before}{caption}
            \socket_assign_plug:nn{tagsupport/parbox/after}{caption}
          }
        \AddToHook{cmd/@makecaption/after}{\__asmeconf_table_caption_skip:}
        \AddToHook{env/table/begin}{\__asmeconf_table_caption_above:}
        \AddToHook{env/table*/begin}{\__asmeconf_table_caption_above:}
      }
      { 
        % no tagging - caption loaded - this behavior suits caption package before 2026/06/01 latex format
        \IfFormatAtLeastTF{2026/06/01}
          {
            \captionsetup[table]{ belowskip=0.5\baselineskip, skip=0pt}% skip is above.
            \captionsetup[figure]{belowskip=0pt, skip=6pt}% skip is above.
          }{
            \captionsetup[table]{position=top, skip=0.5\baselineskip, belowskip=0pt}% skip: caption-to-table
            \captionsetup[figure]{position=bottom, skip=6pt, belowskip=0pt}%          skip: figure-to-caption
          }
       }
       % \mathversion placement found by testing (reason unclear), so don't "fix" it
       \DeclareCaptionLabelFormat{uppercasebold}{\small\bfseries\sffamily\MakeUppercase{#1}~#2\mathversion{sansbold}}
       \DeclareCaptionLabelFormat{uppercase}{\small\sffamily{\bfseries\MakeUppercase{#1}~#2}\mathversion{sans}}
       \DeclareCaptionTextFormat{boldmath}{\small\bfseries\sffamily\mathversion{sansbold}#1}
       \DeclareCaptionTextFormat{sansmath}{\sffamily\mathversion{sans}#1}

       \ifasmeconf@unboldcaption
           \captionsetup{labelformat=uppercase,textfont={sf,md,small},textformat=sansmath}
       \else
           \captionsetup{labelformat=uppercasebold,textfont={sf,bf,small},textformat=boldmath}
       \fi
  }{
    % no caption package (for formats >= 2025/11/01): use kernel hooks/sockets.
    % The kernel float code adds glue above the caption beyond \abovecaptionskip,
    % so a smaller value is needed here to match the caption-package result.
    \setlength\abovecaptionskip{7\p@}
    \cs_new_protected:Npn \__asmeconf_caption_before:
        {
         \str_if_eq:VnT \@captype { table } { \skip_zero:N \abovecaptionskip }
         \small \sffamily
         \ifasmeconf@unboldcaption
             \mathversion{sans}
         \else
             \bfseries \mathversion{sansbold}
         \fi
       }
    \AddToHook{cmd/@makecaption/before}{ \__asmeconf_caption_before: }
    \AddToHook{cmd/@makecaption/after} { \__asmeconf_table_caption_skip: } % skip below table captions
    
    \ifasmeconf@unboldcaption % bold label, medium text; \MakeUppercase misbehaves here (\fnum@ handles case)
        \NewSocketPlug{caption/label}{asmeconf-plug-A}{{\small\bfseries\sffamily #1:\space}}
        \AssignSocketPlug{caption/label}{asmeconf-plug-A} % label only, not caption text
    \fi
  }
\ExplSyntaxOff

%% Uppercase "Figure"/"Table" in all languages (used when caption is not loaded)
\renewcommand{\fnum@figure}{\MakeUppercase{\figurename}~\thefigure}
\renewcommand{\fnum@table} {\MakeUppercase{\tablename}~\thetable}


%%%%%%%%%%%%%   Subcaption related  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%% Subfigures and subcaptions *without* using the subcaption package. Reason: to facilitate tagged pdf.
%
\ExplSyntaxOn
\msg_new:nnn { \ClassName } { subcaptionloaded }
    {
        Subcaption~package~has~been~loaded,~so~asmeconf's~own \\
        subfigure~and~subcaption~code~has~been~disabled.
    }

\bool_new:N \g__asmeconf_subcap_bool     % current subfigure has a subcaption
\int_new:N  \g__asmeconf_subfig_int      % subfigures in current figure
\int_new:N  \g__asmeconf_subcapfig_int   % ... of which have a subcaption

\msg_new:nnn { \ClassName } { uncaptionedsubfigures }
    {
        Only~\int_use:N \g__asmeconf_subcapfig_int \c_space_tl of~
        \int_use:N \g__asmeconf_subfig_int \c_space_tl subfigures~have~a~subcaption \\
        in~the~figure~ending~\msg_line_context:.~Subfigures~without~a \\
        subcaption~are~not~lettered.
    }

\clist_map_inline:nn { figure , figure* }
    {
        \AddToHook { env/#1/begin }
            {
                \int_gzero:N \g__asmeconf_subfig_int
                \int_gzero:N \g__asmeconf_subcapfig_int
            }
        \AddToHook { env/#1/end }
            {
                \bool_lazy_and:nnT
                    { \int_compare_p:nNn \g__asmeconf_subcapfig_int > \c_zero_int }
                    { \int_compare_p:nNn \g__asmeconf_subcapfig_int < \g__asmeconf_subfig_int }
                    { \msg_warning:nn { \ClassName } { uncaptionedsubfigures } }
            }
    }

\AddToHook { package/subcaption/before }
    {
        \msg_warning:nn { \ClassName } { subcaptionloaded }
        \cs_undefine:N \subcaption
        \cs_undefine:N \subfigure
        \cs_undefine:N \endsubfigure
    }

\newcounter{SubFigure}[figure]
\renewcommand \theSubFigure { (\alph{SubFigure}) }                  % printed label: (a)
\renewcommand \p@SubFigure  { \int_eval:n { \value{figure} + 1 } }  % \ref prefix: gives Fig. 1(a)

\NewDocumentCommand \subcaption { s o m } % #1 (star) and #2 (short caption) are accepted but ignored
    {
        \skip_vertical:n { 5pt }
        \bool_gset_true:N \g__asmeconf_subcap_bool
        \refstepcounter{SubFigure}  % must be outside the group: \@currentlabel is set locally
        \group_begin:
            \sffamily \bfseries \small % If you want a different subcaption style and/or \theSubFigure (above)
            \tl_set:Nn   \l_tmpb_tl  { \theSubFigure \space #3 }
            \hbox_set:Nn \l_tmpa_box { \tl_use:N \l_tmpb_tl }
            \dim_compare:nNnTF { \box_wd:N \l_tmpa_box } > { 0.9\hsize }
                {
                    \skip_add:Nn \leftskip  { 0.05\hsize }
                    \skip_add:Nn \rightskip { 0.05\hsize }
                    \tl_use:N \l_tmpb_tl \par  % \par must stay inside the group
                }
                {
                    \global \@minipagefalse
                    \hbox_to_wd:nn { \hsize } % this won't tag paragraph (it's in vmode) unless sockets are used manually
                        {
                            \hfil
                            \cs_if_exist:NT \tag_if_active:T
                                { \tag_if_active:T { \UseTaggingSocket { para/begin } } }
                            \tl_use:N \l_tmpb_tl
                            \cs_if_exist:NT \tag_if_active:T
                                { \tag_if_active:T { \UseTaggingSocket { para/end } } }
                            \hfil
                        }
                }
        \group_end:
        \skip_vertical:n { 6pt }
    }

% first  arg (optional)  vertical alignment of the subfigure's contents: t (default), c, or b
% second arg (mandatory) width of the subfigure
% the environment body is the subfigure's contents, including \subcaption{..} if one is needed
\NewDocumentEnvironment { subfigure } { O{t} m }
    {
        \int_gincr:N \g__asmeconf_subfig_int
        \bool_gset_false:N \g__asmeconf_subcap_bool
        \cs_set_protected:Npn \caption { \subcaption }  % local: \caption inside a subfigure acts as \subcaption
        \begin{minipage}[#1]{#2}
    }
    {
        \end{minipage}
        \bool_if:NT \g__asmeconf_subcap_bool
            { \int_gincr:N \g__asmeconf_subcapfig_int }
        \ignorespacesafterend
    }
\ExplSyntaxOff


%%%%%%%%%%%%  Font related  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{mathtools}% loads and extends amsmath

\ifasmeconf@pdftex
	% must load before babel
	\RequirePackage[\ac@TtwoA,\ac@Tfive,\ac@LGR,T1]{fontenc}
	% T2A - Cyrillic (w/o babel warning); LGR - Greek; T5 - Vietnamese; put T1 last 2022/03/10
\fi

\RequirePackage{babel} 

% 2026/10/28, see https://github.com/latex3/tagging-project/issues/1675#issuecomment-6477919670
% remove this if/when babel code is changed.
\ifasmeconf@pdftex
    % see https://github.com/latex3/tagging-project/issues/1675#issuecomment-6477919670. 2026/10/28
    %     can remove this \robustify eventually
    \AtBeginDocument{\robustify\LaTeX}
    \RequirePackage[helvratio=.91]{newtxtext}% rescaled 2022/03/10
    \RequirePackage[varqu,varl,scale=1.03]{inconsolata}% sans typewriter font % rescaled to 1.05 2022/03/10; rescaled to 1.03 2025/03/09
    \RequirePackage{newtxmath}
\else
    \ifac@fontspec
        \RequirePackage[warnings-off={mathtools-colon,mathtools-overbracket},mathbf=sym]{unicode-math} % add mathbf=sym 2025/11/02
        % suppress warnings about lack of integration between mathtools and unicode-math...
        % unicode-math loads the fontspec package
        %        
        \ExplSyntaxOn
            \msg_new:nnn { \ClassName } { missingfont }
                { Required~font~not~found:\iow_newline:`#1'.\\ This~font~is~in~TeX~Live~and~CTAN. }
            \msg_new:nnn { \ClassName } { missingfontwarning }
                { Font~not~found:\iow_newline:`#1'.\\ This~font~is~in~TeX~Live~and~CTAN.\\
                  Falling~back~to~Fira~Math~with~FakeBold. }
            \clist_map_inline:nn
                { TeXGyreTermesX-Regular.otf, texgyretermes-math.otf, texgyreheros-regular.otf, 
                  Inconsolatazi4-Regular.otf, STIXTwoMath-Regular.otf }
                { \IfFontExistsTF {#1} { } { \msg_error:nnn { \ClassName } { missingfont } {#1} } }
            \bool_new:N \g__asmeconf_lete_bool
            \bool_gset_true:N \g__asmeconf_lete_bool
            \cs_new:Npn \asmeconf@IfLeteTF { \bool_if:NTF \g__asmeconf_lete_bool } % for later use
            \clist_map_inline:nn { LeteSansMath-Bold.otf, LeteSansMath.otf }
              { \IfFontExistsTF {#1} { }
                  { \bool_gset_false:N \g__asmeconf_lete_bool
                    \msg_warning:nnn { \ClassName } { missingfontwarning } {#1} } }
        \ExplSyntaxOff
        %
        % The newtx package includes a modified version of TeXGyreTermes called TeXGyreTermesX, which is loaded here.
        % Can fall back to TeXGyreTermes if desired, available at: http://www.gust.org.pl/projects/e-foundry/tex-gyre
        \setmainfont{TeXGyreTermesX}[
 			WordSpace = {1,1.6,1.2},%% This stretch matches newtxtext a little better; rescaled 2024/07/28
			PunctuationSpace = 1.332,%% match fontdimen7 to newtxtext, 2024/07/28
        	Extension = .otf,
        	UprightFont = *-Regular,
        	ItalicFont = *-Italic,
        	BoldFont = *-Bold,
        	BoldItalicFont = *-BoldItalic,
			Numbers = Lining,
			]
        \setsansfont{texgyreheros}[% Presumes it's installed! http://www.gust.org.pl/projects/e-foundry/tex-gyre
        	Scale=0.91,% same as for newtx; former value 0.9 too small 2022/01/15
 			WordSpace = {1,1,1},% These spacings match newtxtext; rescaled to unity 2024/07/28
			Extension = .otf,
        	UprightFont = *-regular,
        	ItalicFont = *-italic,
        	BoldFont = *-bold,
        	BoldItalicFont = *-bolditalic,
			Numbers = Lining,
			]        
        \setmonofont{Inconsolatazi4}[% This otf font ships with the LaTeX Inconsolata package (it's in TeX Live)
            Scale=1.03,% rescaled to 1.05 from 1, 22/03/10; rescaled to 1.03 2025/03/09
            Extension = .otf,
            UprightFont = *-Regular,
            ItalicFont = *-Regular,% has no italic face
            BoldFont = *-Bold, 
        	BoldItalicFont = *-Bold,% has no italic face
            RawFeature = {+ss01,\asmeconf@ttzero}, % drop +ss03 2025/04/07
            \asmeconf@MonoNotMono,% match newtxtext if we enable wordspacing; note wordspace def'd in option above.
            ]
        \setmathfont{texgyretermes-math}[% Presumes it's installed! http://www.gust.org.pl/projects/e-foundry/tex-gyre
        	Scale=MatchUppercase,
	       	Extension = .otf,
    		BoldFont = *, % termes-math does not have a bold version
    		]        
        \setmathfont{texgyretermes-math}[
            Scale=MatchUppercase,
            Extension = .otf,
            version=bold,
            FakeBold=3,
            NFSSFamily=tgb, % made-up family name
            ]
        	% FakeBold is fairly robust ==>> must be loaded before range substitutions that follow <<===       
%	        
       % set up sans and sansbold math fonts
        \ExplSyntaxOn
        \bool_if:NTF \g__asmeconf_lete_bool
        {
            \setmathfont{LeteSansMath-Bold}[% In TeX Live. A newer math font (2024/05), bold-face sans-serif
                Scale=0.94, % 2026/01/09
    	       	Extension = .otf,
    			RawFeature={\asmeconf@upint},
                version=sansbold,
            ]
            \setmathfontface\mathrm{LeteSansMath-Bold.otf}[
                Scale=0.94,
    			version=sansbold
    		]
            \setmathfont{LeteSansMath}[
                Scale=0.94, % 2026/01/09
    	       	Extension = .otf,
    			RawFeature={\asmeconf@upint},
                version=sans,
                BoldFont = *-Bold,
                NFSSFamily=lsm,
            ]
            \setmathfontface\mathrm{LeteSansMath.otf}[
                Scale=0.94, % 2026/01/09
    			version=sans,
    		]
            \setmathfontface\mathbf{LeteSansMath-Bold.otf}[
            	Scale=0.94,
    			version=sans,
    		]
    		\DeclareSymbolFont{lsmgreek}{TU}{lsm}{m}{n}
            \SetSymbolFont{lsmgreek}{bold}{TU}{lsm}{b}{n}
            %
            % Lete Sans Bold is missing \doteq
            %
            \DeclareSymbolFont{tgbop}{TU}{tgb}{m}{n}% NFSSFamily tgb set above
            \AddToHook{begindocument/end} 
             {
              \NewCommandCopy{\standarddoteq}{\doteq} % thanks to Enrico Gregorio & David Carlisle for this idea
              \cs_set_protected:Npn \doteq
               {
                \str_if_eq:vnTF { math@version } { sansbold }
                 { \tgbdoteq }      % fallback for sansbold math version (Uchar def is in section "Sans serif upright greek...")
                 { \standarddoteq }	% U+2250 (do nothing)
               }
    		}
            %
            \setmathfont{STIXTwoMath-Regular}[% In TeX Live. Substitution for bigger integrals (similar to newtxmath)
    	       	Extension = .otf,
                Scale=MatchUppercase,
                RawFeature={\asmeconf@upint},
                BoldFont=*, 
                range={"0222B-"02233,"02A0B-"02A1C}, 
            ] 
        }{
            \IfFontExistsTF{FiraMath-Regular.otf}{}{
                \msg_error:nnn{\ClassName}{missingfont}{FiraMath-Regular.otf}}
        	\setmathfont{FiraMath-Regular}[% 2020 version of Regular is in TeX Live
                Scale=MatchUppercase,
    	       	Extension = .otf,
                version=sansbold,
                FakeBold = 4,
        	]
            \setmathfontface\mathrm{FiraMath-Regular.otf}[
            	Scale=MatchUppercase,
    			version=sansbold,
    			FakeBold = 4,
    		]
    		\setmathfont{FiraMath-Regular}[% 2020 version of Regular is in TeX Live
                Scale=MatchUppercase,
    	       	Extension = .otf,
                version=sans,
                NFSSFamily=fsm,
                BoldFont=*, 
    			BoldFeatures = {FakeBold=4},
            ]
            \setmathfontface\mathrm{FiraMath-Regular.otf}[
            	Scale=MatchUppercase,
    			version=sans,
    		]     
            \setmathfontface\mathbf{FiraMath-Regular.otf}[
            	Scale=MatchUppercase,
    			version=sans,
    			FakeBold=4,
    		] 
    		\DeclareSymbolFont{fsmgreek}{TU}{fsm}{m}{n}
            \SetSymbolFont{fsmgreek}{bold}{TU}{fsm}{b}{n}
    %    
            \setmathfont{STIXTwoMath-Regular}[% In TeX Live. Subst. bigger integrals (similar to newtxmath) + cal,scr,frak
    	       	Extension = .otf,
                Scale=MatchUppercase,
        		BoldFont = *,
                RawFeature={\asmeconf@upint},
                range={"0222B-"02233,"02A0B-"02A1C,frak,bffrak,cal,bfcal,scr,bfscr}
            ]
    	}
	    \msg_new:nnn { \ClassName } { missingscriptfont }
            { Font~not~found:~`#1'.\\ Needed~for:~#2.\\ Text~in~these~languages~will~not~typeset~correctly. }
        \cs_new_protected:Npn \__asmeconf_check_scriptfont:nn #1#2
            { \IfFontExistsTF {#1} { }
                 { \msg_warning:nnnn { \ClassName } { missingscriptfont } {#1} {#2} } }
    	\ExplSyntaxOff
%
        \setmathfontface\mathsf{texgyreheros-bold.otf}[Scale=0.91,version=sansbold] 		% for sf     
        \setmathfontface\mathit{texgyreheros-bolditalic.otf}[Scale=0.91,version=sansbold] 	% for it
        \setmathfontface\mathtt{Inconsolatazi4-Bold.otf}[Scale=1.03,version=sansbold] 		% for tt

        \setmathfontface\mathsf{texgyreheros-regular.otf}[Scale=0.91,version=sans]  % for sf     
        \setmathfontface\mathit{texgyreheros-italic.otf}[Scale=0.91,version=sans]   % for it
        \setmathfontface\mathtt{Inconsolatazi4-Regular.otf}[Scale=1.03,version=sans]% for tt
% 
		%%% The next blocks load fonts for non-Latin scripts. Most are from the extensive Noto font family, but Amiri is called for serifed Arabic. 
		%%% Font loading is done with \babelfont. Twenty languages are supported. See example file included in this distribution.
		%
		\ifasmeconf@loadscripts  
            % For many languages, using babel commands helps font loading. 
            % Switched Harfbuzz to OpenType throughout, 2024/07/28
            % Noto fonts are available at https://github.com/googlefonts
        	\def\Noto@scale{0.92}
    	   	\def\Ara@scale{0.91}% For the serif font only
        	\def\NotoBan@scale{0.92}% 1.} should probably stay consistent within the Noto family.
        	\def\NotoDev@scale{0.92}% 1.} should probably stay consistent within the Noto family.
        	\def\NotoTam@scale{0.92}
    	    \ExplSyntaxOn
                \__asmeconf_check_scriptfont:nn { Amiri-Regular.ttf }            { arabic }
                \__asmeconf_check_scriptfont:nn { NotoSansArabic-Regular.ttf }   { arabic }
                \__asmeconf_check_scriptfont:nn { NotoSerifBengali-Regular.ttf } { bengali }
                \__asmeconf_check_scriptfont:nn { NotoSansBengali-Regular.ttf }  { bengali }
                \__asmeconf_check_scriptfont:nn { NotoSerif-Regular.ttf }        { greek~and~Cyrillic~languages }
                \__asmeconf_check_scriptfont:nn { NotoSans-Regular.ttf }         { greek~and~Cyrillic~languages }
                \__asmeconf_check_scriptfont:nn { NotoSansMono-Regular.ttf }     { greek~and~Cyrillic~languages }
                \__asmeconf_check_scriptfont:nn { NotoSerifDevanagari-VariableFont_wdth,wght.ttf }
                    { hindi,~marathi,~nepali,~sanskrit }
                \__asmeconf_check_scriptfont:nn { NotoSansDevanagari-VariableFont_wdth,wght.ttf }
                    { hindi,~marathi,~nepali,~sanskrit }
                \__asmeconf_check_scriptfont:nn { NotoSerifCJKkr-Regular }   { korean }
                \__asmeconf_check_scriptfont:nn { NotoSerifCJKsc-Regular }   { chinese-simplified }
                \__asmeconf_check_scriptfont:nn { NotoSerifCJKtc-Regular }   { chinese-traditional }
                \__asmeconf_check_scriptfont:nn { NotoSansCJKkr-Regular  }   { korean }
                \__asmeconf_check_scriptfont:nn { NotoSansCJKsc-Regular  }   { chinese-simplified }
                \__asmeconf_check_scriptfont:nn { NotoSansCJKtc-Regular  }   { chinese-traditional }
                \__asmeconf_check_scriptfont:nn { NotoSansMonoCJKkr-Regular }    { korean }
                \__asmeconf_check_scriptfont:nn { NotoSansMonoCJKsc-Regular }    { chinese-simplified }
                \__asmeconf_check_scriptfont:nn { NotoSansMonoCJKtc-Regular }    { chinese-traditional }
                \__asmeconf_check_scriptfont:nn { NotoSerifTamil-Regular.ttf }   { tamil }
                \__asmeconf_check_scriptfont:nn { NotoSansTamil-Regular.ttf }    { tamil }
            \ExplSyntaxOff
%
            \babelprovide[import, language=Default]{arabic}
            \babelfont [arabic]{rm}[Scale=\Ara@scale,
    	 		 %Renderer=OpenType,
                 Extension = .ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% don't use italic face, I am told
    			 BoldFont = *-Bold,%
            	 BoldItalicFont = *-Bold,% don't use italic face, I am told
    			 ]{Amiri}% NotoNaskhArabic}% Some readers prefer Amiri font
            \babelfont [arabic]{sf}[Scale=\Noto@scale,
    	 		 %Renderer=OpenType,
                 Extension =.ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% font has no italic face
    			 BoldFont = *-SemiBold,% I'm told that legibility better than Bold
            	 BoldItalicFont = *-SemiBold,% font has no italic face
    			 ]{NotoSansArabic}%DejaVuSans}%NotoKufiArabic}% .otf,%
            \babelfont [arabic]{tt}[%
    	 		 %Renderer=OpenType,
                 Extension =.ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% has no italic face
    			 BoldFont = *-SemiBold,% I'm told that legibility is better than Bold
            	 BoldItalicFont = *-SemiBold,% has no italic face
    			 ]{NotoSansArabic}%same as above!
            \setlocalecaption{arabic}{abstract}{ملخص}% NB: utf-8
%
            \babelprovide[import,language=Default]{bengali}% dropped ,script=Bangla 2026/11/19 (.ini handles this)
            \babelfont [bengali]{rm}[%
    	 		 %Renderer=OpenType,
                 Scale=\NotoBan@scale,% same as Devanagari
                 Extension = .ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% has no italic face
    			 BoldFont = *-Bold, 
            	 BoldItalicFont = *-Bold,% has no italic face
            ]{NotoSerifBengali}
            \babelfont [bengali]{sf}[%
    	 		 %Renderer=OpenType,
                 Scale=\NotoBan@scale,
                 Extension = .ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% has no italic face
    			 BoldFont = *-Bold, 
            	 BoldItalicFont = *-Bold,% has no italic face
            ]{NotoSansBengali}
            \babelfont [bengali]{tt}[
    	 		 %Renderer=OpenType,
    			 Scale=\NotoBan@scale,
                 Extension = .ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% has no italic face
    			 BoldFont = *-Bold, 
            	 BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansBengali}		
%
            % Cyrillic languages
    		\NewDocumentCommand\ac@LoadBabelCyr{>{\SplitList{;}}m}{\ProcessList{#1}{\ac@CyrillicBabel}}
    		\NewDocumentCommand\ac@CyrillicBabel{m}{%
            	\babelprovide[import,language=Default]{#1} % rescaled 2025/03/14; remove script=Cyrillic (.ini files manage this), 2026/11/29
                \babelfont [#1]{rm}[%
    %            	Scale=\Noto@scale,
    	        	Scale=0.84,%\Noto@scale, % matching x-height to Termes
    	 			WordSpace = {1.14,1.8,1.37},
    				PunctuationSpace = 1.52,
        			Extension = .ttf,
                    UprightFont = *-Regular,
                    ItalicFont = *-Italic,
                    BoldFont = *-Bold, 
                	BoldItalicFont = *-BoldItalic,%
                ]{NotoSerif}
                \babelfont [#1]{sf}[%
    %            	Scale=\Noto@scale,
    	        	Scale=0.8896,%\Noto@scale, % matching x-height to Heros
    				WordSpace={1.094},% increase word spacing slightly
    				PunctuationSpace = 1.094,%% match fontdimen7
       				Extension = .ttf,
                    UprightFont = *-Regular,
                    ItalicFont = *-Italic,
                    BoldFont = *-Bold, 
                	BoldItalicFont = *-BoldItalic,%
    			]{NotoSans}
                \babelfont [#1]{tt}[%
    	            Scale=0.878,%\Noto@scale, % matching x-height to Inconsolata
    				Extension = .ttf,
    				UprightFont = *-Regular,
        			ItalicFont = *-Regular,% has no italic face
        			BoldFont = *-Bold, 
                	BoldItalicFont = *-Bold,% has no italic face
    			]{NotoSansMono}
    		}
    		\ac@LoadBabelCyr{russian;belarusian;bulgarian;macedonian;serbian-cyrillic;ukrainian}% serbianc has no Babel .ini under fontspec
    		\setlocalecaption{serbian-cyrillic}{abstract}{Сажетак}% NB: utf-8
%
            % Devanagari languages
    		\NewDocumentCommand\ac@LoadBabelDev{>{\SplitList{;}}m}{\ProcessList{#1}{\ac@DevBabel}}
    		\NewDocumentCommand\ac@DevBabel{m}{%
            	\babelprovide[import,language=Default]{#1}
                \babelfont [#1]{rm}[%
    %		 		 %Renderer=OpenType,% % Marathi and Hindi may respond differently...
                     Scale=\NotoDev@scale,
        			 ItalicFont = {NotoSerifDevanagari-VariableFont_wdth,wght.ttf},
	                 FontFace = {b}{n}{Font = {NotoSerifDevanagari-VariableFont_wdth,wght.ttf},Weight=600},
                     FontFace = {b}{it}{Font = {NotoSerifDevanagari-VariableFont_wdth,wght.ttf},Weight=600}
                 ]{NotoSerifDevanagari-VariableFont_wdth,wght.ttf}
                \babelfont [#1]{sf}[%
    %		 		 %Renderer=OpenType,% % Marathi and Hindi may respond differently...
                     Scale=\NotoDev@scale,
        			 ItalicFont = {NotoSansDevanagari-VariableFont_wdth,wght.ttf},
	                 FontFace = {b}{n}{Font = {NotoSansDevanagari-VariableFont_wdth,wght.ttf},Weight=600},
                     FontFace = {b}{it}{Font = {NotoSansDevanagari-VariableFont_wdth,wght.ttf},Weight=600}
                 ]{NotoSansDevanagari-VariableFont_wdth,wght.ttf}
	            \babelfont [#1]{tt}[%
    %		 		 %Renderer=OpenType,% % Marathi and Hindi may respond differently...
                     Scale=\NotoDev@scale,
        			 ItalicFont = {NotoSansDevanagari-VariableFont_wdth,wght.ttf},
	                 FontFace = {b}{n}{Font = {NotoSansDevanagari-VariableFont_wdth,wght.ttf},Weight=600},
                     FontFace = {b}{it}{Font = {NotoSansDevanagari-VariableFont_wdth,wght.ttf},Weight=600}
                 ]{NotoSansDevanagari-VariableFont_wdth,wght.ttf}
    		}
    		\ac@LoadBabelDev{hindi;marathi;nepali;sanskrit}
    		% No .ldf files for these languages, but they do have .ini files. Nepali: no abstractname. Remove kashmiri (Arabic script), 2026/11/29.
%
    		% Greek
    		\babelprovide[import,language=Default]{greek} % adjust scales 2025/03/14
            \babelfont [greek]{rm}[%
            	Scale=0.84,%\Noto@scale,
     			WordSpace = {1.14,1.8,1.37},
    			PunctuationSpace = 1.52,
    			Extension = .ttf,
                UprightFont = *-Regular,
                ItalicFont = *-Italic,
                BoldFont = *-Bold, 
            	BoldItalicFont = *-BoldItalic,%
    		]{NotoSerif}
            \babelfont [greek]{sf}[%
            	Scale=0.8896,%\Noto@scale,
    			WordSpace={1.094},% increase word spacing slightly
    			PunctuationSpace = 1.094,%% match fontdimen7
    			Extension = .ttf,
                UprightFont = *-Regular,
                ItalicFont = *-Italic,
                BoldFont = *-Bold, 
            	BoldItalicFont = *-BoldItalic,%
    		]{NotoSans}
            \babelfont [greek]{tt}[%
                Scale=0.878,%\Noto@scale,
    			Extension = .ttf,
    			UprightFont = *-Regular,
        		ItalicFont = *-Regular,% has no italic face
        		BoldFont = *-Bold, 
                BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansMono}
%    				
    		% Korean
    		\babelprovide[import,language=Default]{korean} 
            \babelfont [korean]{rm}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
            ]{NotoSerifCJKkr}
            \babelfont [korean]{sf}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansCJKkr}
            \babelfont [korean]{tt}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansMonoCJKkr}
		    \setlocalecaption{korean}{abstract}{초록} % NB: utf-8
%    
    		% Simplified Chinese
    		\babelprovide[import,language=Default]{chinese-simplified}
            \babelfont [chinese-simplified]{rm}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSerifCJKsc}
            \babelfont [chinese-simplified]{sf}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansCJKsc}
            \babelfont [chinese-simplified]{tt}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansMonoCJKsc}
    %
    		% Traditional Chinese (includes characters for Cantonese also)
    		\babelprovide[import,language=Default]{chinese-traditional}
            \babelfont [chinese-traditional]{rm}[% fixed 2024/07/28
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSerifCJKtc}
            \babelfont [chinese-traditional]{sf}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansCJKtc}
            \babelfont [chinese-traditional]{tt}[Scale=\Noto@scale]{NotoSansMonoCJKtc}
    %
            % Cantonese (yue): same fonts as Traditional Chinese
            \babelprovide[import,language=Default]{cantonese}
            \babelfont[cantonese]{rm}[
                Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
            ]{NotoSerifCJKtc}
            \babelfont[cantonese]{sf}[%
            	Scale=\Noto@scale,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansCJKtc}
            \babelfont[cantonese]{tt}[Scale=\Noto@scale]{NotoSansMonoCJKtc}
            \setlocalecaption{cantonese}{abstract}{摘要}% the yue .ini has no abstract name
    %
            \babelprovide[import,language=Default]{tamil}
            \babelfont [tamil]{rm}[%
    	 		 %Renderer=OpenType,
                 Scale=\NotoTam@scale,
                 Extension = .ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% has no italic face
    			 BoldFont = *-Bold, 
            	 BoldItalicFont = *-Bold,% has no italic face
            ]{NotoSerifTamil}
            \babelfont [tamil]{sf}[%
    	 		 %Renderer=OpenType,
                 Scale=\NotoTam@scale,
                 Extension = .ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% has no italic face
    			 BoldFont = *-Bold, 
            	 BoldItalicFont = *-Bold,% has no italic face
            ]{NotoSansTamil}
            \babelfont [tamil]{tt}[
    	 		 %Renderer=OpenType,
    			 Scale=\NotoTam@scale,
                 Extension = .ttf,
    			 UprightFont = *-Regular,
    			 ItalicFont = *-Regular,% has no italic face
    			 BoldFont = *-Bold, 
            	 BoldItalicFont = *-Bold,% has no italic face
    		]{NotoSansTamil}		
    %
    	    \babelprovide[import, captions/abstract = Muhtasari, language = Default]{swahili}
		\fi % end \ifasmeconf@loadscripts
		%      
        % Japanese
%        \ifac@japanese % removed this switch, 2026/12/02
             \ExplSyntaxOn
                \__asmeconf_check_scriptfont:nn { NotoSerifCJKjp-Regular }     { japanese }
                \__asmeconf_check_scriptfont:nn { NotoSansCJKjp-Regular }      { japanese }
                \__asmeconf_check_scriptfont:nn { NotoSansMonoCJKjp-Regular }  { japanese }
            \ExplSyntaxOff
            
             %%%% 2026/12/02: dropping luatexja as a result of multiple incompatibilities
             %%%%             these have included problems with images in tagged pdf => html conversion,
             %%%%             overwrite footnote code, overwriting some glyphs, and conflicts with other lanuages.
             %
             % luatexja-fontspec seems to want lc "color" now, rather than "Color" as before. Commenting out.
             % ongoing issues with color in these fonts, conflicting with Greek and Russian.  Eliminating color from all three. 2025/03/07
             % NB: luatexja-fontspec color breakage appears to be global.
%
%            % save the \@footnotemark before luatexja alters it; restore after luatexja loads
%            \NewCommandCopy\asmeconf@kernel@footnotemark\@footnotemark
%        	 \RequirePackage[no-math]{luatexja-fontspec}% japanese typesets *much* better with this loaded
%            \RenewCommandCopy\@footnotemark\asmeconf@kernel@footnotemark
%            \setmainjfont{NotoSerifCJKjp}[%
%            	Scale=\NotoTam@scale,
%    			UprightFont = *-Regular,
%    			ItalicFont = *-Regular,% has no italic face
%    			BoldFont = *-Bold, 
%            	BoldItalicFont = *-Bold,% has no italic face
%			]
%            \setsansjfont{NotoSansCJKjp}[%
%            	Scale=0.92,
%    			UprightFont = *-Regular,
%    			ItalicFont = *-Regular,%  has no italic face
%    			BoldFont = *-Bold, 
%            	BoldItalicFont = *-Bold,% has no italic face
%			]
%            \setmonojfont{NotoSansMonoCJKjp}[%
%            	Scale=0.92,
%    			UprightFont = *-Regular,
%    			ItalicFont = *-Regular,%  has no italic face
%    			BoldFont = *-Bold, 
%            	BoldItalicFont = *-Bold,% has no italic face
%			]
%			% luatexja assigns U+2217 (\ast) to range 3 (CJK font), which lacks a bold glyph; use the Latin font instead
%           \ltjdefcharrange{100}{"2217}
%           \ltjsetparameter{jacharrange={-100}}
%           %
%           \ltjsetparameter{jacharrange={-1, -2, +3, -4, -5, +6, +7, +8}}% this prevents luatexja from breaking Russian and Greek.
            % see: https://tex.stackexchange.com/questions/222320/russian-in-document-with-japanese-as-main-language-lualatex-ltjsarticle
            % Note: \japaneseabstractname is not defined if japanese is not called as a package option, with luatexja
            %
    		% Need at least one of the following to load the Japanese dictionary, with luatexja.
            \babelprovide[import,language=Default]{japanese} % added this line upon removal of luatexja, 2026/12/02
    		\babelfont [japanese]{rm}[%
    			Scale=0.92,
%   			Extension = .otf,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,% has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
    			]{NotoSerifCJKjp}% Scale estimated
        	\babelfont [japanese]{sf}[%
            	Scale=0.92,
%   			Extension = .ttc,
    			UprightFont = *-Regular,
    			ItalicFont = *-Regular,%  has no italic face
    			BoldFont = *-Bold, 
            	BoldItalicFont = *-Bold,% has no italic face
			]{NotoSansCJKjp}
            \babelfont [japanese]{tt}[%
            	Scale=0.92,
%				Extension = .ttc,
				UprightFont = *-Regular,
				ItalicFont = *-Regular,%  has no italic face
				BoldFont = *-Bold, 
        		BoldItalicFont = *-Bold,% has no italic face
			]{NotoSansMonoCJKjp}% renders same as Sans!
%		\fi % end \ifac@japanese
%	
    \else % use lualatex without support for system fonts (enables luacode for numerics while retaining newtx fonts)
        % dropped newtxtext package completely, 2024/01/19
        \renewcommand*\rmdefault{ntxtlf}          % roman font for math
        \RequirePackage[T1]{fontenc} 			  % qhv and zi4 are not TU encoded, 2021/12/24
        \RequirePackage[scale=0.91]{tgheros}% sets \sfdefault=qhv; T1 and OT1 Heros with all shapes, 2026/11/29
        \SetMathAlphabet{\mathsf}{normal}{OT1}{\sfdefault}{m}{n}
        \SetMathAlphabet{\mathsf}{bold}{OT1}{\sfdefault}{b}{n}
        \RequirePackage[varqu,varl,scale=1.03]{inconsolata}% sans typewriter font, revised 2025/04/11
        \RequirePackage{newtxmath} % options will be as passed from newtx
    \fi % end \ifac@fontspec
\fi     % end \ifasmeconf@pdftex

%% the bm package is loaded only without unicode-math (bm = bold math macro)
\ifac@fontspec
	\providecommand\bm{\symbf} % in case of user error...not a great solution, best not to err...
\else
	\RequirePackage{bm}% load after newtxmath
\fi

% To free \eqref from the normal font (e.g., for use in section headings or captions). Revised 2024/07/28
\renewcommand{\eqref}[1]{\textup{\hbox{\m@th(\ignorespaces\ref{#1}\unskip\@@italiccorr)}}}
%
% amsmath def:  \newcommand{\eqref}[1]{\textup{\tagform@{\ref{#1}}}}
%				\def\tagform@#1{\maketag@@@{(\ignorespaces#1\unskip\@@italiccorr)}}
%				\def\maketag@@@#1{\hbox{\m@th\normalfont#1}}


% The article class calls \sloppy in two-column mode (\tolerance 9999, \emergencystretch 3em)
% The following adjustments affect line breaking; the values below are intended to produce
% fewer lines with large spaces, without creating the problems of using \fussy in two-column mode.
\tolerance 2500
\emergencystretch 3em 

%% font size selection  
%% ASME's specs differ slightly from latex standard article-10 class 
\renewcommand\LARGE{\@setfontsize\LARGE{16}{19.2}}              %{18}{21.6}}  updated 2019/7/7 to match new ASME spec.  
                                                                % ...default is 17.28/22 ... used for paper#
\renewcommand\large{\@setfontsize\large{11}{13.6}}              % default is 12/14 ... used for headings

%\renewcommand\Large{\@setfontsize\Large{14.4}{18}}             % same as default
%\renewcommand\normalsize{\@setfontsize\normalsize{10}{12}}     % same as default
%\renewcommand\small{\@setfontsize\small{9}{11}}                % same as default
%\renewcommand\footnotesize{\@setfontsize\footnotesize{8}{9.5}} % same as default


%% set up sansbold and sans mathversions for pdfTeX and for LuaLaTeX without fontspec
\ifac@fontspec\else
    \DeclareMathAlphabet{\mathsf}{T1}{\sfdefault}{m}{n}
    \SetMathAlphabet{\mathsf}{bold}{T1}{\sfdefault}{b}{n} % 2026/12/03, backward compatibility
    
    %% This provides sans-serif italic and sans-serif bold italic math.
    %% These fonts are for use in the figure captions and section headings. 
    %% Use \mathbf{..}, \mathversion{bold}, or \bm{..} elsewhere.
    \DeclareMathVersion{sansbold}
    \SetSymbolFont{letters}{sansbold}{OML}{ntxsfmi}{b}{it}
    \SetSymbolFont{lettersA}{sansbold}{U}{ntxsfmia}{b}{it}
    \SetSymbolFont{symbols}{sansbold}{LMS}{ntxsy}{b}{n}
    \SetSymbolFont{largesymbols}{sansbold}{LMX}{ntxexx}{b}{n}%  added 25 Jan 2021
    \SetSymbolFont{largesymbolsTXA}{sansbold}{U}{ntxexa}{b}{n}% added 25 Jan 2021
    \SetSymbolFont{operators}{sansbold}{OT1}{\sfdefault}{b}{n}% fixed encoding 2025/04/07
    \SetMathAlphabet{\mathsf}{sansbold}{OT1}{\sfdefault}{b}{n}% it->b, 2021/01/31; fixed encoding 2026/11/28.  \mathsf is upright
    
    %% Added 2023/10/19
    \DeclareMathVersion{sans}
    \SetSymbolFont{letters}{sans}{OML}{ntxsfmi}{m}{it}
    \SetSymbolFont{lettersA}{sans}{U}{ntxsfmia}{m}{it}
    \SetSymbolFont{symbols}{sans}{LMS}{ntxsy}{m}{n}
    \SetSymbolFont{largesymbols}{sans}{LMX}{ntxexx}{m}{n}
    \SetSymbolFont{largesymbolsTXA}{sans}{U}{ntxexa}{m}{n}
    \SetSymbolFont{operators}{sans}{OT1}{\sfdefault}{m}{n}% fixed encoding 2025/04/07
    \SetMathAlphabet{\mathsf}{sans}{OT1}{\sfdefault}{m}{n}% fixed encoding 2026/11/28. \mathsf is upright.
    
    %% ensure pdftex calls sans glyphs with these font faces, 2026/11/29
    \SetMathAlphabet{\mathit}{sans}{OT1}{\sfdefault}{m}{it}
    \SetMathAlphabet{\mathbf}{sans}{OT1}{\sfdefault}{b}{n}
    \SetMathAlphabet{\mathtt}{sans}{\encodingdefault}{\ttdefault}{m}{n}% Greek not expected in \mathtt
    \SetMathAlphabet{\mathit}{sansbold}{OT1}{\sfdefault}{b}{it}
    \SetMathAlphabet{\mathbf}{sansbold}{OT1}{\sfdefault}{b}{n}
    \SetMathAlphabet{\mathtt}{sansbold}{\encodingdefault}{\ttdefault}{b}{n}% Greek not expected in \mathtt
\fi 

%%%%%%%%  Footers and Footnotes  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{fancyhdr}
\pagestyle{fancy}

\AtBeginDocument{\edef\ac@EncodingMain{\encodingdefault}}
\ExplSyntaxOn
	\cs_new_protected:Npn \ac@SetFont { 
		\fontencoding\ac@EncodingMain\selectfont
		\selectlanguage{english}% add english to deal with lualatex, 2025/03/18
    }
\ExplSyntaxOff

\fancyfoot{}
\fancyhead{}
\fancyfoot[CE,CO]{\ac@SetFont\thepage}% force encoding so that passages in some languages won't switch footer font from the main font.
\fancyfoot[RO,RE]{\ac@SetFont Copyright \textcopyright~\the\year\ by ASME}
\renewcommand{\headrulewidth}{0pt} 
\renewcommand{\footrulewidth}{0pt}

\ifasmeconf@govt
	\newgeometry{left=0.5in, right=0.5in, top=0.5in, bottom = 1.in, footskip = 0.3in, columnsep = 0.38in}
	\fancyfoot[RO,RE]{}
	\fancyfoot[CE,CO]{\ac@SetFont\thepage\\[1ex]\small This material is declared a work of the U. S.~Government and is not subject to copyright protection in the United States.\\Approved for public release; distribution is unlimited.}
\fi

\ifasmeconf@contractor
	\newgeometry{left=0.5in, right=0.5in, top=0.5in, bottom = 1.in, footskip = 0.3in, columnsep = 0.38in}
	\fancyfoot[RO,RE]{}
	\fancyfoot[CE,CO]{\ac@SetFont\thepage\\[1ex]\footnotesize The United States Government retains, and by accepting the article for publication, the publisher acknowledges that the United States Government retains, a non-exclusive, paid-up, irrevocable, worldwide license to publish or reproduce the published form of this work, or allow others to do so, for United States Government purposes.}
\fi

\ifasmeconf@govtsome
	\newgeometry{left=0.5in, right=0.5in, top=0.5in, bottom = 1.in, footskip = 0.3in, columnsep = 0.38in}
	\fancyfoot[RO,RE]{}
	\fancyfoot[CE,CO]{\ac@SetFont\thepage\\[1ex]\small This work was authored in part by a U. S. Government employee in the scope of his/her employment. ASME disclaims all interest in the U. S. Government's contribution.}
\fi

\ifasmeconf@nofoot
		\fancyfoot[RO,RE]{}
\fi

%%%%%% Footnotes %%%%%%%

\IfFormatAtLeastTF{2025/06/01}% Revised 2026/11/29
	{
		\AssignSocketPlug{build/column/outputbox}{footnotes-floats}
		\patchcmd{\@makefntext}{\hb@xt@ 1.8em}{\hb@xt@ 2ex}{}
			{\ClassWarningNoLine{\ClassName}{Could not reduce footnote indentation}}% reduce indentation of footnotes
	}{
		\RequirePackage{footmisc}
		\RequirePackage{fnpos}% footnotes below bottom floats; belowfloats can't be set after footmisc loads
		\makeFNbottom
		\makeFNbelow
		\setlength\footnotemargin{2ex}% reduce indentation of footnotes, from footmisc
	}
	
\setlength{\skip\footins}{\baselineskip}% <=== per ASME, 1 extra line
\renewcommand{\footnoterule}{%
  \kern -2.6pt % increased from -3pt, 2026/11/29
  \hrule width 0.5in height 0.4pt
  \kern 2pt
}
    
%% include a comma for sequential footnotes, revised 2026/11/30
\ExplSyntaxOn
\cs_new_protected:Nn \__asmeconf_note_comma:
	{
	  \peek_meaning:NT \footnote { \textsuperscript{ \normalfont , } }
	}
%
% Wrap \footnote at begindocument/end (after other any packages have finished
% redefining \footnote); original def is saved with \NewCommandCopy and not redef'd
% via ltcmd; this avoids using cmd/footnote/after hook and \RenewDocumentCommand,
% which led to recursion here; keep \cs_gset_eq:NN.
% This code allows for the optional argument to \footnote[..]{..}
%
\cs_new_protected:Npn \__asmeconf_fncomma_footnote:
    { \@ifnextchar [ \__asmeconf_fncomma_o:w \__asmeconf_fncomma_m:n }
\cs_new_protected:Npn \__asmeconf_fncomma_o:w [#1] #2
    { \__asmeconf_fncomma_orig:w [{#1}] {#2} \__asmeconf_note_comma: }
\cs_new_protected:Npn \__asmeconf_fncomma_m:n #1
    { \__asmeconf_fncomma_orig:w {#1} \__asmeconf_note_comma: }

\AddToHook{begindocument/end}
  {
    \NewCommandCopy \__asmeconf_fncomma_orig:w \footnote
    \cs_gset_eq:NN \footnote \__asmeconf_fncomma_footnote:
  }
\ExplSyntaxOff

%%%%%%%%%  Section headings %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% ASME specifies 10 pt headings
\newcommand\asmeconf@headfont{\mathversion{sansbold}\normalsize\bfseries\sffamily}

%% Like \@addpunct{.} from amsgen: add a period unless the title already ends in punctuation
\protected\def\asmeconf@addperiod{\ifhmode\ifnum\spacefactor>\@m\else.\fi\fi}

%% Legacy path: period after section and subsubsection numbers only.
%% Expandable: \@sect uses \@seccntformat inside \protected@edef.
\def\asmeconf@seccntformat#1{%
    \csname the#1\endcsname\csname asmeconf@cntpunct@#1\endcsname\hspace{0.5em}}
\def\asmeconf@cntpunct@section{.}
\def\asmeconf@cntpunct@subsubsection{.}

\ExplSyntaxOn

%% Use heading templates (see latex-lab-sec-template.pdf) ----------
%
\cs_new_protected:Npn \__asmeconf_headings_nov: % after 2026/11/01
    {
       \EditInstance{heading}{section}{
           heading-decls = \asmeconf@headfont\raggedright,
           title-format  = \MakeUppercase{##1},
           number-format = ##1.,
           before-vspace = 12pt plus 4pt minus 2pt,
           after-vspace  = 1pt plus 2pt minus 2pt,
           para-indent   = true,
        }
        \EditInstance{headformat}{section}{ separator-b = \hspace{0.5em} }
        %
        \EditInstance{heading}{subsection}{
           heading-decls = \asmeconf@headfont\raggedright,
           number-format = ##1,
           before-vspace = 12pt plus 4pt minus 2pt,
           after-vspace  = 1pt plus 1pt minus 1pt,
           para-indent   = true,
        }%
        \EditInstance{headformat}{subsection}{ separator-b = \hspace{0.5em} }
        %
        %% ASME subsubsections are run-in: rebuild the instance from the runin template
        \DeclareInstance{heading}{subsubsection}{runin}{
           level               = 3,
           name                = subsubsection,
           parent-name         = subsection,
           mark-cmd            = \subsubsectionmark{##1},
           headformat-instance = subsubsection,
           heading-decls       = \asmeconf@headfont,
           number-format       = {##1.\hspace{0.5em}},
           before-vspace       = 6pt plus 3pt minus 2pt,
           after-hspace        = 0.5em,
        }
        \DeclareInstance{headformat}{subsubsection}{runin}{
           heading-indent = \parindent,
           separator-b    = {},
           separator-c    = \asmeconf@addperiod,
           order          = {number, punct, separator-b, title, separator-c},
        }
    }

\cs_new_protected:Npn \__asmeconf_headings_jun: % 2026/06/01-2026/10/31
    {
       \EditInstance{heading}{section}{
           heading-decls = \asmeconf@headfont\raggedright,
           number-format = \thesection.,
           before-vspace = 12pt plus 4pt minus 2pt,
           after-vspace  = 1pt plus 2pt minus 2pt,
           para-indent   = true,
       }%
       \EditInstance{headformat}{section}{ 
           number-title-sep = 0.5em, 
           title-format = \MakeUppercase{##1},
       }%
       %
       \EditInstance{heading}{subsection}{
           heading-decls = \asmeconf@headfont\raggedright,
           number-format = \thesubsection,
           before-vspace = 12pt plus 4pt minus 2pt,
           after-vspace  = 1pt plus 1pt minus 1pt,
           para-indent   = true,
       }%
       \EditInstance{headformat}{subsection}{ number-title-sep = 0.5em, }%
       %
       %% ASME subsubsections are run-in: rebuild the instance from the runin template
       \DeclareInstance{heading}{subsubsection}{runin}{
           level               = 3,
           name                = subsubsection,
           parent-name         = subsection,
           mark-cmd            = \subsubsectionmark{##1},
           headformat-instance = subsubsection,
           heading-decls       = \asmeconf@headfont,
           number-format       = {\thesubsubsection.\hspace{0.5em}},
           before-vspace       = 6pt plus 3pt minus 2pt,
       }%
       \DeclareInstance{headformat}{subsubsection}{runin}{
           heading-indent = \parindent,
           number-title-sep = {},
           title-format  =  {##1\asmeconf@addperiod{}\phantom{M}},
       }%
 }

\cs_new_protected:Npn \__asmeconf_headings_legacy: % before 2026/06/01
  {
       \renewcommand\section{\@startsection{section}{1}{\z@}
           {12pt \@plus 4pt \@minus 2pt}{1pt \@plus 2pt \@minus 2pt}
           {\asmeconf@headfont\raggedright\MakeUppercase}}
       \renewcommand\subsection{\@startsection{subsection}{2}{\z@}
           {12pt \@plus 4pt \@minus 2pt}{1pt \@plus 1pt \@minus 1pt}
           {\asmeconf@headfont\raggedright}}%
       %% The last token of the style argument receives the run-in heading as its argument,
       %% for both \subsubsection and \subsubsection*.
       \def\asmeconf@runin##1{##1\asmeconf@addperiod}
       \renewcommand\subsubsection{\@startsection{subsubsection}{3}{\parindent}%
           {6pt \@plus 3pt \@minus 2pt}{-0.5em}
           {\asmeconf@headfont\asmeconf@runin}}
       \let\@seccntformat\asmeconf@seccntformat
  }

\IfInstanceExistsTF {heading} {section}
  {
    \IfFormatAtLeastTF {2026/11/01}
      { \__asmeconf_headings_nov: }
      { \__asmeconf_headings_jun: }
  }
  { \__asmeconf_headings_legacy: }
  
\ExplSyntaxOff


\RenewCommandCopy\paragraph\subsubsection

%% Ensure that unnumbered sections have bookmarks.
%%   Keep the s o m signature: the appendix code reads the star via cmd/section/before.
\NewCommandCopy\asmeconf@oldsection\section  % NB: not \let since \section may be a document command
\RenewDocumentCommand\section{s o m}{%
  \IfBooleanTF{#1}%
    {\asmeconf@oldsection*{#3}% legacy \section* takes no optional argument
     \phantomsection
     \IfNoValueTF{#2}{\addcontentsline{toc}{section}{#3}}{\addcontentsline{toc}{section}{#2}}}%
    {\IfNoValueTF{#2}{\asmeconf@oldsection{#3}}{\asmeconf@oldsection[#2]{#3}}}%
}


%% Let's also add \footnote to the \TextUppercase exception list, so that footnote text won't be capitalized
%%   if given in a section heading. Ditto for \eqref
%
\ifx\AddToNoCaseChangeList\@undefined % updated 2022/07/03, see https://github.com/John02139/asmeconf/issues/5 
	\patchcmd{\@uclcnotmath}{\@nonchangecase\ref}{\@nonchangecase\ref\@nonchangecase\footnote\@nonchangecase\eqref}{\typeout{Asmeconf patched textcase nonchangecase to include footnote and eqref.}}{}
\else
    \AddToNoCaseChangeList{\eqref \footnote}
\fi
 
 
%%%%%%%%%  Appendices  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Assumes that appendices are the last technical content in paper.
%% Template headings (format >= 2026/11/01): instance edits.
%% Legacy headings (earlier formats): \@seccntformat and \@hangfrom, plus a wrapper
%%   for the tagging code's \__tag_set_title_hang:nNnn (tagged PDF from 2025/11/01).
%% Revised 2026/12/05 ... and likely to be revised as the template code evolves.

\ExplSyntaxOn

%% Legacy path: "APPENDIX" prefix for sections; same number punctuation as main body
\cs_new:Npn \__asmeconf_app_seccntformat:n #1
  {
    \str_if_eq:nnT {#1} { section }
      { \MakeUppercase { \appendixname } \nobreakspace }
    \asmeconf@seccntformat {#1}
  }

%% Legacy path, untagged: no hanging indent (\hangindent is 0 at the start of each paragraph)
\cs_new_protected:Npn \__asmeconf_app_hangfrom:n #1 { \noindent \hbox {#1} }

%% Legacy path, tagged: wrap the tagging module's hang function.
%%   TeX reads \hangindent at \par, so changing it after the original takes effect.
\cs_new_protected:Npn \__asmeconf_zero_hang: { \dim_zero:N \hangindent }

%% after 2026/11/01 
\cs_new_protected:Npn \__asmeconf_appendix_headings_nov:
      {
        \EditInstance{heading}{section}{ text = \MakeUppercase{\appendixname} }
        \EditInstance{headformat}{section}
          {
            % heading-indent = -1em, left-margin = 1em, % not good with indented text
            order-hang = {},   % no hanging indent
            order      = {text, separator-a, number, punct, separator-b, title}
          }
        %% separator-b is typeset even when unnumbered, so drop it for \section*
        \AddToHookWithArguments{cmd/section/before}
          {
            \IfBooleanTF {##1}
              { \EditInstance{headformat}{section}{ separator-b = {} } }
              { \EditInstance{headformat}{section}{ separator-b = \hspace{0.5em} } }
          }
      }
      
%% from 2026/06/01 to 2026/10/31
\cs_new_protected:Npn \__asmeconf_appendix_headings_jun:
    {
        \EditInstance{heading}{section}{ number-format = \MakeUppercase{\appendixname}\space\theheading.}
        %% modify for \section*
        \AddToHookWithArguments{cmd/section/before}
          {
            \IfBooleanTF {##1}
              { \EditInstance{headformat}{section}{ number-title-sep = {} } }
              { \EditInstance{headformat}{section}{ number-title-sep = 0.5em } }
          }
          % untagged
          \cs_gset_eq:NN \__asmeconf_sav_hangfrom:n \@hangfrom
          \AddToHook{cmd/section/before}   { \cs_set_eq:NN \@hangfrom \__asmeconf_app_hangfrom:n }
          \AddToHook{cmd/subsection/before}{ \cs_set_eq:NN \@hangfrom \__asmeconf_sav_hangfrom:n }
          % tagged
          \cs_if_exist:NT \__tag_set_title_hang:nNnn
            {
             \cs_gset_eq:NN \__asmeconf_sav_tag_set_title_hang:nNnn \__tag_set_title_hang:nNnn
             \cs_gset_protected:Npn \__tag_set_title_hang:nNnn ##1 ##2 ##3 ##4
               {
                 \__asmeconf_sav_tag_set_title_hang:nNnn {##1} ##2 {##3} {##4}
                 \__asmeconf_zero_hang:
               }
            }
    }
      
% before 2026/06/01
\cs_new_protected:Npn \__asmeconf_appendix_headings_legacy:
      {
        \cs_gset_eq:NN \@seccntformat \__asmeconf_app_seccntformat:n
        % untagged
        \cs_gset_eq:NN \__asmeconf_sav_hangfrom:n \@hangfrom
        \AddToHook{cmd/section/before}   { \cs_set_eq:NN \@hangfrom \__asmeconf_app_hangfrom:n }
        \AddToHook{cmd/subsection/before}{ \cs_set_eq:NN \@hangfrom \__asmeconf_sav_hangfrom:n }
        % tagged; for formats 2025/11/01 to 2026/06/01 only
        \cs_if_exist:NT \__tag_set_title_hang:nNnn
          {
            \cs_gset_eq:NN \__asmeconf_sav_tag_set_title_hang:nNnn \__tag_set_title_hang:nNnn
            \cs_gset_protected:Npn \__tag_set_title_hang:nNnn ##1 ##2 ##3 ##4
              {
                \__asmeconf_sav_tag_set_title_hang:nNnn {##1} ##2 {##3} {##4}
                \__asmeconf_zero_hang:
              }
          }
      }
  
\cs_new_protected:Npn \__asmeconf_appendix_headings:
  {
    \IfInstanceExistsTF {heading} {section}
      {
        \IfFormatAtLeastTF {2026/11/01}
          { \__asmeconf_appendix_headings_nov: }
          { \__asmeconf_appendix_headings_jun: }
      }
      { \__asmeconf_appendix_headings_legacy: }
  }

\bool_new:N \g__asmeconf_appendix_bool

\renewcommand{\appendix}
  {
    \par
    \setcounter{section}{0}
    \setcounter{subsection}{0}
    \cs_gset:Npn \thesection { \@Alph \c@section } % \thesubsection follows: A.1
    \bool_if:NF \g__asmeconf_appendix_bool
      {
        \bool_gset_true:N \g__asmeconf_appendix_bool
        \__asmeconf_appendix_headings:
      }
  }
\ExplSyntaxOff


%%%%%%%%%%  Hyperref  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ifasmeconf@pdftex
    %%% to assist with unicode glyph mapping, following M. Sharpe's recommendation in the newtx documentation. 
    %%% as of 2026/10/28, both are still necessary for \DocumentMetadata{pdfstandard=A-3u} under pdftex
    \InputIfFileExists{glyphtounicode-cmr.tex}{}{} 	%% additional mappings
    \InputIfFileExists{glyphtounicode-ntx.tex}{}{} 	%% additional mappings
\fi

\RequirePackage[psdextra]{hyperref} % recent kernel transition suggests providing most hyperref options via \hypersetup, 
									% but setting psdextra here (for additional math support in bookmarks) 2021/12/01
\hypersetup{%
	pdfborder={0 0 0},%  
	bookmarksnumbered=true,%
	bookmarksopen=true,
	bookmarksopenlevel=1,%
	linkcolor=blue, %
	citecolor=blue, % 
	urlcolor=blue,  %
	filecolor=red,  % added 2021/12/02, to make certain broken links more apparent
	pdfnewwindow=true,%
	pdfpagelayout=SinglePage,
	pdfdisplaydoctitle=true%
%	colorlinks=true,% <=== set true to get colored type, but do so via package options in .tex file
}
	
\urlstyle{same}     		  % don't switch to typewriter font for urls
\RequirePackage{doi}          % supports the nasty characters in some doi's
\renewcommand{\doitext}{DOI } % change to this from default value, {doi:}, per ASME specification

\providecommand*{\toclevel@subfigure}{1}% <== to address unknown bookmark level of subfigure. 2021/12/24
\providecommand\hrefurl{\href}%           <== in case no \DocumentMetadata{..}


%%%%%% Adjustments to accommodate hyperref bookmarks %%%%%%%%%%%%%%%%%%%%%%

%%%     These changes reduce the need for alternate pdfstrings in section headings.
%%%     Recent development of \pdfstring has removed all robust commands from bookmarks (2021/12/23).
%%%     By mid-2024, no errors are thrown; however, these commands still serve to suppress warnings.
%%%	    Math shift by $..$ still creates a warning, but I am leaving that in place. To avoid, use \( .. \) instead.

\pdfstringdefDisableCommands{%
    \let\bm\@firstofone           % keep argument of \bm, braced or not
    \def\({\relax}%
    \def\){\relax}%
    \def\cite#1#{\@gobble}%       % remove citations, with [options] and {keys}
    \def\eqref#1{(\ref*{#1})}%    % keep tag color out of bookmarks
    \def\footnote#1#{\@gobble}%   % remove footnotes, both [num] and {text}
    \let\NoCaseChange\@firstofone % so that it won't break pdf bookmarks if used in section headings
}

%%% There should be no errors for section headings with \(, \), \cite, \ref, \eqref, \label, \footnote, \NoCaseChange, or \bm 

%%% enable \sfalpha (etc.) in headings
\ExplSyntaxOn
\cs_new_protected:Npn \__asmeconf_pdfstring_sfgreek:
  {
    \clist_map_inline:nn
      { Gamma, Delta, Theta, Lambda, Xi, Pi, Sigma, Upsilon, Phi, Psi, Omega,
        alpha, beta, gamma, delta, epsilon, varepsilon, zeta, eta, theta, vartheta,
        iota, kappa, lambda, mu, nu, xi, pi, varpi, rho, varrho, sigma, varsigma,
        tau, upsilon, phi, varphi, chi, psi, omega }
      { \cs_set_eq:cc { sf ##1 } { ##1 } \cs_set_eq:cc { sfbf ##1 } { ##1 } }
  }
\pdfstringdefDisableCommands { \__asmeconf_pdfstring_sfgreek: }
\ExplSyntaxOff

%%%%%%%%%%%%%  Line numbering and balancing columns on last page  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%% Adjustments when [lineno] option is used
\ifasmeconf@lineno%
    \RequirePackage[switch,mathlines]{lineno}    
    \renewcommand{\linenumberfont}{\normalfont\footnotesize\color{red}} 
    \AtBeginDocument{\linenumbers}
    \ifasmeconf@balance
		\ClassWarningNoLine{\ClassName}{Package lineno loaded, so final column \MessageBreak balancing will be disabled}%
	\fi
	%%% Patch to allow line numbering in AMS math environments.
	%%% This patch is for lineno versions earlier than v5.2 [2023/05/19]. As of mid-2023, the lineno package
	%%% 	has been corrected to account for the AMS math environments.  Retaining patch for backward compatibility.
	%%% postdisplaypenalty adjusted to avoid extra line number at end, see: https://tex.stackexchange.com/a/461192/ 
	\IfPackageAtLeastTF{lineno}{2023/05/19}{}{
    	\NewDocumentCommand{\ac@losepostpenalty}{}{\patchcmd{\linenomathWithnumbers}{\advance\postdisplaypenalty\linenopenalty}{}{}{}}
    	%
        \NewDocumentCommand{\ac@FixAMSMath}{m}{%
	        \AddToHook{env/#1/begin}{\ac@losepostpenalty\linenomath}%
        	\AddToHook{env/#1/end}{\endlinenomath}%
        	\AddToHook{env/#1*/begin}{\ac@losepostpenalty\linenomath}%
        	\AddToHook{env/#1*/end}{\endlinenomath}%
        }
    	%
    	\NewDocumentCommand{\ac@FixAll}{>{\SplitList{;}}m}{\ProcessList{#1}{\ac@FixAMSMath}}
    	%
    	\ac@FixAll{align;alignat;gather;flalign;multline}
	}
\else
    \ProvideDocumentEnvironment{linenomath}{}{}{}%
    \ProvideDocumentEnvironment{linenomath*}{}{}{}%
    \ProvideDocumentCommand{\linenumbers}{s o}{}%
    \ProvideDocumentCommand{\nolinenumbers}{}{}%
    \ProvideDocumentCommand{\modulolinenumbers}{s o}{}%
    \ProvideDocumentCommand{\resetlinenumber}{o}{}%
    \ProvideDocumentCommand{\linelabel}{m}{}%
    \ifasmeconf@balance
    	\RequirePackage{flushend}% flushend package is NOT compatible with lineno
    	\AddToHook{enddocument}{\flushcolsend}%
		\ClassNoteNoLine{\ClassName}{Calling flushend package to balance column\MessageBreak height on last page}%
    \fi
\fi
\providecommand{\@LN@col}[1]{\relax}% Enable dropping lineno option without needing to trash .aux file
\providecommand{\@LN}[2]{\relax}


%%%%%%%%%%%%%  Define special environments  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%% Introduce some special section and other names %%%%%%%%%%%

\providecommand{\nomname}{Nomenclature}  
\providecommand{\keywordname}{Keywords}

%%  Abstract environment  %%%%%%%%%%%%%%%%%%
%%  \keywords command should be given someplace before the \end{abstract} command.

\ExplSyntaxOn

\tl_new:N \g__asmeconf_keywords_tl
\cs_new_protected:Nn \__asmeconf_gset_keywords:n
	{
	  \tl_gset:Nn \g__asmeconf_keywords_tl { #1 }
	}
\NewDocumentCommand{\keywords}{m}{
	  \__asmeconf_gset_keywords:n { #1} 
    }

\cs_new_protected:Nn \__asmeconf_keywords:
	{ 
	\tl_if_blank:VF \g__asmeconf_keywords_tl
		{
            \par
            \group_begin:
            \skip_vertical:n { 3pt plus 1pt minus 1pt }
            \tagpdfsetup { para/maintag = Keywords }  % must precede paragraph start
                \noindent                             % opens Keywords > P + MC
                \upshape
                \tag_mc_end_push:
                \tag_struct_begin:n { tag = Strong }
    	            \tag_mc_begin:n { }
        			  {\sffamily
            		 	{ \bfseries \keywordname : }~ 
        			  }
    		        \tag_mc_end:
                \tag_struct_end:
                \tag_mc_begin_pop:n { }
    			\g__asmeconf_keywords_tl
                \par                                 % closes P and Keywords
            \group_end:                              % maintag reverts to text-unit
		}
	}
  
\DeclareDocumentEnvironment{abstract}{}{% Overwrites default abstract environment
	\section*{\abstractname}\itshape
    }{
	 \__asmeconf_keywords: 
	 \par\ignorespacesafterend
	}
\ExplSyntaxOff
	
\NewDocumentEnvironment{abstract*}{}{% Abstract with no keywords (same as using empty \keywords{} with abstract env.)
	 \section*{\abstractname}\itshape
    }{%
	\par\ignorespacesafterend % \par needed to prevent spurious vertical space after full line in lualatex, 2025/03/18
    }

%%   Nomenclature environment  %%%%%%%%%%%%%%%%%%
%%

\newlength\nomenwidth
\newlength\savitemsep

\NewDocumentCommand\entry{m m}{% simplified greatly 2024/01/18
             \item[{#1}\hfill]#2%
             \@itempenalty=-\@lowpenalty
}

%% A separate command for nomenclature subheadings, 2026/12/01 
\ExplSyntaxOn
\NewDocumentCommand\EntryHeading{m}{%
	\itemsep3\p@ plus 1\p@ minus 1\p@
    \@itempenalty -500 \scan_stop: % \item omits this at the top of the list
    \item[\tag_struct_begin:n { tag = Nomenclature_entry_heading } \emph{#1} \tag_struct_end: \hfill]
    \group_begin:
        \tagpdfsetup { para/tagging = false }
        \mbox{} \par % sets the label; no Part/P is created
    \group_end:
    \setlength{\itemsep}{\savitemsep}
    \@itempenalty=\@M
}

%%   Increase first optional argument to a dimension > 2em if wide entries cause undesired misalignment of columns. 
%%   Second optional argument can be used to rename the environment, e.g., to List of Symbols.
\NewDocumentEnvironment{nomenclature}{O{2em} O{\nomname}}{%
        \setlength{\nomenwidth}{#1}
        \section*{#2}
        \raggedright
        \tag_struct_begin:n { tag = Nomenclature_list }
        \begin{list}{}{%
             \setlength{\itemsep}{0pt}%
             \setlength{\parsep}{\itemsep}%
             \setlength{\labelsep}{1em}%
             \setlength{\labelwidth}{\nomenwidth}%
             \setlength{\leftmargin}{\labelwidth}%
             \addtolength{\leftmargin}{\labelsep}%
			 \setlength{\savitemsep}{\itemsep}%
        }%
}{\end{list}
  \tag_struct_end:
  \ignorespacesafterend
}
\ExplSyntaxOff

%%%%%%%%%%%%%%%%%  Headers and Title  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ExplSyntaxOn

\tl_new:N   \g__asmeconf_confname_tl	
\tl_gset:Nn \g__asmeconf_confname_tl    { {\itshape Missing~conference~name!}    }
\tl_new:N   \g__asmeconf_confacronym_tl
\tl_gset:Nn \g__asmeconf_confacronym_tl { {\itshape Missing~conference~acronym!} }
\tl_new:N   \g__asmeconf_confdate_tl
\tl_gset:Nn \g__asmeconf_confdate_tl    { {\itshape Missing~conference~date!}    }
\tl_new:N   \g__asmeconf_confcity_tl
\tl_gset:Nn \g__asmeconf_confcity_tl    { {\itshape Missing~conference~city!}    }
\tl_new:N   \g__asmeconf_papernumber_tl
\tl_gset:Nn \g__asmeconf_papernumber_tl { Add~paper~number                       }
\tl_new:N   \g__asmeconf_papertitle_tl
\tl_gset:Nn \g__asmeconf_papertitle_tl  { {\itshape Missing~title!}  }

\NewDocumentCommand\ConfName{+m}  % +m to allow using \par for linebreak, which carries into html conversion
    { \tl_gset:Nn        \g__asmeconf_confname_tl {#1} 
      \tl_gtrim_spaces:N \g__asmeconf_confname_tl
    }
\NewDocumentCommand\ConfDate{m}
    {
      \tl_gset:Nn        \g__asmeconf_confdate_tl {#1}
      \tl_gtrim_spaces:N \g__asmeconf_confdate_tl
    }
\NewDocumentCommand\ConfCity{m}
    { 
      \tl_gset:Nn        \g__asmeconf_confcity_tl {#1} 
      \tl_gtrim_spaces:N \g__asmeconf_confcity_tl
    }

\cs_new_protected:Npn \__asmeconf_gset_upper:Nn #1#2
    {
      \tl_gset:Nn #1 {#2}
      \tl_gtrim_spaces:N #1
      \tl_gset:Ne #1 { \exp_args:No \text_uppercase:n {#1} }
    }
\NewDocumentCommand\ConfAcronym{m}
    { \__asmeconf_gset_upper:Nn \g__asmeconf_confacronym_tl {#1} }
\NewDocumentCommand\PaperNo{m}
    { \__asmeconf_gset_upper:Nn \g__asmeconf_papernumber_tl {#1} }
  
\cs_new_protected:Nn \__asmeconf_gset_papertitle:n
  {
    \tl_gset:Nn \g__asmeconf_papertitle_tl {#1}
    \tl_gtrim_spaces:N \g__asmeconf_papertitle_tl
    \gdef\@title{#1}% added 2024/07/28, use \gdef for consistency with other latex usage
    %\typeout{^^J \@title ^^J}
  }

\cs_new_protected:Nn \__asmeconf_nbaseline_skip:n {
 	\skip_vertical:n { #1\baselineskip } 
}

\cs_new_protected:Nn \__asmeconf_headertitle: {
	\group_begin:
    	\bfseries\sffamily
        \legacy_if:nTF { asmeconf@nohead }{
    		\__asmeconf_nbaseline_skip:n {5}
    		{ \LARGE \hbox:n { } \__asmeconf_nbaseline_skip:n {1} }
    		\__asmeconf_nbaseline_skip:n {3}
	    }{
            \group_begin: 
                \tag_struct_begin:n { tag= Conference_information }
                    \raggedleft
                    \g__asmeconf_confname_tl \par
                    \g__asmeconf_confacronym_tl \par
                    \g__asmeconf_confdate_tl ,\c_space_tl \g__asmeconf_confcity_tl \par
                \tag_struct_end:
            \group_end:
            \__asmeconf_nbaseline_skip:n {1.6} % was 2.0 with \parbox
            \group_begin:
                \tag_struct_begin:n { tag= Paper_number }
                    \raggedleft \LARGE
                    \g__asmeconf_papernumber_tl \par
                \tag_struct_end:
            \group_end:
            \__asmeconf_nbaseline_skip:n {2.8} % was 3 with \parbox
        }
        \group_begin:
            \mathversion{sansbold} \centering \large
            \tag_struct_begin:n { tag = Title, title=Title }           % 2026/12/02: Title tag mapping in PDF 2.0 is still under development. 
                                                                       %     See: latex-lab-title.pdf.  Retaining the default arrangement for the present. 
                 \MakeUppercase{ \g__asmeconf_papertitle_tl } \par % <===  \par makes font leading stick. See adjustment in \__asmeconf_maketitlepage: 
            \tag_struct_end:										   
        \group_end:
	\group_end:
}

%%%%%%%%%%%   Author and affiliation block  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Inline author style resets the footnote mark; save the definitions so we can restore them later

%% Flag for joint first authors (two or more)
\bool_new:N \g__asmeconf_JA_bool

\NewDocumentCommand{\JointFirstAuthor}{}{%
	\bool_gset_true:N \g__asmeconf_JA_bool
    \ifac@fontspec
      	\textsuperscript{{\textrm{\textdagger}}}\ignorespaces % modified to be [untagged] text not math formula, 2026/11/29
    \else
      	\textsuperscript{\textbf{\textrm{\textdagger}}}\ignorespaces
    \fi
}

\int_new:N \g__asmeconf_CA_int % count number of corresponding authors, zero or more.
\tl_new:N  \g__asmeconf_CAsep_tl
\tl_new:N  \g__asmeconf_CAemail_tl
%
\NewDocumentCommand\CorrespondingAuthor{>{\TrimSpaces} m}{% Rev. 2020/12/29 (CA email mandatory, possibly empty); rev. 2026/12/03 used \textasteriskcentered
	\int_gincr:N \g__asmeconf_CA_int
	\tl_if_blank:nF {#1}
	    {
	      \tl_if_empty:NTF  \g__asmeconf_CAemail_tl
	          { \tl_gset:Nn \g__asmeconf_CAemail_tl {#1} }
	          { \tl_gput_right:Nn \g__asmeconf_CAemail_tl { ,~#1 } }
	      \tl_gset:Nn \g__asmeconf_CAsep_tl { : \c_space_tl }
	    }
	    \textsuperscript{\textbf{\textrm{\textasteriskcentered}}}\ignorespaces
	    % \ignorespaces removes trailing space in the grid layout; inline layout's spacing is handled by \__asmeconf_note_comma:
        % {\mathversion{bold}$^{\ast}$}%  U+2217 (unicode-math \ast) is remapped by some main languages; also, it is tagged as a math formula.
}

% a helper for stripping commands and ~ from author token lists
\tl_new:N \g__asmeconf_authors_tl
\cs_new_protected:Npn \__asmeconf_strip_marks:N #1
  {
    \regex_replace_all:nnN { \cA\~ } { \  } #1 % Replaces ~ by a space
    \regex_replace_all:nnN % Deletes \affil{..} and \CorrespondingAuthor{..} with their (unnested) arguments, and \JointFirstAuthor
      { \c{affil|CorrespondingAuthor} \cB. .*? \cE. | \c{JointFirstAuthor} } { } #1
  }
  
% another helper to check the affiliation number for bad input
\regex_const:Nn \c__asmeconf_affilno_regex { \A \s* \d+ \s* \Z }
\msg_new:nnn { \ClassName } { badaffilno }
    { Affiliation~number~'#1'~is~missing~or\\ not~a~whole~number. }
    
\ExplSyntaxOff

%%%% option to use the traditional grid layout of authors or the inline style

\ifasmeconf@grid
	\ClassNoteNoLine{\ClassName}{Selected option for a grid of author blocks}%
    
    %%%%%%%%%%%%%%%%%%%%  Gridded author layout  %%%%%%%%%%%%%%%%%%%%%%%%%
	%%
	%% converted to expl3 18 August 2024; revised 2026/11/30
	%%
    %% Allows for up to fifteen author blocks.

	\ExplSyntaxOn
	
	\dim_new:N    \g__asmeconf_coffinsep_dim 
	\dim_gset:Nn  \g__asmeconf_coffinsep_dim { 0.03\textwidth }

	\dim_new:N    \g__asmeconf_authorblockwidth_dim 
	\dim_gset:Nn  \g__asmeconf_authorblockwidth_dim { 0.3\textwidth }

 	\int_new:N    \g__asmeconf_affiltagno_int
    \int_new:N    \g__asmeconf_authorcnt_int

	\seq_new:N    \g__asmeconf_author_seq
	\seq_new:N    \g__asmeconf_authoraffil_seq
    \seq_new:N    \g__asmeconf_affiliation_seq

    \NewDocumentCommand\SetAuthors{>{\SplitList{,}}m}{
    	\ProcessList{#1}{ \__asmeconf_gset_author:n }
		}
	
	\cs_new_protected:Nn \__asmeconf_gset_author:n
     {  \tl_if_empty:nTF {#1} 
	        { \msg_warning:nn { \ClassName } { missingauthor } }
    	    {
    		  \int_gincr:N        \g__asmeconf_authorcnt_int
              \seq_gput_right:Nn  \g__asmeconf_author_seq      {#1}
    		  \__asmeconf_stripaffilnumber:n { #1 }
    		  \seq_gput_right:Nn  \g__asmeconf_affiliation_seq {} % add an empty slot, filled later by \SetAffiliation	
    		  \seq_gput_right:NV  \g__asmeconf_authoraffil_seq \g__asmeconf_affiltagno_int
    		}	
	 }
	\msg_new:nnn { \ClassName } { missingauthor } 
	    { Missing~author~name,~check~for~extra~comma~in~\iow_char:N\\SetAuthors! }

	%% The following captures the affiliation tag number from the \SetAuthors command.
	%% It would be simpler to replace \affil{#} by an additional _argument_ in \SetAuthors; 
	%%    however, legacy syntax seem pretty locked in...
    \cs_new_protected:Npn \__asmeconf_stripaffilnumber:n #1
        { \__asmeconf_get_affil:w #1 \affil { \q_nil } \q_stop }
    
    \cs_new_protected:Npn \__asmeconf_get_affil:w #1 \affil #2 #3 \q_stop
        {
          \int_gzero:N \g__asmeconf_affiltagno_int
          \tl_if_blank:nT {#1}
            { \msg_warning:nn { \ClassName } { missingauthorname } }
          \quark_if_nil:nF {#2} % F: an \affil was found
            {
              \regex_if_match:NnTF \c__asmeconf_affilno_regex {#2} % check for bad characters in \affil{..}
                { \int_gset:Nn \g__asmeconf_affiltagno_int {#2} }
                { \msg_warning:nnn { \ClassName } { badaffilno } {#2} }
            }
        }
    \msg_new:nnn { \ClassName } { missingauthorname }
        { Author~entry~has~no~name~before~\iow_char:N\\affil. }
    \msg_new:nnn { \ClassName } { missingaffilno } 
        { Missing~number~in~\affil{..}~tag! }

    \NewDocumentCommand\affil{m}{}
   
    \NewDocumentCommand\SetAffiliation{mm}{
  		 \seq_gset_item:Nnn  \g__asmeconf_affiliation_seq {#1} {#2} % this command added to expl3 2021/04/29
    	}

    \coffin_new:N \l__asmeconf_authorblock_coffin
    \int_step_inline:nn { 5 } { \coffin_new:c { g__asmeconf_authorrow_ \int_to_roman:n {#1} _coffin } }   

    \int_new:N  \l__asmeconf_authoraffilno_int
	\cs_new_protected:Nn \__asmeconf_setauthorblock: {
    	\int_step_inline:nn { 5 } { \coffin_gclear:c { g__asmeconf_authorrow_ \int_to_roman:n {##1} _coffin } }
        \int_compare:nNnT { \g__asmeconf_authorcnt_int } > { 15 }
             { \msg_error:nn { \ClassName } { too-many-for-grid } }
  	    \centering  % centers both coffins and coffin contents
	    \int_step_inline:nn { \int_min:nn { \g__asmeconf_authorcnt_int } { 15 } }
          {
            \vcoffin_set:Nnn \l__asmeconf_authorblock_coffin { \g__asmeconf_authorblockwidth_dim }
              {
            	\tag_struct_begin:n { tag = Author_affiliation }
	                \sffamily
            	    \textbf{ \seq_item:Nn \g__asmeconf_author_seq { ##1 }} \\
					\int_set:Nn \l__asmeconf_authoraffilno_int { \seq_item:Nn \g__asmeconf_authoraffil_seq { ##1 } }
					\tl_set:Ne  \l_tmpa_tl { \seq_item:Nn \g__asmeconf_affiliation_seq { \l__asmeconf_authoraffilno_int } }  
					\tl_if_empty:NTF \l_tmpa_tl
						{ \msg_warning:nnn { \ClassName } { missing-affiliation } {##1}  
						}{
						\l_tmpa_tl
						}
        			\par
			    \tag_struct_end:
			  }
            \coffin_gjoin:cnnNnnnn
              { g__asmeconf_authorrow_ \int_to_roman:n { \int_div_truncate:nn { ##1 - 1 } { 3 } + 1 } _coffin }
              { r } { t } \l__asmeconf_authorblock_coffin { l } { t }
              { \int_compare:nNnTF { \int_mod:nn { ##1 - 1 } { 3 } } = { 0 } { 0pt } { \g__asmeconf_coffinsep_dim } }
              { 0pt }
          }
	}

	\msg_new:nnn  { \ClassName } { missing-affiliation } { Missing~affiliation~for~author~no.~#1! }
	\msg_new:nnnn { \ClassName } { too-many-for-grid }     { The~class~is~programmed~for~a~maximum~of~15~author~blocks.} 
	    { For~authors~at~the~same~institution,\\ you~may~put~more~than~one~name~above~a~single~address.\\ 
		  Else~use~the~in-line~author~style,\\ not~the~[grid]~option.} 

	\cs_new_protected:Nn \__asmeconf_constructauthorblock: {
	    \int_step_inline:nnn { 2 }
          { \int_div_truncate:nn { \int_min:nn { \g__asmeconf_authorcnt_int } { 15 } + 2 } { 3 } }
          {
            \coffin_gjoin:Nnncnnnn \g__asmeconf_authorrow_i_coffin { hc } { b }
              { g__asmeconf_authorrow_ \int_to_roman:n {##1} _coffin } { hc } { t } { 0pt } { -1.5\baselineskip }
          }
          \coffin_typeset:Nnnnn \g__asmeconf_authorrow_i_coffin { l } { t } { 0pt } { 0pt }
		  \__asmeconf_gset_concataut:
          \cs_gset:Npn \@author { \tl_use:N \g__asmeconf_authors_tl }
    }
    
    % build comma-separated list of author names
	\seq_new:N \l__asmeconf_names_seq
    \cs_new_protected:Nn \__asmeconf_gset_concataut:
      {
        \seq_clear:N \l__asmeconf_names_seq
        \seq_map_inline:Nn \g__asmeconf_author_seq
          {
            \tl_set:Nn \l__asmeconf_name_tl {##1}
            \__asmeconf_strip_marks:N \l__asmeconf_name_tl % strip commands and ~ from author list
            \seq_put_right:NV \l__asmeconf_names_seq \l__asmeconf_name_tl
          }
       \tl_gset:Ne \g__asmeconf_authors_tl { \seq_use:Nn \l__asmeconf_names_seq { ,~ } }
       %\iow_term:e { Authors:~ \tl_use:N \g__asmeconf_authors_tl } % code for diagnostics only		
      }   
    \ExplSyntaxOff
	   
%%% otherwise use the "new" compact layout of authors
\else
	%%%%%%%%%%%%%%%%%%%%%%   Inline author layout  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
	%%
	%% converted to expl3, 17 August 2024; revised 27 January 2025; revised 2026/11/30
	
	\ExplSyntaxOn
	
    \coffin_new:N \l__asmeconf_affiliationblock_coffin
    \coffin_new:N \l__asmeconf_affiliationsblock_coffin

	\tl_new:N \g__asmeconf_formattedauthors_tl
    \NewDocumentCommand\SetAuthors{m}{
		\tl_gset:Nn \g__asmeconf_formattedauthors_tl 
         {
	         \centering\sffamily\bfseries #1
	     }
	         \tl_set:Nn \l_tmpa_tl {#1}
             \__asmeconf_strip_marks:N    \l_tmpa_tl
             \tl_gset_eq:NN \g__asmeconf_authors_tl \l_tmpa_tl % strip commands and ~ from author list
             \cs_gset:Npn \@author { \tl_use:N \g__asmeconf_authors_tl } % set \@author = list of authors, 2024/07/31
			 %\iow_term:e { Authors:~\@author }% code for diagnostics only
    }

    % Affiliation mark: plain superscript, no footnote machinery
    \seq_new:N \g__asmeconf_affiliations_seq
    \cs_new_protected:Npn \__asmeconf_affil_mark:n #1
        { \mode_leave_vertical: \hbox { \@textsuperscript { \sffamily #1 } } }

    \NewDocumentCommand \SetAffiliation { >{\TrimSpaces} m >{\TrimSpaces} m }
        {
            \tl_if_blank:nTF {#1}
                { \seq_gput_right:Nn \g__asmeconf_affiliations_seq { \centering \sffamily #2 } }
                {
                    \regex_if_match:NnF \c__asmeconf_affilno_regex {#1}
                        { \msg_warning:nnn { \ClassName } { badaffilno } {#1} }
                    \seq_gput_right:Nn \g__asmeconf_affiliations_seq
                        { \centering 
                          \tag_mc_end_push:
                          \tag_struct_begin:n { tag = Affiliation_number }
                             \tag_mc_begin:n {}
                             \__asmeconf_affil_mark:n {#1}
                             \tag_mc_end:
                          \tag_struct_end:
                          \tag_mc_begin_pop:n { }
                          \sffamily #2
                        }
                }
        }

    \NewDocumentCommand \affil { >{\TrimSpaces} m }
        {
            \regex_if_match:NnTF \c__asmeconf_affilno_regex {#1}
                {
                    \kern 0.5pt
                    \__asmeconf_affil_mark:n { \bfseries #1 }
                    \__asmeconf_affil_comma:
                }
                { \msg_warning:nnn { \ClassName } { badaffilno } {#1} }
        }

    % Comma between successive marks, e.g. "1,*" or "1,2,*".
    % A space after the last mark is kept if ordinary text follows.
    \bool_new:N \l__asmeconf_note_space_bool
    \cs_new_protected:Npn \__asmeconf_affil_comma:
        { \peek_after:Nw  \__asmeconf_affil_comma_space: }
    \cs_new_protected:Npn \__asmeconf_affil_comma_space:
        {
            \token_if_space:NTF \l_peek_token
                { \bool_set_true:N  \l__asmeconf_note_space_bool }
                { \bool_set_false:N \l__asmeconf_note_space_bool }
            \peek_remove_spaces:n { \peek_after:Nw \__asmeconf_affil_comma_aux: }
        }
    \cs_new_protected:Npn \__asmeconf_affil_comma_aux:
        {
            \token_case_meaning:NnTF \l_peek_token
                { \affil { } \CorrespondingAuthor { } \JointFirstAuthor { } }
                { \textsuperscript { \mdseries , } }
                { \bool_if:NT \l__asmeconf_note_space_bool { \c_space_tl } }
        }

    \NewCommandCopy { \__asmeconf_saved_CA:n } { \CorrespondingAuthor }

    \RenewDocumentCommand \CorrespondingAuthor { m }
        { \__asmeconf_saved_CA:n {#1} \__asmeconf_affil_comma: }
    \NewCommandCopy \__asmeconf_saved_JA: \JointFirstAuthor

    \RenewDocumentCommand \JointFirstAuthor { }
        { \__asmeconf_saved_JA: \__asmeconf_affil_comma: }            


    % next construct author/affiliation coffin. Revised 2026/12/01
	\cs_new_protected:Nn \__asmeconf_constructaffiliationblock: {
        \leavevmode
    \seq_gremove_duplicates:N \g__asmeconf_affiliations_seq
    \coffin_clear:N \l__asmeconf_affiliationsblock_coffin
    \tagpdfparaOff
    \seq_map_inline:Nn \g__asmeconf_affiliations_seq
        {
          \vcoffin_set:Nnn \l__asmeconf_affiliationblock_coffin { \textwidth } {##1}
          \coffin_join:NnnNnnnn \l__asmeconf_affiliationsblock_coffin { hc } { b }
            \l__asmeconf_affiliationblock_coffin { hc } { t } { 0pt } { -1pt }
        }
    \coffin_typeset:Nnnnn \l__asmeconf_affiliationsblock_coffin { l } { T } { 0pt } { 0pt }
    \tagpdfparaOn 
    \par
    }

    \ExplSyntaxOff
\fi % end if...else for grid

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%% Make the title and author section; revised 2026/11/30

\providecommand{\JAwords}{Joint first authors}
\providecommand{\CAwords}{Corresponding author}
\providecommand{\CAwordsplural}{Corresponding authors}

\ExplSyntaxOn

\cs_new_protected:Nn \__asmeconf_maketitlepage: { % 2025/03/11, removed \MakeTitlePage
    \twocolumn[
		  \__asmeconf_headertitle:
          \__asmeconf_nbaseline_skip:n {1.95} % was 2 with previous \parbox approach to title
          \ifasmeconf@grid
              \tag_struct_begin:n { tag = Authors_affiliations }
                  \__asmeconf_setauthorblock:
                  \__asmeconf_constructauthorblock:
              \tag_struct_end:
          \else
              \tag_struct_begin:n { tag = Authors_affiliations }
                  \group_begin:
                      \tag_struct_begin:n { tag = Authors }
                          \g__asmeconf_formattedauthors_tl \par
                      \tag_struct_end:
                  \group_end:
                  \tag_struct_begin:n { tag = Affiliations }
    		           \__asmeconf_constructaffiliationblock:
    		      \tag_struct_end:
		      \tag_struct_end:
          \fi
          \__asmeconf_nbaseline_skip:n {2.9} % was 3 with previous \parbox approach to authors
    ]
    \group_begin:
          \cs_set:Npn \thefootnote { \fnsymbol { footnote } }
          \bool_if:NT \g__asmeconf_JA_bool { \footnotetext[2]{\JAwords} }
          \int_compare:nNnT { \g__asmeconf_CA_int } > { 0 }
            {
              \footnotetext[1]
                 {
                   \int_compare:nNnTF { \g__asmeconf_CA_int } > { 1 }
                       { \CAwordsplural } { \CAwords }
                   \g__asmeconf_CAsep_tl \g__asmeconf_CAemail_tl
                 }
            }
    \group_end:
}

%% Redefine titling commands from standard LaTeX article class
\RenewDocumentCommand{\maketitle}{}{ \__asmeconf_maketitlepage:    }
\RenewDocumentCommand{\title}{m}{    \__asmeconf_gset_papertitle:n {#1} }

%% Disabling this standard command (inconsistent with this format)
\RenewDocumentCommand{\thanks}{m}{ \msg_warning:nn { \ClassName } { nothanks } }
\msg_new:nnn { \ClassName } { nothanks }
    { \iow_char:N\\thanks~is~not~supported~by~this~class;~its~text~was~dropped. }


\ExplSyntaxOff

%% \versionfootnote produces an unmarked footnote about the version date, to replace "date"
%  ==> This tool is for editing and should not be used in the final draft

%% A hyperlink in this footnote will not function, since NoHyper is used to suppress 'missing anchor' warning
\NewDocumentCommand\versionfootnote{m}{\def\@thefnmark{}\begin{NoHyper}\@footnotetext{#1}\end{NoHyper}}

\RenewDocumentCommand{\date}{m}{\versionfootnote{#1}}% if one wants to use \date this same way; fixed bug 2021/01/14; 
                                                     % use AFTER \begin{document} 


%%%%%%%%%%%%%%  THE REST OF THE CODE DEALS WITH FONTS  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%  Sans serif upright greek and sans mathversion  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% revised 2025/03/23
%
\ifac@fontspec
    \asmeconf@IfLeteTF
    {
        \def\ac@sansgreek{\symlsmgreek}%
        \def\ac@sfbfshift{"AE}% MATHEMATICAL SANS-SERIF BOLD block, U+1D756-1D78F 
        % one-offs to deal with gaps in LeteSansMath-Bold
    	\Umathchardef\tgbdoteq="3  \symtgbop "2250
    }{
        \def\ac@sansgreek{\symfsmgreek}%
        \def\ac@sfbfshift{0}% Fira Math lacks the sans-serif bold block; use MATHEMATICAL BOLD
    }
    % uppercase greek
    \Umathchardef\sfAlpha="0   \ac@sansgreek "0391
    \Umathchardef\sfBeta="0    \ac@sansgreek "0392
    \Umathchardef\sfGamma="0   \ac@sansgreek "0393
    \Umathchardef\sfDelta="0   \ac@sansgreek "0394
    \Umathchardef\sfEpsilon="0 \ac@sansgreek "0395
    \Umathchardef\sfZeta="0    \ac@sansgreek "0396
    \Umathchardef\sfEta="0     \ac@sansgreek "0397
    \Umathchardef\sfTheta="0   \ac@sansgreek "0398
    \Umathchardef\sfIota="0    \ac@sansgreek "0399
    \Umathchardef\sfKappa="0   \ac@sansgreek "039A
    \Umathchardef\sfLambda="0  \ac@sansgreek "039B
    \Umathchardef\sfMu="0      \ac@sansgreek "039C
    \Umathchardef\sfNu="0      \ac@sansgreek "039D
    \Umathchardef\sfXi="0      \ac@sansgreek "039E
    \Umathchardef\sfOmicron="0 \ac@sansgreek "039F
    \Umathchardef\sfPi="0      \ac@sansgreek "03A0
    \Umathchardef\sfRho="0     \ac@sansgreek "03A1
    \Umathchardef\sfSigma="0   \ac@sansgreek "03A3
    \Umathchardef\sfTau="0     \ac@sansgreek "03A4
    \Umathchardef\sfUpsilon="0 \ac@sansgreek "03A5
    \Umathchardef\sfPhi="0     \ac@sansgreek "03A6
    \Umathchardef\sfChi="0     \ac@sansgreek "03A7
    \Umathchardef\sfPsi="0     \ac@sansgreek "03A8
    \Umathchardef\sfOmega="0   \ac@sansgreek "03A9
    %
    % lowercase greek, upright forms selected
    \Umathchardef\sfalpha="0   \ac@sansgreek "03B1 
    \Umathchardef\sfbeta="0    \ac@sansgreek "03B2 
    \Umathchardef\sfgamma="0   \ac@sansgreek "03B3 
    \Umathchardef\sfdelta="0   \ac@sansgreek "03B4 
    \Umathchardef\sfvarepsilon="0 \ac@sansgreek "03B5 % see note below
    \Umathchardef\sfzeta="0    \ac@sansgreek "03B6 
    \Umathchardef\sfeta="0     \ac@sansgreek "03B7 
    \Umathchardef\sftheta="0   \ac@sansgreek "03B8 
    \Umathchardef\sfiota="0    \ac@sansgreek "03B9 
    \Umathchardef\sfkappa="0   \ac@sansgreek "03BA 
    \Umathchardef\sflambda="0  \ac@sansgreek "03BB 
    \Umathchardef\sfmu="0      \ac@sansgreek "03BC 
    \Umathchardef\sfnu="0      \ac@sansgreek "03BD 
    \Umathchardef\sfxi="0      \ac@sansgreek "03BE 
    \Umathchardef\sfomicron="0 \ac@sansgreek "03BF 
    \Umathchardef\sfpi="0      \ac@sansgreek "03C0 
    \Umathchardef\sfrho="0     \ac@sansgreek "03C1 
    \Umathchardef\sfvarsigma="0 \ac@sansgreek "03C2 
    \Umathchardef\sfsigma="0   \ac@sansgreek "03C3 
    \Umathchardef\sftau="0     \ac@sansgreek "03C4 
    \Umathchardef\sfupsilon="0 \ac@sansgreek "03C5 
    \Umathchardef\sfphi="0     \ac@sansgreek "03D5 % interchange, per convention, with \sfvarphi, 2026/11/28 
    \Umathchardef\sfchi="0     \ac@sansgreek "03C7 
    \Umathchardef\sfpsi="0     \ac@sansgreek "03C8 
    \Umathchardef\sfomega="0   \ac@sansgreek "03C9
    %
    % character variants
    \Umathchardef\sfvartheta="0  \ac@sansgreek "03D1
    \Umathchardef\sfvarphi="0    \ac@sansgreek "03D5
    \Umathchardef\sfvarpi="0     \ac@sansgreek "03C6 % interchange, per convention, with \sfphi, 2026/11/28 
    \Umathchardef\sfvarkappa="0  \ac@sansgreek "03F0 
    \Umathchardef\sfvarrho="0    \ac@sansgreek "03F1 
    \Umathchardef\sfvarTheta="0  \ac@sansgreek "03F4
    \Umathchardef\sfepsilon="0   \ac@sansgreek "03F5 % this is the lunate form
    %
    % uppercase bold greek
%    \Umathchardef\sfbfAlpha="0   \ac@sansgreek "1D6A8
%    \Umathchardef\sfbfBeta="0    \ac@sansgreek "1D6A9
%    \Umathchardef\sfbfGamma="0   \ac@sansgreek "1D6AA
%    \Umathchardef\sfbfDelta="0   \ac@sansgreek "1D6AB
%    \Umathchardef\sfbfEpsilon="0 \ac@sansgreek "1D6AC
%    \Umathchardef\sfbfZeta="0    \ac@sansgreek "1D6AD
%    \Umathchardef\sfbfEta="0     \ac@sansgreek "1D6AE
%    \Umathchardef\sfbfTheta="0   \ac@sansgreek "1D6AF
%    \Umathchardef\sfbfIota="0    \ac@sansgreek "1D6B0
%    \Umathchardef\sfbfKappa="0   \ac@sansgreek "1D6B1
%    \Umathchardef\sfbfLambda="0  \ac@sansgreek "1D6B2
%    \Umathchardef\sfbfMu="0      \ac@sansgreek "1D6B3
%    \Umathchardef\sfbfNu="0      \ac@sansgreek "1D6B4
%    \Umathchardef\sfbfXi="0      \ac@sansgreek "1D6B5
%    \Umathchardef\sfbfOmicron="0 \ac@sansgreek "1D6B6
%    \Umathchardef\sfbfPi="0      \ac@sansgreek "1D6B7
%    \Umathchardef\sfbfRho="0     \ac@sansgreek "1D6B8
%    \Umathchardef\sfbfvarTheta="0 \ac@sansgreek "1D6B9
%    \Umathchardef\sfbfSigma="0   \ac@sansgreek "1D6BA
%    \Umathchardef\sfbfTau="0     \ac@sansgreek "1D6BB
%    \Umathchardef\sfbfUpsilon="0 \ac@sansgreek "1D6BC
%    \Umathchardef\sfbfPhi="0     \ac@sansgreek "1D6BD
%    \Umathchardef\sfbfChi="0     \ac@sansgreek "1D6BE
%    \Umathchardef\sfbfPsi="0     \ac@sansgreek "1D6BF
%    \Umathchardef\sfbfOmega="0   \ac@sansgreek "1D6C0
%	%
%    % lowercase bold greek, upright forms selected
%    \Umathchardef\sfbfalpha="0   \ac@sansgreek "1D6C2
%    \Umathchardef\sfbfbeta="0    \ac@sansgreek "1D6C3
%    \Umathchardef\sfbfgamma="0   \ac@sansgreek "1D6C4 
%    \Umathchardef\sfbfdelta="0   \ac@sansgreek "1D6C5
%    \Umathchardef\sfbfvarepsilon="0 \ac@sansgreek "1D6C6 % see note below
%    \Umathchardef\sfbfzeta="0    \ac@sansgreek "1D6C7
%    \Umathchardef\sfbfeta="0     \ac@sansgreek "1D6C8
%    \Umathchardef\sfbftheta="0   \ac@sansgreek "1D6C9
%    \Umathchardef\sfbfiota="0    \ac@sansgreek "1D6CA
%    \Umathchardef\sfbfkappa="0   \ac@sansgreek "1D6CB
%    \Umathchardef\sfbflambda="0  \ac@sansgreek "1D6CC
%    \Umathchardef\sfbfmu="0      \ac@sansgreek "1D6CD
%    \Umathchardef\sfbfnu="0      \ac@sansgreek "1D6CE
%    \Umathchardef\sfbfxi="0      \ac@sansgreek "1D6CF
%    \Umathchardef\sfbfomicron="0 \ac@sansgreek "1D6D0
%    \Umathchardef\sfbfpi="0      \ac@sansgreek "1D6D1
%    \Umathchardef\sfbfrho="0     \ac@sansgreek "1D6D2
%    \Umathchardef\sfbfvarsigma="0 \ac@sansgreek "1D6D3
%    \Umathchardef\sfbfsigma="0   \ac@sansgreek "1D6D4
%    \Umathchardef\sfbftau="0     \ac@sansgreek "1D6D5
%    \Umathchardef\sfbfupsilon="0 \ac@sansgreek "1D6D6
%    \Umathchardef\sfbfphi="0     \ac@sansgreek "1D6DF % interchange, per convention, with \sfbfvarphi, 2026/11/28 
%    \Umathchardef\sfbfchi="0     \ac@sansgreek "1D6D8
%    \Umathchardef\sfbfpsi="0     \ac@sansgreek "1D6D9
%    \Umathchardef\sfbfomega="0   \ac@sansgreek "1D6DA    
%	%
%    % character variants, bold
%    \Umathchardef\sfbfepsilon="0  \ac@sansgreek "1D6DC % this is the lunate form
%    \Umathchardef\sfbfvartheta="0 \ac@sansgreek "1D6DD
%    \Umathchardef\sfbfvarkappa="0 \ac@sansgreek "1D6DE 
%    \Umathchardef\sfbfvarphi="0   \ac@sansgreek "1D6D7 % interchange, per convention, with \sfbfphi, 2026/11/28 
%    \Umathchardef\sfbfvarrho="0   \ac@sansgreek "1D6E0
%	\Umathchardef\sfbfvarpi="0    \ac@sansgreek "1D6E1
	%
% uppercase bold greek
    \Umathchardef\sfbfAlpha="0   \ac@sansgreek \numexpr"1D6A8+\ac@sfbfshift\relax
    \Umathchardef\sfbfBeta="0    \ac@sansgreek \numexpr"1D6A9+\ac@sfbfshift\relax
    \Umathchardef\sfbfGamma="0   \ac@sansgreek \numexpr"1D6AA+\ac@sfbfshift\relax
    \Umathchardef\sfbfDelta="0   \ac@sansgreek \numexpr"1D6AB+\ac@sfbfshift\relax
    \Umathchardef\sfbfEpsilon="0 \ac@sansgreek \numexpr"1D6AC+\ac@sfbfshift\relax
    \Umathchardef\sfbfZeta="0    \ac@sansgreek \numexpr"1D6AD+\ac@sfbfshift\relax
    \Umathchardef\sfbfEta="0     \ac@sansgreek \numexpr"1D6AE+\ac@sfbfshift\relax
    \Umathchardef\sfbfTheta="0   \ac@sansgreek \numexpr"1D6AF+\ac@sfbfshift\relax
    \Umathchardef\sfbfIota="0    \ac@sansgreek \numexpr"1D6B0+\ac@sfbfshift\relax
    \Umathchardef\sfbfKappa="0   \ac@sansgreek \numexpr"1D6B1+\ac@sfbfshift\relax
    \Umathchardef\sfbfLambda="0  \ac@sansgreek \numexpr"1D6B2+\ac@sfbfshift\relax
    \Umathchardef\sfbfMu="0      \ac@sansgreek \numexpr"1D6B3+\ac@sfbfshift\relax
    \Umathchardef\sfbfNu="0      \ac@sansgreek \numexpr"1D6B4+\ac@sfbfshift\relax
    \Umathchardef\sfbfXi="0      \ac@sansgreek \numexpr"1D6B5+\ac@sfbfshift\relax
    \Umathchardef\sfbfOmicron="0 \ac@sansgreek \numexpr"1D6B6+\ac@sfbfshift\relax
    \Umathchardef\sfbfPi="0      \ac@sansgreek \numexpr"1D6B7+\ac@sfbfshift\relax
    \Umathchardef\sfbfRho="0     \ac@sansgreek \numexpr"1D6B8+\ac@sfbfshift\relax
    \Umathchardef\sfbfvarTheta="0 \ac@sansgreek \numexpr"1D6B9+\ac@sfbfshift\relax
    \Umathchardef\sfbfSigma="0   \ac@sansgreek \numexpr"1D6BA+\ac@sfbfshift\relax
    \Umathchardef\sfbfTau="0     \ac@sansgreek \numexpr"1D6BB+\ac@sfbfshift\relax
    \Umathchardef\sfbfUpsilon="0 \ac@sansgreek \numexpr"1D6BC+\ac@sfbfshift\relax
    \Umathchardef\sfbfPhi="0     \ac@sansgreek \numexpr"1D6BD+\ac@sfbfshift\relax
    \Umathchardef\sfbfChi="0     \ac@sansgreek \numexpr"1D6BE+\ac@sfbfshift\relax
    \Umathchardef\sfbfPsi="0     \ac@sansgreek \numexpr"1D6BF+\ac@sfbfshift\relax
    \Umathchardef\sfbfOmega="0   \ac@sansgreek \numexpr"1D6C0+\ac@sfbfshift\relax
	%
    % lowercase bold greek, upright forms selected
    \Umathchardef\sfbfalpha="0   \ac@sansgreek \numexpr"1D6C2+\ac@sfbfshift\relax
    \Umathchardef\sfbfbeta="0    \ac@sansgreek \numexpr"1D6C3+\ac@sfbfshift\relax
    \Umathchardef\sfbfgamma="0   \ac@sansgreek \numexpr"1D6C4+\ac@sfbfshift\relax
    \Umathchardef\sfbfdelta="0   \ac@sansgreek \numexpr"1D6C5+\ac@sfbfshift\relax
    \Umathchardef\sfbfvarepsilon="0 \ac@sansgreek \numexpr"1D6C6+\ac@sfbfshift\relax % see note below
    \Umathchardef\sfbfzeta="0    \ac@sansgreek \numexpr"1D6C7+\ac@sfbfshift\relax
    \Umathchardef\sfbfeta="0     \ac@sansgreek \numexpr"1D6C8+\ac@sfbfshift\relax
    \Umathchardef\sfbftheta="0   \ac@sansgreek \numexpr"1D6C9+\ac@sfbfshift\relax
    \Umathchardef\sfbfiota="0    \ac@sansgreek \numexpr"1D6CA+\ac@sfbfshift\relax
    \Umathchardef\sfbfkappa="0   \ac@sansgreek \numexpr"1D6CB+\ac@sfbfshift\relax
    \Umathchardef\sfbflambda="0  \ac@sansgreek \numexpr"1D6CC+\ac@sfbfshift\relax
    \Umathchardef\sfbfmu="0      \ac@sansgreek \numexpr"1D6CD+\ac@sfbfshift\relax
    \Umathchardef\sfbfnu="0      \ac@sansgreek \numexpr"1D6CE+\ac@sfbfshift\relax
    \Umathchardef\sfbfxi="0      \ac@sansgreek \numexpr"1D6CF+\ac@sfbfshift\relax
    \Umathchardef\sfbfomicron="0 \ac@sansgreek \numexpr"1D6D0+\ac@sfbfshift\relax
    \Umathchardef\sfbfpi="0      \ac@sansgreek \numexpr"1D6D1+\ac@sfbfshift\relax
    \Umathchardef\sfbfrho="0     \ac@sansgreek \numexpr"1D6D2+\ac@sfbfshift\relax
    \Umathchardef\sfbfvarsigma="0 \ac@sansgreek \numexpr"1D6D3+\ac@sfbfshift\relax
    \Umathchardef\sfbfsigma="0   \ac@sansgreek \numexpr"1D6D4+\ac@sfbfshift\relax
    \Umathchardef\sfbftau="0     \ac@sansgreek \numexpr"1D6D5+\ac@sfbfshift\relax
    \Umathchardef\sfbfupsilon="0 \ac@sansgreek \numexpr"1D6D6+\ac@sfbfshift\relax
    \Umathchardef\sfbfphi="0     \ac@sansgreek \numexpr"1D6DF+\ac@sfbfshift\relax % stroked form (phi symbol)
    \Umathchardef\sfbfchi="0     \ac@sansgreek \numexpr"1D6D8+\ac@sfbfshift\relax
    \Umathchardef\sfbfpsi="0     \ac@sansgreek \numexpr"1D6D9+\ac@sfbfshift\relax
    \Umathchardef\sfbfomega="0   \ac@sansgreek \numexpr"1D6DA+\ac@sfbfshift\relax
	%
    % character variants, bold
    \Umathchardef\sfbfepsilon="0  \ac@sansgreek \numexpr"1D6DC+\ac@sfbfshift\relax % this is the lunate form
    \Umathchardef\sfbfvartheta="0 \ac@sansgreek \numexpr"1D6DD+\ac@sfbfshift\relax
    \Umathchardef\sfbfvarkappa="0 \ac@sansgreek \numexpr"1D6DE+\ac@sfbfshift\relax
    \Umathchardef\sfbfvarphi="0   \ac@sansgreek \numexpr"1D6D7+\ac@sfbfshift\relax % loopy form
    \Umathchardef\sfbfvarrho="0   \ac@sansgreek \numexpr"1D6E0+\ac@sfbfshift\relax
	\Umathchardef\sfbfvarpi="0    \ac@sansgreek \numexpr"1D6E1+\ac@sfbfshift\relax
    %
	% stand-ins for symbols def'd in pdflatex
	\Umathchardef\sfnabla="0      \ac@sansgreek "2207  % NABLA
    \Umathchardef\sfitnabla="0    \ac@sansgreek "1D6FB % MATHEMATICAL ITALIC NABLA
    \Umathchardef\sfitvarkappa="0 \ac@sansgreek "1D718 % MATHEMATICAL ITALIC KAPPA SYMBOL
    \Umathchardef\sfhslash="0     \ac@sansgreek "210F  % PLANCK CONSTANT OVER TWO PI
    \Umathchardef\sfhbar="0       \ac@sansgreek "210F  % PLANCK CONSTANT OVER TWO PI
    %
\else
    %% Provide sans-serif *upright* Greek letters, following a suggestion by Michael Sharpe (March 2019).
    %% Following Sharpe's newtxsf implementation of the STIX fonts, under the LaTeX Project Public License.
    %% (Note that \mathversion{sansbold} provides sans-serif *italic* Greek letters.) Various edits 2021/01/25
    
    \DeclareSymbolFont{lettersAB}{U}{ntxsfmia}{m}{it}
    \SetSymbolFont{lettersAB}{bold}{U}{ntxsfmia}{b}{it}
    \SetSymbolFont{lettersAB}{sansbold}{U}{ntxsfmia}{b}{it}% added 2021/01/25, to get this bold in captions, etc.
    
    \DeclareMathSymbol{\sfGamma}{\mathalpha}{lettersAB}{0}% adjust to avoid overwriting newtxmath commands, 2021/01/25
    \DeclareMathSymbol{\sfDelta}{\mathalpha}{lettersAB}{1}
    \DeclareMathSymbol{\sfTheta}{\mathalpha}{lettersAB}{2}
    \DeclareMathSymbol{\sfLambda}{\mathalpha}{lettersAB}{3}
    \DeclareMathSymbol{\sfXi}{\mathalpha}{lettersAB}{4}
    \DeclareMathSymbol{\sfPi}{\mathalpha}{lettersAB}{5}
    
    \DeclareMathSymbol{\sfSigma}{\mathalpha}{lettersAB}{6}
    \DeclareMathSymbol{\sfUpsilon}{\mathalpha}{lettersAB}{7}
    \DeclareMathSymbol{\sfPhi}{\mathalpha}{lettersAB}{8}
    \DeclareMathSymbol{\sfPsi}{\mathalpha}{lettersAB}{9}
    \DeclareMathSymbol{\sfOmega}{\mathalpha}{lettersAB}{10}
    
    \DeclareMathSymbol{\sfalpha}{\mathord}{lettersAB}{11}
    \DeclareMathSymbol{\sfbeta}{\mathord}{lettersAB}{12}
    \DeclareMathSymbol{\sfgamma}{\mathord}{lettersAB}{13}
    \DeclareMathSymbol{\sfdelta}{\mathord}{lettersAB}{14}
    \DeclareMathSymbol{\sfepsilon}{\mathord}{lettersAB}{15}
    
    \DeclareMathSymbol{\sfzeta}{\mathord}{lettersAB}{16}
    \DeclareMathSymbol{\sfeta}{\mathord}{lettersAB}{17}
    \DeclareMathSymbol{\sftheta}{\mathord}{lettersAB}{18}
    \DeclareMathSymbol{\sfiota}{\mathord}{lettersAB}{19}
    \DeclareMathSymbol{\sfkappa}{\mathord}{lettersAB}{20}
    
    \DeclareMathSymbol{\sflambda}{\mathord}{lettersAB}{21}
    \DeclareMathSymbol{\sfmu}{\mathord}{lettersAB}{22}
    \DeclareMathSymbol{\sfnu}{\mathord}{lettersAB}{23}
    \DeclareMathSymbol{\sfxi}{\mathord}{lettersAB}{24}
    \DeclareMathSymbol{\sfpi}{\mathord}{lettersAB}{25}
    
    \DeclareMathSymbol{\sfrho}{\mathord}{lettersAB}{26}
    \DeclareMathSymbol{\sfsigma}{\mathord}{lettersAB}{27}
    \DeclareMathSymbol{\sftau}{\mathord}{lettersAB}{28}
    \DeclareMathSymbol{\sfupsilon}{\mathord}{lettersAB}{29}
    \DeclareMathSymbol{\sfphi}{\mathord}{lettersAB}{30}
    
    \DeclareMathSymbol{\sfchi}{\mathord}{lettersAB}{31}
    \DeclareMathSymbol{\sfpsi}{\mathord}{lettersAB}{32}
    \DeclareMathSymbol{\sfomega}{\mathord}{lettersAB}{33}
    \DeclareMathSymbol{\sfvarepsilon}{\mathord}{lettersAB}{34}
    \DeclareMathSymbol{\sfvartheta}{\mathord}{lettersAB}{35}
    
    \DeclareMathSymbol{\sfvarpi}{\mathord}{lettersAB}{36}% added these 2021/01/25
    \DeclareMathSymbol{\sfvarrho}{\mathord}{lettersAB}{37}
    \DeclareMathSymbol{\sfvarsigma}{\mathord}{lettersAB}{38}
    \DeclareMathSymbol{\sfvarphi}{\mathord}{lettersAB}{39}
    \DeclareMathSymbol{\sfitvarkappa}{\mathord}{lettersAB}{40}
    \DeclareMathSymbol{\sfvarkappa}{\mathord}{lettersAB}{41}% looks same as {40}
    \DeclareMathSymbol{\sfitnabla}{\mathord}{lettersAB}{42}
    \DeclareMathSymbol{\sfnabla}{\mathord}{lettersAB}{43}
    \DeclareMathSymbol{\sfhslash}{\mathord}{lettersAB}{52}% this is not upright
    \DeclareMathSymbol{\sfhbar}{\mathord}{lettersAB}{53}%   this is not upright
    
    \DeclareMathAccent{\grave}{\mathord}{lettersAB}{254}% added these after bug report 2021/01/24; 
    \DeclareMathAccent{\acute}{\mathord}{lettersAB}{255}%   they apply to all math versions, not only sans
    \DeclareMathAccent{\check}{\mathord}{lettersAB}{186}
    \DeclareMathAccent{\breve}{\mathord}{lettersAB}{187}
    \DeclareMathAccent{\bar}{\mathord}{lettersAB}{221}
    \DeclareMathAccent{\mathring}{\mathord}{lettersAB}{222}
    \DeclareMathAccent{\hat}{\mathord}{lettersAB}{223}
    \DeclareMathAccent{\dot}{\mathord}{lettersAB}{224}
    \DeclareMathAccent{\tilde}{\mathord}{lettersAB}{219}
    
    % stand-ins for symbols defined in the Unicode branch
    \newcommand\sfvarTheta{\sfTheta}% no separate glyph in ntxsfmia
    \ExplSyntaxOn
      \cs_new_protected:Npn \__asmeconf_sfcap:nn #1#2
        {
          \cs_new_protected:cpn { sf #1 }   { \mathsf {#2} }
          \cs_new_protected:cpn { sfbf #1 } { \bm { \mathsf {#2} } }
        }
      \__asmeconf_sfcap:nn { Alpha } { A }   \__asmeconf_sfcap:nn { Beta } { B }
      \__asmeconf_sfcap:nn { Epsilon } { E } \__asmeconf_sfcap:nn { Zeta } { Z }
      \__asmeconf_sfcap:nn { Eta } { H }     \__asmeconf_sfcap:nn { Iota } { I }
      \__asmeconf_sfcap:nn { Kappa } { K }   \__asmeconf_sfcap:nn { Mu } { M }
      \__asmeconf_sfcap:nn { Nu } { N }      \__asmeconf_sfcap:nn { Omicron } { O }
      \__asmeconf_sfcap:nn { Rho } { P }     \__asmeconf_sfcap:nn { Tau } { T }
      \__asmeconf_sfcap:nn { Chi } { X }     \__asmeconf_sfcap:nn { omicron } { o }
      \clist_map_inline:nn
        { Gamma, Delta, Theta, varTheta, Lambda, Xi, Pi, Sigma, Upsilon, Phi, Psi, Omega,
          alpha, beta, gamma, delta, epsilon, varepsilon, zeta, eta, theta, vartheta,
          iota, kappa, varkappa, lambda, mu, nu, xi, pi, varpi, rho, varrho,
          sigma, varsigma, tau, upsilon, phi, varphi, chi, psi, omega }
        { \cs_new_protected:cpn { sfbf #1 } { \bm { \use:c { sf #1 } } } }
    \ExplSyntaxOff
    %
\fi

%%%%%%%%%%%%%%%%%%  Times-like fonts for specific languages  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ifasmeconf@pdftex
	% pdfTeX only. The LuaLaTeX [nofontspec] branch has no Vietnamese, Greek, or Cyrillic text fonts.
	\AddToHook{begindocument/before}{% before the .aux is read (babel@aux selects these encodings)
        \ifac@vietnamese
            \DeclareFontFamilySubstitution{T5}{\rmdefault}{qtm}
            \DeclareFontFamilySubstitution{T5}{\ttdefault}{qcr}
        \fi
        \ifac@greek
            \DeclareFontFamilySubstitution{LGR}{\rmdefault}{artemisia}
            \DeclareFontFamilySubstitution{LGR}{\sfdefault}{maksf}
            \DeclareFontFamilySubstitution{LGR}{\ttdefault}{DejaVuSansMono-TLF}
        \fi
        \ifac@cyrillic
            \DeclareFontFamilySubstitution{T2A}{\rmdefault}{PTSerif-TLF}
            \DeclareFontFamilySubstitution{T2A}{\sfdefault}{PTSans-TLF}
            \DeclareFontFamilySubstitution{T2A}{\ttdefault}{PTMono}
        \fi
    }
	\ifac@vietnamese
%
		% Vietnamese is in T5 encoding, can use Tex Gyre Termes font (qtm); 
    	% qhv = Heros (helvetica). We get the right font w/o loading this.        	
    	% qcr = Cursor (monospaced) is poor match to inconsolata; qhv (the sf font) matches better, but isn't monospaced.
%
    	% From TeX Gyre Termes and Cursor .fd files by B. Jackowski and J. M. Nowacki, released under the GUST license
        \begingroup
        \nfss@catcodes
%        
        \def\qtm@scale{s*[0.97]}
        \DeclareFontFamily{T5}{qtm}{}% not adjusting wordspacing
        \DeclareFontShape{T5}{qtm}{b}{sc}{<-> \qtm@scale t5-qtmb-sc}{}
        \DeclareFontShape{T5}{qtm}{b}{n}{<-> \qtm@scale t5-qtmb}{}
        \DeclareFontShape{T5}{qtm}{b}{scit}{<-> \qtm@scale t5-qtmbi-sc}{}
        \DeclareFontShape{T5}{qtm}{b}{it}{<-> \qtm@scale t5-qtmbi}{}
        \DeclareFontShape{T5}{qtm}{m}{sc}{<-> \qtm@scale t5-qtmr-sc}{}
        \DeclareFontShape{T5}{qtm}{m}{n}{<-> \qtm@scale t5-qtmr}{}
        \DeclareFontShape{T5}{qtm}{m}{scit}{<-> \qtm@scale t5-qtmri-sc}{}
        \DeclareFontShape{T5}{qtm}{m}{it}{<-> \qtm@scale t5-qtmri}{}
        \DeclareFontShape{T5}{qtm}{bx}{sc}{<->ssub * qtm/b/sc}{}
        \DeclareFontShape{T5}{qtm}{bx}{n}{<->ssub * qtm/b/n}{}
        \DeclareFontShape{T5}{qtm}{bx}{scit}{<->ssub * qtm/b/scit}{}
        \DeclareFontShape{T5}{qtm}{bx}{it}{<->ssub * qtm/b/it}{}
        \DeclareFontShape{T5}{qtm}{b}{sl}{<->sub * qtm/b/it}{}
        \DeclareFontShape{T5}{qtm}{m}{sl}{<->sub * qtm/m/it}{}
        \DeclareFontShape{T5}{qtm}{b}{scsl}{<->sub * qtm/b/scit}{}
        \DeclareFontShape{T5}{qtm}{m}{scsl}{<->sub * qtm/m/scit}{}
%                
        \def\qcr@scale{s*[0.95]}
        \DeclareFontFamily{T5}{qcr}{}% not adjusting wordspacing
        \DeclareFontShape{T5}{qcr}{b}{sc}{<-> \qcr@scale t5-qcrb-sc}{}
        \DeclareFontShape{T5}{qcr}{b}{n}{<-> \qcr@scale t5-qcrb}{}
        \DeclareFontShape{T5}{qcr}{b}{scit}{<-> \qcr@scale t5-qcrbi-sc}{}
        \DeclareFontShape{T5}{qcr}{b}{it}{<-> \qcr@scale t5-qcrbi}{}
        \DeclareFontShape{T5}{qcr}{m}{sc}{<-> \qcr@scale t5-qcrr-sc}{}
        \DeclareFontShape{T5}{qcr}{m}{n}{<-> \qcr@scale t5-qcrr}{}
        \DeclareFontShape{T5}{qcr}{m}{scit}{<-> \qcr@scale t5-qcrri-sc}{}
        \DeclareFontShape{T5}{qcr}{m}{it}{<-> \qcr@scale t5-qcrri}{}
        \DeclareFontShape{T5}{qcr}{bx}{sc}{<->ssub * qcr/b/sc}{}
        \DeclareFontShape{T5}{qcr}{bx}{n}{<->ssub * qcr/b/n}{}
        \DeclareFontShape{T5}{qcr}{bx}{scit}{<->ssub * qcr/b/scit}{}
        \DeclareFontShape{T5}{qcr}{bx}{it}{<->ssub * qcr/b/it}{}
        \DeclareFontShape{T5}{qcr}{b}{sl}{<->sub * qcr/b/it}{}
        \DeclareFontShape{T5}{qcr}{m}{sl}{<->sub * qcr/m/it}{}
        \DeclareFontShape{T5}{qcr}{b}{scsl}{<->sub * qcr/b/scit}{}
        \DeclareFontShape{T5}{qcr}{m}{scsl}{<->sub * qcr/m/scit}{}
    	\endgroup
    \fi % end \ifac@vietnamese
%
    \ifac@greek
        %% Based on Artemisia fd files by A. Tsolomitis and ideas from substitutefont package by G. Milde, both LaTeX Public License.
        \begingroup
        \nfss@catcodes
%        
        \def\artemisiasc@scaled{s*[0.95]}
        \def\artemisia@scaled{s*[0.93]}
        \DeclareFontFamily{LGR}{artemisia}{%
        	\fontdimen2\font=.25\dimexpr\f@size\p@\relax
    		\fontdimen3\font=.2\dimexpr\f@size\p@\relax
    		\fontdimen4\font=.1\dimexpr\f@size\p@\relax
    		}% word spacing matched to newtxtext (tighter)
        \DeclareFontShape{LGR}{artemisia}{m}{n}{<->  \artemisia@scaled gartemisiarg6a}{}
        \DeclareFontShape{LGR}{artemisia}{m}{it}{<-> \artemisia@scaled gartemisiai6a}{}
        \DeclareFontShape{LGR}{artemisia}{b}{n}{<->  \artemisia@scaled gartemisiab6a}{}
        \DeclareFontShape{LGR}{artemisia}{b}{it}{<-> \artemisia@scaled gartemisiabi6a}{}
        \DeclareFontShape{LGR}{artemisia}{m}{sl}{<-> \artemisia@scaled gartemisiao6a}{}
        \DeclareFontShape{LGR}{artemisia}{b}{sl}{<-> \artemisia@scaled gartemisiabo6a}{}
        \DeclareFontShape{LGR}{artemisia}{m}{sc}{<-> \artemisiasc@scaled gartemisiasc6a}{}
        \DeclareFontShape{LGR}{artemisia}{m}{sco}{<->\artemisiasc@scaled gartemisiasco6a}{}
%        
        %% newtx names oblique sc as both scit and scsl. ("largesc" option of newtx is different font, not a scaling.) 
        \DeclareFontShape{LGR}{artemisia}{m}{scsl}{<->\artemisiasc@scaled gartemisiasco6a}{}% sco
        \DeclareFontShape{LGR}{artemisia}{m}{scit}{<->\artemisiasc@scaled gartemisiasco6a}{}% sco
%        
        \DeclareFontShape{LGR}{artemisia}{bx}{n}{<-> \artemisia@scaled gartemisiab6a}{}
        \DeclareFontShape{LGR}{artemisia}{bx}{it}{<->\artemisia@scaled gartemisiabi6a}{}
        \DeclareFontShape{LGR}{artemisia}{bx}{sl}{<->\artemisia@scaled gartemisiabo6a}{}
%        
        % Sans Serif Greek font Kerkis
        % Based on Kerkis fd file, by Antonis Tsolomitis, under the LaTeX Project Public License
        \def\kerkissf@scaled{s*[0.95]}
        \DeclareFontFamily{LGR}{maksf}{}% not adjusting wordspacing
        \DeclareFontShape{LGR}{maksf}{m}{n}{<-> \kerkissf@scaled gksf7t}{}
        \DeclareFontShape{LGR}{maksf}{m}{it}{<->\kerkissf@scaled gksfi7t}{}  
        \DeclareFontShape{LGR}{maksf}{m}{sl}{<->\kerkissf@scaled gksfi7t}{}
        \DeclareFontShape{LGR}{maksf}{m}{sc}{<->\kerkissf@scaled gksfsc7t}{}
        \DeclareFontShape{LGR}{maksf}{b}{n}{ <->\kerkissf@scaled gksfb7t}{}  
        \DeclareFontShape{LGR}{maksf}{b}{it}{<->\kerkissf@scaled gksfbi7t}{}
        \DeclareFontShape{LGR}{maksf}{b}{sl}{<->\kerkissf@scaled gksfbi7t}{}  
%        
        \DeclareFontShape{LGR}{maksf}{bx}{n}{  <-> \kerkissf@scaled gksfb7t}{}
        \DeclareFontShape{LGR}{maksf}{bx}{it}{ <-> \kerkissf@scaled gksfbi7t}{}
        \DeclareFontShape{LGR}{maksf}{bx}{sl}{ <-> \kerkissf@scaled gksfbi7t}{}
%    
        %% Greek monospaced font, DejaVuSansMono
        %% Based on DejaVu fd files by Pavel Farar, under the LaTeX Project Public License
        \def\DejaVuSansMono@@scale{s*[0.85]}%
        \DeclareFontFamily{LGR}{DejaVuSansMono-TLF}{}% not adjusting wordspacing
%        
        % actual faces, scaled here
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{m}{n}{ <-> \DejaVuSansMono@@scale DejaVuSansMono-tlf-lgr}{}
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{m}{it}{<-> \DejaVuSansMono@@scale DejaVuSansMono-Oblique-tlf-lgr}{}
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{b}{n}{ <-> \DejaVuSansMono@@scale DejaVuSansMono-Bold-tlf-lgr}{}
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{b}{it}{<-> \DejaVuSansMono@@scale DejaVuSansMono-BoldOblique-tlf-lgr}{}
%        
        % substitutions; these take the 0.85 scale from the faces above
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{m}{sl}{<->ssub * DejaVuSansMono-TLF/m/it}{}
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{b}{sl}{<->ssub * DejaVuSansMono-TLF/b/it}{}
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{bx}{n}{<->ssub * DejaVuSansMono-TLF/b/n}{}
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{bx}{it}{<->ssub * DejaVuSansMono-TLF/b/it}{}
        \DeclareFontShape{LGR}{DejaVuSansMono-TLF}{bx}{sl}{<->ssub * DejaVuSansMono-TLF/b/it}{}%
    	\endgroup
    \fi % end \ifac@greek

    \ifac@cyrillic
       %% Paratype fonts for cyrillic, maintained by Pavel Farar, under Latex Project Public License
        \begingroup
        \nfss@catcodes
%        
        \def\PTSerif@@scale{s*[0.95]}% had had 0.94...
        \DeclareFontFamily{T2A}{PTSerif-TLF}{}% not adjusting wordspacing, since it matches newtxtext as is
        \DeclareFontShape{T2A}{PTSerif-TLF}{m}{n}{ <->\PTSerif@@scale PTSerif-Regular-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{m}{it}{<->\PTSerif@@scale PTSerif-Italic-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{b}{n}{ <->\PTSerif@@scale PTSerif-Bold-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{b}{it}{<->\PTSerif@@scale PTSerif-BoldItalic-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{m}{ui}{<->\PTSerif@@scale PTSerif-UprightItalic-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{m}{sl}{<->\PTSerif@@scale PTSerif-Slanted-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{b}{ui}{<->\PTSerif@@scale PTSerif-BoldUprightItalic-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{b}{sl}{<->\PTSerif@@scale PTSerif-BoldSlanted-tlf-t2a}{}
%        
        \DeclareFontShape{T2A}{PTSerif-TLF}{bx}{n}{<->ssub * PTSerif-TLF/b/n}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{bx}{it}{<->ssub * PTSerif-TLF/b/it}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{bx}{ui}{<->ssub * PTSerif-TLF/b/ui}{}
        \DeclareFontShape{T2A}{PTSerif-TLF}{bx}{sl}{<->ssub * PTSerif-TLF/b/sl}{}
%        
        \def\PTSans@@scale{s*[0.94]}%
        \DeclareFontFamily{T2A}{PTSans-TLF}{}% not adjusting wordspacing
        \DeclareFontShape{T2A}{PTSans-TLF}{b}{it}{<->\PTSans@@scale PTSans-BoldItalic-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{b}{n}{<-> \PTSans@@scale PTSans-Bold-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{m}{it}{<->\PTSans@@scale PTSans-Italic-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{m}{n}{<-> \PTSans@@scale PTSans-Regular-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{c}{n}{<-> \PTSans@@scale PTSans-Narrow-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{bc}{n}{<->\PTSans@@scale PTSans-NarrowBold-tlf-t2a}{}
%        
        \DeclareFontShape{T2A}{PTSans-TLF}{m}{sl}{<->ssub * PTSans-TLF/m/it}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{b}{sl}{<->ssub * PTSans-TLF/b/it}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{bx}{sl}{<->ssub * PTSans-TLF/b/it}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{bx}{it}{<->ssub * PTSans-TLF/b/it}{}
        \DeclareFontShape{T2A}{PTSans-TLF}{bx}{n}{<->ssub * PTSans-TLF/b/n}{}
%
        %% the tt cyrillic is slightly larger than the latin characters.    
        \def\PTMono@@scale{s*[0.92]}%
        \DeclareFontFamily{T2A}{PTMono}{}% not adjusting wordspacing
        \DeclareFontShape{T2A}{PTMono}{m}{n}{<-> \PTMono@@scale PTMono-Regular-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTMono}{b}{n}{<-> \PTMono@@scale PTMono-Bold-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTMono}{m}{sl}{<->\PTMono@@scale PTMono-Slanted-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTMono}{b}{sl}{<->\PTMono@@scale PTMono-BoldSlanted-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTMono}{m}{it}{<->\PTMono@@scale PTMono-Slanted-tlf-t2a}{}
        \DeclareFontShape{T2A}{PTMono}{b}{it}{<->\PTMono@@scale PTMono-BoldSlanted-tlf-t2a}{}
%
        \DeclareFontShape{T2A}{PTMono}{bx}{n}{<->ssub * PTMono/b/n}{}
        \DeclareFontShape{T2A}{PTMono}{bx}{sl}{<->ssub * PTMono/b/sl}{}
        \DeclareFontShape{T2A}{PTMono}{bx}{it}{<->ssub * PTMono/b/it}{}
%
       % Alternative T2A monospace; used only if the commented-out \ttdefault substitution is enabled
        \def\DejaVuSansMono@@scale{s*[0.85]}%
        \DeclareFontFamily{T2A}{DejaVuSansMono-TLF}{}% not adjusting wordspacing
%
        % actual faces, scaled here
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{m}{n}{ <-> \DejaVuSansMono@@scale DejaVuSansMono-tlf-t2a}{}
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{m}{it}{<-> \DejaVuSansMono@@scale DejaVuSansMono-Oblique-tlf-t2a}{}
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{b}{n}{ <-> \DejaVuSansMono@@scale DejaVuSansMono-Bold-tlf-t2a}{}
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{b}{it}{<-> \DejaVuSansMono@@scale DejaVuSansMono-BoldOblique-tlf-t2a}{}
%
        % substitutions; these take the 0.85 scale from the faces above
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{m}{sl}{<->ssub * DejaVuSansMono-TLF/m/it}{}
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{b}{sl}{<->ssub * DejaVuSansMono-TLF/b/it}{}
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{bx}{n}{<->ssub * DejaVuSansMono-TLF/b/n}{}
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{bx}{it}{<->ssub * DejaVuSansMono-TLF/b/it}{}
        \DeclareFontShape{T2A}{DejaVuSansMono-TLF}{bx}{sl}{<->ssub * DejaVuSansMono-TLF/b/it}{}%   
        \endgroup 
    \fi % end \ifac@cyrillic
\fi % end \ifasmeconf@pdftex

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%
%% End of file `asmeconf.cls'.

