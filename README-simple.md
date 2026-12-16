# mqr-unicaen LaTeX Package

Custom LaTeX package and document class for Université de Caen Normandie documents.

## Files

- `mqr-unicaen.sty` - Style package with all custom commands and header logic
- `mqr-unicaen.cls` - Document class for articles/exams/exercises (based on article class)
- `mqr-unicaen-badges.sty` - IAG AI-use badges (`\aiBadge`, `\IAGsetup`), loaded by `mqr-unicaen.sty`
- `sample-simple.tex` - Example document showing usage

## Features

- **Automatic header generation** with university logo, course information, and revision history
- **First page header**: Comprehensive header with logo, course info, author history, and inspiration sources
- **Subsequent pages**: Compact header with course code, title, and promotion
- **Revision tracking**: Display document revisions in the order you specify
- **Simple date conversion**: Automatic conversion to French school year format (2024-09-01 → 2024--2025)
- **Two-sided support**: Headers only on right (odd) pages in two-sided mode

## Installation

### Local Installation (Recommended)

To make the package available system-wide on Ubuntu:

```bash
# Create local texmf directory structure
mkdir -p ~/texmf/tex/latex/mqr-unicaen

# Copy the package files
cp mqr-unicaen.sty mqr-unicaen.cls ~/texmf/tex/latex/mqr-unicaen/

# Update TeX database
texhash ~/texmf
# or
mktexlsr ~/texmf
```

After this, you can use `\documentclass{mqr-unicaen}` from any directory.

### Project-Local Installation

Alternatively, keep the files in your project directory:

```
your-project/
├── mqr-unicaen.sty
├── mqr-unicaen.cls
├── img/
│   └── 2020_UNICAEN_LOGO_isotype-signature_vertical_noir.pdf
└── your-document.tex
```

## Required Logo

Place your university logo at:
```
img/2020_UNICAEN_LOGO_isotype-signature_vertical_noir.pdf
```

The logo should be in PDF format. If you have SVG, convert it first:
```bash
inkscape logo.svg --export-pdf=logo.pdf
```

## Usage

### Basic Document

```latex
\documentclass[twoside]{mqr-unicaen}

%% Document metadata
\coursecode{Y1INF4C}
\coursetitle{Traitement de Texte}
\promotion{L1}
\shorttitle{QCM S1}

\title{QCM d'Évaluation -- Semestre 1}
\subtitle{Questions à Choix Multiples}
\author{Équipe Pédagogique}
\date{2024-09-01}

\begin{document}

Your content here...

\end{document}
```

### With Revision History

Add revision authors in the order you want them displayed (typically most recent first):

```latex
\revAuthors{%
  \authorentry{Marie Dupont, Jean Martin}{2024-2025}
  \authorentry{Pierre Durand}{2023-2024}
  \authorentry{Sophie Bernard}{2022-2023}
}
```

The last entry will be displayed separately as "Version initiale".

### With Inspiration Credits

Add inspiration credits in the order you want:

```latex
\inspAuthors{%
  \authorentry{Prof. Henri Leclerc}{2020-2021}
  \authorentry{Dr. Claire Dubois}{2018-2019}
}
```

### Complete Example

```latex
\documentclass[twoside]{mqr-unicaen}

\coursecode{Y1INF4C}
\coursetitle{Traitement de Texte}
\promotion{L1 -- Informatique}
\shorttitle{QCM S1}

\title{QCM d'Évaluation}
\subtitle{Semestre 1}
\author{Équipe Pédagogique}
\date{2024-09-01}

\revAuthors{%
  \authorentry{Marie Dupont, Jean Martin}{2024-2025}
  \authorentry{Pierre Durand}{2023-2024}
}

\inspAuthors{%
  \authorentry{Prof. Henri Leclerc}{2020-2021}
}

\begin{document}

\section{Introduction}
...

\end{document}
```

## Available Commands

### Metadata Commands
- `\coursecode{code}` - Course code (e.g., Y1INF4C)
- `\coursetitle{title}` - Full course title
- `\promotion{level}` - Student level (e.g., L1, M2)
- `\shorttitle{short}` - Abbreviated title for headers
- `\subtitle{subtitle}` - Document subtitle

