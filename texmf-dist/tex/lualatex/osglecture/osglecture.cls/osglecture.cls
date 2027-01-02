%%
%% This is file `osglecture.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% osglecture.dtx  (with options: `class')
%% 
%% ========================================================================
%%  osglecture - profile-driven lecture documents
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
  {osglecture}
  {2026-12-21}
  {v0.7.0}
  {Profile-driven lecture documents}


\RequirePackage{iftex}
\ifLuaTeX\else
  \ClassError{osglecture}
    {LuaLaTeX~is~required}
    {Run~this~document~with~LuaLaTeX.}
\fi

\RequirePackage{osglecture-config}
\RequirePackage{osglecture-profiles}
\RequirePackage{osglecture-project}

\ExplSyntaxOn

\tl_new:N \l__osglecture_doctype_tl
\tl_new:N \l__osglecture_document_profile_tl
\tl_new:N \l__osglecture_target_profile_class_tl
\tl_new:N \l__osglecture_backend_tl
\tl_new:N \l__osglecture_adapter_tl
\tl_new:N \l__osglecture_base_class_tl
\tl_new:N \l__osglecture_language_tl
\tl_new:N \l__osglecture_base_options_tl
\tl_new:N \l__osglecture_selected_options_tl
\clist_new:N \l__osglecture_active_modes_clist
\tl_new:N \l__osglecture_setup_file_tl
\tl_new:N \l__osglecture_mode_setup_file_tl
\tl_new:N \l__osglecture_additional_modes_tl
\tl_new:N \l__osglecture_project_config_tl
\bool_new:N \l__osglecture_doctype_explicit_bool
\bool_new:N \l__osglecture_profile_explicit_bool
\bool_new:N \l__osglecture_language_explicit_bool
\bool_new:N \l__osglecture_standalone_bool
\bool_new:N \l__osglecture_patch_overlays_bool
\bool_set_true:N \l__osglecture_patch_overlays_bool

\msg_new:nnnn { osglecture } { profile-required }
  { Document~type~'#1'~has~no~default~document~profile. }
  { Select~a~profile~which~declares~this~document~type. }
\msg_new:nnnn { osglecture } { profile-conflict }
  { Class~profile~'#1'~conflicts~with~build~profile~'#2'. }
  { Change~the~project~configuration~and~regenerate~the~build~file. }
\msg_new:nnnn { osglecture } { metadata-required }
  { Document~profile~'#1'~requires~\token_to_str:N\DocumentMetadata. }
  { Put~\token_to_str:N\DocumentMetadata\c_left_brace_str\c_right_brace_str~
    before~\token_to_str:N\documentclass~in~the~document~source. }
\msg_new:nnnn { osglecture } { metadata-forbidden }
  { Document~profile~'#1'~does~not~support~\token_to_str:N\DocumentMetadata. }
  { Disable~document~metadata~for~this~target~or~select~another~profile. }
\msg_new:nnnn { osglecture } { metadata-policy-conflict }
  { Build~metadata~policy~'#1'~conflicts~with~profile~'#2'~('#3'). }
  { Set~document_metadata~for~target~'#4'~in~the~project~manifest~to~match~
    profile~'#2',~or~select~a~profile~whose~contract~is~'#1'. }
\msg_new:nnn { osglecture } { selectable-from-manifest }
  { The~selectable~languages~come~from~the~project~manifest~for~an~osgdocmk~
    build;~the~'selectable'~value~in~projectconfig.tex~is~ignored. }
\msg_new:nnnn { osglecture } { standalone-job-conflict }
  { Standalone~mode~cannot~be~combined~with~an~osgdocmk~job. }
  { Remove~the~standalone~class~option~or~build~without~osgdocmk. }
