%%
%% This is file `osgdoc.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% osgdoc.dtx  (with options: `cls')
%% 
%% ========================================================================
%%  osgdoc tools - support for documentation
%% 
%%  (C) 2022-2026 Matthias Werner
%%  E-mail: matthias.werner@informatik.tu-chemnitz.de
%% 
%%  Released under the LaTeX Project Public License v1.3c or later
%%  See http://www.latex-project.org/lppl.txt
%% ========================================================================
%% 
\NeedsTeXFormat{LaTeX2e}[2022/06/01]
\ProvidesExplClass
{osgdoc}
{2026-12-21}
{v0.6.0}
{A thin wrapper around cnltx-doc}
\ExplSyntaxOff
\ExplSyntaxOn
\AddToHook{class/scrartcl/after}{
  \NewCommandCopy{\originalAfterPackage}{\AfterPackage}
  \RenewDocumentCommand{\AfterPackage}{t! m m}{
    \IfBooleanTF{#1}{#3}{%
      \originalAfterPackage{#2}{#3}
    }
  }
}
\AddToHook{class/cnltx-doc/before}{
  \ClassInfo{osgdoc}{Patches~applied~for~cnltx-doc.cls}
}
\RequirePackage{multicol,ragged2e}
\sys_if_engine_luatex:T{
  \RequirePackage{luatex85}
}
\RequirePackage{shellesc}
\declare@file@substitution{libertinehologopatch.sty}{}
\declare@file@substitution{babel.sty}{}

\PassOptionsToClass{load-preamble+}{cnltx-doc}
\DeclareOption{readprov}{\PassOptionsToPackage{readprov}{osgdoc}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{cnltx-doc}}
\ProcessOptions\relax
\LoadClass{cnltx-doc}
\undeclare@file@substitution{babel.sty}
\providecommand\textsu[1]{\textsuperscript{#1}}
\RequirePackage{metalogox}
\AtEndPreamble{
  \@ifpackageloaded{babel}{}{
    \@ifpackageloaded{polyglossia}{}{
      \ifbool{cnltx@load@preamble}{
        \RequirePackage[\cnltx@babel@options]{babel}
      }{}
    }
  }
}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{osgdoc}
\RequirePackage{imakeidx}

\DeclareTranslationFallback{on-CTAN}{on~\ctan{}~as}
\DeclareTranslation{English}{on-CTAN}{on~\ctan{}~as}
\DeclareTranslation{German}{on-CTAN}{auf~\ctan{}~als}
\RenewDocumentCommand{\CTANurl}{s O{tex-archive/macros/latex/contrib} m}{
  \GetTranslation{on-CTAN}~\cnltx@weblink@font{#3}:~
  \IfBooleanTF{#1}{
    \url{https://ctan.org/#2}
  }{
    \url{https://ctan.org/#2/#3}
  }
}

\RenewDocumentCommand{\needpackage}{s O{tex-archive/macros/latex/contrib} m}{
  \pkg{#3}\footnote{
    \IfBooleanTF{#1}{
      \CTANurl*[#2]{#3}
    }{
      \CTANurl[#2]{#3}
    }
  }
}

\RenewDocumentCommand{\needclass}{s O{tex-archive/macros/latex/contrib} m}{
  \cls{#3}\footnote{
    \IfBooleanTF{#1}{
      \CTANurl*[#2]{#3}
    }{
      \CTANurl[#2]{#3}
    }
  }
}

\AddToHook{cmd/cnltx@title@information/after}{
  \setcounter{footnote}{0}
}
\def\gobble{\@gobble}
%% 
%%  This work is "maintained" (as per LPPL maintenance status) by
%%  Matthias Werner.
%%
%% End of file `osgdoc.cls'.
