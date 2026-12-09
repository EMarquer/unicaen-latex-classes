%% mqr-unicaen-beamer.cls
%% Document class for Université de Caen Normandie documents
%% Based on the article class with custom headers and styling

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mqr-unicaen-beamer}[2025/01/07 MQR Unicaen Beamer Class]

%% ============================================================================
%% Class options
%% ============================================================================

%% Pass all options to article class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax

%% Load base class
\LoadClass{beamer}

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

%% Adapt title slide
\AtBeginDocument{%
  %
  \begin{frame}
    \maketitle
  \end{frame}
}


\endinput
