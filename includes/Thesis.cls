% MIT License
%
% Copyright (c) 2022 Vitaly Afanasyev
%
% Permission is hereby granted, free of charge, to any person obtaining a copy
% of this software and associated documentation files (the "Software"), to deal
% in the Software without restriction, including without limitation the rights
% to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
% copies of the Software, and to permit persons to whom the Software is
% furnished to do so, subject to the following conditions:
%
% The above copyright notice and this permission notice shall be included in all
% copies or substantial portions of the Software.
%
% THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
% IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
% FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
% AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
% LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
% OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
% SOFTWARE.

\NeedsTeXFormat{LaTeX2e}

\ProvidesClass{includes/Thesis}

\LoadClass[a4paper, 12pt]{article}
% Seminar edition. pdfLaTeX and XeLaTeX, short title page and native LaTeX citations.
\RequirePackage{iftex}
\ifPDFTeX
\RequirePackage[T1,T2A]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[english,russian]{babel}
\else
\RequirePackage{fontspec}
\defaultfontfeatures{Ligatures=TeX}
\IfFontExistsTF{Times New Roman}
 {\setmainfont{Times New Roman}}
 {\IfFontExistsTF{Liberation Serif}
  {\setmainfont{Liberation Serif}}
  {\setmainfont{CMU Serif}}}
\IfFileExists{russianb.ldf}{\RequirePackage[english,russian]{babel}}{%
\RequirePackage{polyglossia}
\setdefaultlanguage{russian}}
\fi
\RequirePackage{geometry,amsmath,amssymb,booktabs,array,tabularx,xcolor}
\RequirePackage[unicode]{hyperref}
\parindent=12.5mm
\geometry{left=30mm, right=15mm, top=20mm, bottom=20mm, headheight=20mm}
\ifPDFTeX\linespread{1.12}\else\linespread{1.25}\fi
\raggedbottom
\setlength{\emergencystretch}{2em}
\clubpenalty=10000
\widowpenalty=10000
\definecolor{navy}{HTML}{143766}
\hypersetup{unicode,colorlinks,linkcolor=black,citecolor=navy,urlcolor=navy}
\newcommand{\chapterpage}[1]{\clearpage\section{#1}}
\newcommand{\methodpage}[1]{\clearpage\subsection{#1}}
\newcommand{\parthead}[1]{\par\medskip\noindent\textbf{#1}\par\nobreak}
\newcommand{\thesistitle}[2]{%
\begin{titlepage}\centering
Национальный исследовательский университет\\«Высшая школа экономики»\par
\vspace{1cm}Научный семинар\par
\vfill
{\color{navy}\rule{\linewidth}{1pt}\par\bigskip
\LARGE\bfseries #1\par\medskip\rule{\linewidth}{1pt}\par}
\bigskip Исследовательский проект\par
\vfill
\begin{flushright}#2\end{flushright}
\vfill 2026
\end{titlepage}\setcounter{page}{2}}
