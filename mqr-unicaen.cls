%% mqr-unicaen.cls
%% Document class for Université de Caen Normandie documents
%% Based on the article class with custom headers and styling

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mqr-unicaen}[2025/01/07 MQR Unicaen Document Class]

%% ============================================================================
%% Class options
%% ============================================================================

%% Pass all options to article class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

%% Load base class
\LoadClass[a4paper]{article}

%% ============================================================================
%% Required packages for the document class
%% ============================================================================

% \RequirePackage{url}
% \RequirePackage{hyperref}
% \RequirePackage{graphicx}

% %%%% UTF-8
% \RequirePackage[T1]{fontenc}
% \RequirePackage[utf8]{inputenc}
% \RequirePackage{framed}
% \RequirePackage{multicol,multirow,booktabs}
% \RequirePackage{tabularx}
% \RequirePackage{csquotes}
% \MakeOuterQuote{"}

%% Load our custom style package
\RequirePackage{mqr-unicaen}



\endinput