### Author History
- `\revAuthors{...}` - Define revision author list
- `\inspAuthors{...}` - Define inspiration credit list
- `\authorentry{name}{year}` - Single author entry (use inside `\revAuthors` or `\inspAuthors`)

### Date Conversion
- `\unicaenschoolyear{date}` - Convert date to French school year format
  - `\unicaenschoolyear{2024-09-01}` → 2024--2025
  - `\unicaenschoolyear{2024-08-31}` → 2023--2024  
  - `\unicaenschoolyear{2024}` → 2024--2025

## Document Class Options

The class accepts all standard `article` class options:
- `twoside` - Two-sided document with different left/right page headers
- `oneside` - Single-sided (default)

## Date Format

Dates are automatically converted to French school year format:
- Dates in September or later: year stays same (2024-09-01 → 2024--2025)
- Dates before September: previous year used (2024-08-31 → 2023--2024)
- Year only: treated as September of that year (2024 → 2024--2025)

## AI-Use Badges (IAG)

Badges from https://www.uqac.ca/ressourcespedago/iag are read from `imgs/badges-iag/`
(relative to the document; change with `\renewcommand{\iagbadgesdir}{...}`).

Class defaults (can be changed in any `.tex` file):

```latex
\IAGsetup{
  resolution=hq,          % hq | lq (lq uses the *_low.png files)
  style=extended,         % extended | compact
  level=low-ai            % no-ai | low-ai | high-ai | collab-ai
}
```

Showing a badge:

```latex
\aiBadge{high-ai}                                  % default resolution and style
\aiBadge[style=compact,resolution=lq]{low-ai}      % forced options
\aiBadge{}                                         % default level
```

The badge height is set by `\iagbadgeheight` (default `1.2cm`).

Options for placement and size:

- `title` - right-aligned at the end of the line, height of one line of the current font (`\baselineskip`), width at most 0.35 `\linewidth`
- `align=right` - push the badge to the right end of the line
- `maxheight=...`, `maxwidth=...` - maximal size, aspect ratio kept
- `link=false` - no link to the UQAC page (links are only added if `hyperref` is loaded)

In a heading:

```latex
\section{Introduction\aiBadge[title]{high-ai}}
\subsection{Détails\aiBadge[title,link=false]{low-ai}}
```

The badge is not printed in the table of contents or in the PDF bookmarks.
Prefer `align`/`title` over a bare `\hfill`: a bare `\hfill` would also end up in those strings and cause errors.

## Header Behavior

### First Page
- Full header with logo (20% width, top-aligned)
- Course information (code, title, promotion)
- Current author with date
- **Révision(s)**: Current author + all entries from `\revAuthors` except the last
- **Version initiale**: Last entry from `\revAuthors`
- **Inspiré du/des support(s) de**: All entries from `\inspAuthors`

### Subsequent Pages
- **Two-sided mode**: Compact header on odd pages only (right side)
- **One-sided mode**: Compact header on all pages (right side)
- Format: `COURSECODE -- COURSETITLE -- SHORTTITLE -- PROMOTION`

## No Revisions?

If you don't call `\revAuthors`, the header shows:
```
Version actuelle :
- [current author] ([current date])
```

## Compilation

Compile with pdflatex:

```bash
pdflatex your-document.tex
```

Or with latexmk:

```bash
latexmk -pdf your-document.tex
```

## Dependencies

Required packages (included in standard TeX distributions):
- graphicx
- fancyhdr
- tabularx
- array
- url
- hyperref
- fontenc
- inputenc
- framed
- multicol, multirow, booktabs
- csquotes

## Troubleshooting

### Logo not found
Ensure `img/2020_UNICAEN_LOGO_isotype-signature_vertical_noir.pdf` exists relative to your document.

### Package not found
Run `texhash ~/texmf` after local installation.

### French characters not displaying
The class uses UTF-8 encoding by default. Ensure your editor saves files as UTF-8.

### Underscore in filename
The logo filename contains underscores. LaTeX handles this automatically when loading images.

## Implementation Notes

This version uses simple LaTeX macros without LaTeX3 expl3 code for maximum compatibility and simplicity. Authors are displayed in the exact order you specify them - no automatic sorting.

## License

This package is provided for use at Université de Caen Normandie.

## Author

Created for Y1INF4C course materials, 2025.
