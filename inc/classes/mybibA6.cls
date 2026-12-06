\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mybib}[2026/06/08 Custom Bibel Vorlage – Artikel]

% ------------------------------------------------
% Optionen weiterreichen
% ------------------------------------------------

\DeclareOption{12pt}{\PassOptionsToClass{fontsize=12pt}{scrartcl}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrartcl}}
\ProcessOptions\relax

% ------------------------------------------------ 
% Pfade definieren
% ------------------------------------------------

\makeatletter
\def\input@path{
  {../inc/layout/}
  {../inc/core/}
  {../inc/modules/}
  {../inc/modules/bible/}
  {../inc/modules/formatting/}
}
\makeatother

% ------------------------------------------------
% Basis-Klasse laden
% ------------------------------------------------

\LoadClass[a6paper]{scrartcl}



% ------------------------------------------------
% Layout laden (Header, Geometry, etc.)
% {../inc/layout/}
% ------------------------------------------------
\RequirePackage{geometry}
\geometry{
  paper=a4paper,
   layout=a6paper,
   left=25mm,
   right=20mm,
   top=25mm,
   bottom=25mm,
   marginpar=3cm,
   head=38pt,
  showcrop
}

% ------------------------------------------------
% Core laden (Fonts, Bibel, etc.)
% {../inc/core/}
% ------------------------------------------------

\RequirePackage{mybibcommon}

% ------------------------------------------------
% Module
%{../inc/modules/bible/}
%{../inc/modules/formatting/}
% -----------------------------------------------
\RequirePackage{bibeltext}
\RequirePackage{bible_style}
\RequirePackage{analyse}
\RequirePackage{markierungen}

