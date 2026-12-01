\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sdjugrading}[2026/12/01 v1.0 SDJU grading forms]
% 2026 版归档材料及质量评价要素，附件 27–29
\LoadClass[UTF8,a4paper,zihao=-4]{ctexart}
\RequirePackage[margin=25.4mm]{geometry}
\RequirePackage{longtable,array}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\LTleft}{0pt}
\setlength{\LTright}{0pt}
\newcommand\sdju@class{}
\newcommand\sdju@id{}
\newcommand\sdju@major{}
\newcommand\sdju@date{}
\newcommand\sdju@total{}
\newcommand\classname[1]{\renewcommand\sdju@class{#1}}
\newcommand\studentid[1]{\renewcommand\sdju@id{#1}}
\newcommand\major[1]{\renewcommand\sdju@major{#1}}
\newcommand\scoredate[1]{\renewcommand\sdju@date{#1}}
\newcommand\scoretotal[1]{\renewcommand\sdju@total{#1}}
\newcommand\ScoreHeader[1]{%
  \begin{center}\heiti\zihao{3} 上海电机学院本科生毕业设计（论文）#1\end{center}
  \begin{longtable}{|p{.11\linewidth}|p{.18\linewidth}|p{.09\linewidth}|p{.18\linewidth}|p{.09\linewidth}|p{.18\linewidth}|}
  \hline
  班级 & \sdju@class & 学号 & \sdju@id & 姓名 & \@author \\ \hline
  专业 & \multicolumn{5}{p{.79\linewidth}|}{\sdju@major} \\ \hline
  课题名称 & \multicolumn{5}{p{.79\linewidth}|}{\@title} \\ \hline
  \end{longtable}
}
\newcounter{scorerow}
\newenvironment{ScoreTable}{%
  \begin{longtable}{|c|p{.52\linewidth}|c|c|}
  \hline
  \multicolumn{4}{|c|}{\heiti 评分标准} \\ \hline
  序号 & \centering 具体内容 & \shortstack{参考分值\\（100 分）} & 评分 \tabularnewline \hline
  \endhead
}{%
  \multicolumn{3}{|c|}{合计} & \sdju@total \\ \hline
  \end{longtable}
}
\newcommand\ScoreRow[3]{\stepcounter{scorerow}\arabic{scorerow} & \rule[-5mm]{0pt}{13mm}#1 & #2 & #3 \\ \hline}
\newcommand\ScoreSignature[2]{#1（签名）\underline{\makebox[45mm][c]{#2}}\par\medskip}
\newcommand\ScoreDate{\hfill 日期：\ifx\sdju@date\@empty\quad 年\quad 月\quad 日\else\sdju@date\fi\par}