\msg_new:nnnn { osglecture } { build-override }
  { Explicit~class~#1~'#2'~overrides~build~value~'#3'. }
  { This~is~intended~for~debugging;~the~job-bound~BuildSpec~remains~unchanged. }

\keys_define:nn { osglecture }
  {
    standalone .bool_set:N = \l__osglecture_standalone_bool,
    doctype .code:n =
      {
        \tl_set:Nn \l__osglecture_doctype_tl {#1}
        \bool_set_true:N \l__osglecture_doctype_explicit_bool
      },
    profile .code:n =
      {
        \tl_set:Nn \l__osglecture_document_profile_tl {#1}
        \bool_set_true:N \l__osglecture_profile_explicit_bool
      },
    lang .code:n =
      {
        \tl_set:Nn \l__osglecture_language_tl {#1}
        \bool_set_true:N \l__osglecture_language_explicit_bool
      },
    class-options .tl_set:N = \l__osglecture_base_options_tl,
    patch-overlays .bool_set:N =
      \l__osglecture_patch_overlays_bool,
  }

\ProcessKeyOptions [ osglecture ]

\bool_if:NTF \l__osglecture_standalone_bool
  {
    \bool_lazy_or:nnT
      { \cs_if_exist_p:N \OSGLectureJobFile }
      { \cs_if_exist_p:N \OSGLectureProjectManifestFile }
      { \msg_fatal:nn {osglecture}{standalone-job-conflict} }
  }
  { \OsgLectureLoadBuildFileForJob }

\OsgLectureBuildLoadedTF
  {
    \bool_if:NTF \l__osglecture_doctype_explicit_bool
      {
        \tl_set:Ne \l_tmpa_tl { \OsgLectureBuildValue{doctype} }
        \str_if_eq:VVF \l__osglecture_doctype_tl \l_tmpa_tl
          {
            \msg_warning:nnxxx {osglecture}{build-override}
              {doctype}{\l__osglecture_doctype_tl}{\l_tmpa_tl}
          }
      }
      {
        \tl_set:Ne \l__osglecture_doctype_tl
          { \OsgLectureBuildValue{doctype} }
      }
    \bool_if:NTF \l__osglecture_language_explicit_bool
      {
        \tl_set:Ne \l_tmpa_tl { \OsgLectureBuildValue{language} }
        \str_if_eq:VVF \l__osglecture_language_tl \l_tmpa_tl
          {
            \msg_warning:nnxxx {osglecture}{build-override}
              {language}{\l__osglecture_language_tl}{\l_tmpa_tl}
          }
      }
      {
        \tl_set:Ne \l__osglecture_language_tl
          { \OsgLectureBuildValue{language} }
      }
    \tl_set:Ne \l__osglecture_target_profile_class_tl
      { \OsgLectureBuildValue{profile-class} }
  }
  { }

\tl_if_empty:NF \l__osglecture_language_tl
  {
    \cs_if_exist:NF \olsTargetLanguage
      { \xdef\olsTargetLanguage{\l__osglecture_language_tl} }
  }

\tl_if_empty:NT \l__osglecture_doctype_tl
  { \tl_set:Nn \l__osglecture_doctype_tl {slides} }
\tl_if_empty:NT \l__osglecture_target_profile_class_tl
  {
    \str_case:VnF \l__osglecture_doctype_tl
      {{slides}{\tl_set:Nn \l__osglecture_target_profile_class_tl {presentation}}
       {handout}{\tl_set:Nn \l__osglecture_target_profile_class_tl {presentation}}
       {screen}{\tl_set:Nn \l__osglecture_target_profile_class_tl {presentation}}}
      {\tl_set:Nn \l__osglecture_target_profile_class_tl {longform}}
  }

\cs_new_protected:Npn \__osglecture_manifest_load_tex:
  {
    \cctab_begin:N \c_str_cctab
      \directlua{ require("osglecture-manifest").load_tex() }
    \cctab_end:
  }
\OsgLectureBuildLoadedTF
  {
    \__osglecture_manifest_load_tex:
    \str_if_eq:eeT { \OsgLectureManifestAvailableFlag } { 1 }
      {
        \tl_set:Ne \l__osglecture_project_config_tl
          { \OsgLectureManifestProjectConfigPath }
        % The package-command intercept must also cover the langselect load
        % triggered by \__osglecture_language_autoconfigure: -- that call
        % happens outside projectconfig.tex but the same "loaded before the
        % base class" hazard applies.
        \osglecture_project_intercept_package_commands:
        \file_if_exist:VT \l__osglecture_project_config_tl
          {
            % projectconfig.tex is a user-level LaTeX file.  The class is
            % currently executing with expl3 catcodes, under which ordinary
            % spaces are ignored; read the external file with document
            % catcodes so its text is preserved exactly as users expect.
            \cctab_begin:N \c_document_cctab
              \exp_args:NV \file_input:n \l__osglecture_project_config_tl
            \cctab_end:
          }
        \__osglecture_language_autoconfigure:
        \osglecture_project_restore_package_commands:
      }
  }
  { }
\osglecture_project_suspend_metadata_commands:

\OsgLectureBuildLoadedTF
  { \tl_set:Ne \l__osglecture_document_profile_tl {\OsgLectureBuildValue{profile}} }
  {
    \str_if_eq:VnTF \l__osglecture_target_profile_class_tl {presentation}
      { \tl_set:Nn \l_tmpa_tl {presentation-profile} }
      { \tl_set:Nn \l_tmpa_tl {longform-profile} }
    \exp_args:NNV \prop_get:NnN
      \g__osglecture_project_policy_prop \l_tmpa_tl \l_tmpb_tl
    \bool_if:NTF \l__osglecture_profile_explicit_bool
      {
        \exp_args:NNV \prop_get:NnNT
          \g__osglecture_project_policy_enforced_prop \l_tmpa_tl \l_tmpc_tl
          { \str_if_eq:VnT \l_tmpc_tl {true}
              { \str_if_eq:VVF \l__osglecture_document_profile_tl \l_tmpb_tl
                  { \msg_fatal:nnxx {osglecture}{profile-conflict}
                      {\l__osglecture_document_profile_tl}{\l_tmpb_tl} } } }
      }
      { \tl_set_eq:NN \l__osglecture_document_profile_tl \l_tmpb_tl }
  }
\tl_if_empty:NT \l__osglecture_document_profile_tl
  { \msg_fatal:nnV {osglecture}{profile-required}\l__osglecture_doctype_tl }

\osglecture_profile_select:VV
  \l__osglecture_document_profile_tl \l__osglecture_doctype_tl
\tl_set:Ne \l__osglecture_backend_tl
  {
    \osglecture_profile_value:Vn
      \l__osglecture_document_profile_tl {backend}
  }
\tl_set:Ne \l__osglecture_adapter_tl
  {
    \osglecture_profile_value:Vn
      \l__osglecture_document_profile_tl {adapter}
  }
\tl_set:Ne \l__osglecture_base_class_tl
  {
    \osglecture_profile_value:Vn
      \l__osglecture_document_profile_tl {class}
  }
\tl_set:Ne \l_tmpa_tl
  {
    \osglecture_profile_value:Vn
      \l__osglecture_document_profile_tl {document-metadata}
  }
\bool_set_false:N \l_tmpa_bool
\cs_if_exist:NT \IfDocumentMetadataTF
  { \IfDocumentMetadataTF {\bool_set_true:N \l_tmpa_bool} { } }
\OsgLectureBuildLoadedTF
  {
    \tl_set:Ne \l_tmpb_tl
      {\OsgLectureBuildValue{document-metadata-policy}}
    \bool_lazy_or:nnT
      { \bool_lazy_and_p:nn
          {\str_if_eq_p:Vn \l_tmpa_tl {required}}
          {\str_if_eq_p:Vn \l_tmpb_tl {disabled}} }
      { \bool_lazy_and_p:nn
          {\str_if_eq_p:Vn \l_tmpa_tl {forbidden}}
          {\str_if_eq_p:Vn \l_tmpb_tl {enabled}} }
      { \msg_fatal:nnxxxx {osglecture}{metadata-policy-conflict}
          {\l_tmpb_tl}{\l__osglecture_document_profile_tl}{\l_tmpa_tl}
          {\OsgLectureBuildValue{target}} }
  }
  { }
\str_if_eq:VnT \l_tmpa_tl {required}
  {
    \bool_if:NF \l_tmpa_bool
      { \msg_fatal:nnV {osglecture}{metadata-required}
          \l__osglecture_document_profile_tl }
  }
\str_if_eq:VnT \l_tmpa_tl {forbidden}
  { \bool_if:NT \l_tmpa_bool
      { \msg_fatal:nnV {osglecture}{metadata-forbidden}
          \l__osglecture_document_profile_tl } }

\bool_if:NF \l__osglecture_patch_overlays_bool
  { \PassOptionsToPackage{patch-overlays=false}{osgmodes} }
\PassOptionsToPackage{deferred=true}{osgmodes}
\RequirePackage{osgmodes}
\DeclareModeBehaviorClass{presentation-dynamic}
\DeclareModeBehaviorClass{presentation-static}
\DeclareModeBehaviorClass{longform}
\AssignLectureModeBehavior{slides}{presentation-dynamic}
\AssignLectureModeBehavior{handout}{presentation-static}
\DeclareLectureMode[parents=projector]{screen}
\AssignLectureModeBehavior{screen}{presentation-dynamic}
\AssignLectureModeBehavior{script,article}{longform}
\tl_if_empty:NF \g__osglecture_project_mode_setup_file_tl
  { \exp_args:NV \file_input:n \g__osglecture_project_mode_setup_file_tl }
\tl_set:Ne \l__osglecture_mode_setup_file_tl
  {
    \osglecture_profile_value:Vn
      \l__osglecture_document_profile_tl {mode-setup-file}
  }
\tl_if_empty:NF \l__osglecture_mode_setup_file_tl
  { \exp_args:NV \file_input:n \l__osglecture_mode_setup_file_tl }
\str_case:VnF \l__osglecture_doctype_tl
  {
    {script}  { \SetLectureModes{script,article} }
    {article} { \SetLectureModes{article,script} }
  }
  { \exp_args:NV \SetLectureModes \l__osglecture_doctype_tl }
\str_if_eq:VnT \l__osglecture_backend_tl {beamer}
  { \AddLectureModes{beamer} }
\tl_set:Ne \l_tmpa_tl
  {
    \osglecture_profile_value:Vn
      \l__osglecture_document_profile_tl {modes}
  }
\tl_if_empty:NF \l_tmpa_tl { \exp_args:NV \AddLectureModes \l_tmpa_tl }
\tl_if_empty:NF \l__osglecture_additional_modes_tl
  { \exp_args:NV \AddLectureModes \l__osglecture_additional_modes_tl }
\FinalizeLectureModes

\tl_set:Ne \l__osglecture_selected_options_tl
  {
    \osglecture_profile_class_options:VV
      \l__osglecture_document_profile_tl \l__osglecture_doctype_tl
  }
\clist_set:Ne \l__osglecture_active_modes_clist { \ActiveLectureModes }
\clist_map_inline:Nn \l__osglecture_active_modes_clist
  {
    \prop_get:NnNT \g__osglecture_setup_class_mode_prop {#1} \l_tmpa_tl
      {
        \tl_if_empty:NF \l__osglecture_selected_options_tl
          { \tl_put_right:Nn \l__osglecture_selected_options_tl {,} }
        \tl_put_right:NV \l__osglecture_selected_options_tl \l_tmpa_tl
      }
  }
\tl_set:Ne \l_tmpa_tl { \OsgLectureProjectClassOptions }
\tl_if_empty:NF \l_tmpa_tl
  {
    \tl_if_empty:NF \l__osglecture_selected_options_tl
      { \tl_put_right:Nn \l__osglecture_selected_options_tl {,} }
    \tl_put_right:NV \l__osglecture_selected_options_tl \l_tmpa_tl
      }
\tl_set:Ne \l_tmpa_tl
  { \exp_args:NV \OsgLectureSetupClassOptions \l__osglecture_base_class_tl }
\tl_if_empty:NF \l_tmpa_tl
  {
    \tl_if_empty:NF \l__osglecture_selected_options_tl
      { \tl_put_right:Nn \l__osglecture_selected_options_tl {,} }
    \tl_put_right:NV \l__osglecture_selected_options_tl \l_tmpa_tl
  }
\tl_if_empty:NF \l__osglecture_base_options_tl
  {
    \tl_if_empty:NF \l__osglecture_selected_options_tl
      { \tl_put_right:Nn \l__osglecture_selected_options_tl {,} }
    \tl_put_right:NV \l__osglecture_selected_options_tl
      \l__osglecture_base_options_tl
  }
\tl_if_empty:NF \l__osglecture_selected_options_tl
  {
    \exp_args:NVV \PassOptionsToClass
      \l__osglecture_selected_options_tl \l__osglecture_base_class_tl
  }
\cs_new_protected:Npn \__osglecture_load_base_class:n #1
  {
    \ExplSyntaxOff
    \LoadClass {#1}
    \ExplSyntaxOn
  }
\cs_new_protected:Npn \__osglecture_require_package:n #1
  {
    \ExplSyntaxOff
    \RequirePackage {#1}
    \ExplSyntaxOn
  }
\exp_args:NV \__osglecture_load_base_class:n \l__osglecture_base_class_tl

\LectureModesActivateOverlays

\NewExpandableDocumentCommand \OsgLectureDocumentType { }
  { \tl_use:N \l__osglecture_doctype_tl }
\NewExpandableDocumentCommand \OsgLectureDocumentProfile { }
  { \tl_use:N \l__osglecture_document_profile_tl }
\NewExpandableDocumentCommand \OsgLectureBackend { }
  { \tl_use:N \l__osglecture_backend_tl }
\NewExpandableDocumentCommand \OsgLectureAdapter { }
  { \tl_use:N \l__osglecture_adapter_tl }
\NewExpandableDocumentCommand \OsgLectureLanguage { }
  { \tl_use:N \l__osglecture_language_tl }
\NewDocumentCommand \OsgLectureStandaloneTF { m m }
  {
    \bool_if:NTF \l__osglecture_standalone_bool
      {#1}
      { \OsgLectureBuildLoadedTF {#2} {#1} }
  }

\cs_if_exist:NT \tagstructbegin
  { \tagpdfsetup{math/mathml/luamml/load=true} }

\cs_if_exist:NT \tagstructbegin
  { \RequirePackage{latex-lab-testphase-tikz} }

\__osglecture_require_package:n {osglecture-series}
\__osglecture_require_package:n {osglecture-metadata}
\exp_args:Nx \OsgLectureConfigureMetadata
  {
    course-target =
      \osglecture_profile_value:Vn
        \l__osglecture_document_profile_tl {course-target},
    event-target =
      \osglecture_profile_value:Vn
        \l__osglecture_document_profile_tl {event-target}
  }

\__osglecture_require_package:n {osglecture-presitemize}
\__osglecture_require_package:n {osglecture-twocolumns}
\__osglecture_require_package:n {osglecture-annotations}
\__osglecture_require_package:n {osglecture-adapters}
\exp_args:NV \OsgLectureLoadAdapter \l__osglecture_adapter_tl
\ExplSyntaxOn
\__osglecture_require_package:n {osglecture-structure}
\__osglecture_require_package:n {osglecture-references}
\__osglecture_require_package:n {osglecture-continuation}
\bool_if:NT \g__osglecture_bibliography_bool
  { \__osglecture_require_package:n {osglecture-bibliography} }
\OsgLectureBuildLoadedTF
  {
    \directlua{ require("osglecture-series-index").current_unit_tex() }
    \str_if_eq:eeT { \OsgLectureUnitRole } { i }
      { \__osglecture_require_package:n {osglecture-integration} }
  }
  { }

\tl_set:Ne \l__osglecture_setup_file_tl
  {
    \osglecture_profile_value:Vn
      \l__osglecture_document_profile_tl {setup-file}
  }
\osglecture_configuration_priority_set:n {10}
\tl_if_empty:NF \l__osglecture_setup_file_tl
  { \exp_args:NV \file_input:n \l__osglecture_setup_file_tl }
\osglecture_configuration_priority_set:n {30}
\osglecture_project_apply_mode_setup:
\str_if_eq:VnT \l__osglecture_doctype_tl {screen}
  {
    \__osglecture_require_package:n {osglecture-presenter}
    \exp_args:NV \OsgLecturePresenterSetup \g__osglecture_presenter_setup_tl
  }
\exp_args:NV \osglecture_project_include_preambles:n
  \l__osglecture_base_class_tl

\ExplSyntaxOff
%% 
%%  This work is "maintained" (as per LPPL maintenance status) by
%%  Matthias Werner.
%%
%% End of file `osglecture.cls'.
