\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sdjugrading}[2026/12/01 v1.1 SDJU grading forms]
% 2026 版归档材料及质量评价要素，附件 27–29
\LoadClass[UTF8,a4paper,zihao=-4]{ctexart}
\RequirePackage[hmargin=29mm,top=16mm,bottom=29mm]{geometry}
\RequirePackage{longtable,array}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\LTleft}{0pt}
\setlength{\LTright}{0pt}
\setlength{\LTpre}{0pt}
\newcommand\sdju@class{}
\newcommand\sdju@id{}
\newcommand\sdju@major{}
\newcommand\sdju@total{}
\newcommand\classname[1]{\renewcommand\sdju@class{#1}}
\newcommand\studentid[1]{\renewcommand\sdju@id{#1}}
\newcommand\major[1]{\renewcommand\sdju@major{#1}}
\newcommand\scoretotal[1]{\renewcommand\sdju@total{#1}}
% 可选参数是学校汇编中的附件号，只作记录、不印出：与其他表单一致，表上不印附件号（用户 2026-12-01）。
\newcommand\ScoreHeader[2][]{%
  \vspace*{13mm}%
  {\centering\heiti\zihao{3} 上海电机学院本科生毕业设计（论文）#2\par}%
  \smallskip
}
% 共用网格的分界为 16%、34%、43%、49%、66%、82%。
% 每一行合并所需的列，表头、评分、合计和签名共用外框。
\newlength\sdju@scorewidth
\newcommand\sdju@center{\centering\arraybackslash}
\newcommand\sdju@left{\raggedright\arraybackslash}
\newcommand\sdju@cell[6]{%
  \multicolumn{#1}{#2>{#4}m{\dimexpr#3\sdju@scorewidth-2\tabcolsep-\arrayrulewidth\relax}|}{%
    \setbox\z@=\vbox{\hsize=\linewidth\noindent#6\par}%
    \ifdim\dimexpr\ht\z@+\dp\z@\relax<#5\relax
      \vbox to #5{\vfil\unvbox\z@\vfil}%
    \else
      \box\z@
    \fi}}
\newcommand\sdju@headerheight{11mm}
\newcommand\sdju@columnheight{16mm}
\newcommand\sdju@rowheight{14mm}
\newcommand\sdju@totalheight{12mm}
\newcommand\sdju@signatureheight{14mm}
\newcommand\sdju@defenseheight{35mm}
\newcounter{scorerow}
\newenvironment{ScoreTable}[1][\sdju@headerheight]{%
  \def\sdju@infoheight{#1}%
  \setcounter{scorerow}{0}%
  \setlength{\sdju@scorewidth}{\dimexpr\linewidth-\arrayrulewidth\relax}%
  \songti
  \begin{longtable}{*{7}{c}}
  \hline
  \sdju@cell{1}{|}{.16}{\sdju@center}{\sdju@infoheight}{班级} &
  \sdju@cell{1}{}{.18}{\sdju@center}{\sdju@infoheight}{\sdju@class} &
  \sdju@cell{2}{}{.15}{\sdju@center}{\sdju@infoheight}{学号} &
  \sdju@cell{1}{}{.17}{\sdju@center}{\sdju@infoheight}{\sdju@id} &
  \sdju@cell{1}{}{.16}{\sdju@center}{\sdju@infoheight}{姓名} &
  \sdju@cell{1}{}{.18}{\sdju@center}{\sdju@infoheight}{\@author} \\ \hline
  \sdju@cell{1}{|}{.16}{\sdju@center}{\sdju@infoheight}{专业} &
  \sdju@cell{6}{}{.84}{\sdju@left}{\sdju@infoheight}{\sdju@major} \\ \hline
  \sdju@cell{1}{|}{.16}{\sdju@center}{\sdju@infoheight}{课题名称} &
  \sdju@cell{6}{}{.84}{\sdju@left}{\sdju@infoheight}{\@title} \\ \hline
  \sdju@cell{7}{|}{1}{\sdju@center}{\sdju@headerheight}{评分标准} \\ \hline
  \sdju@columnhead
  \endfirsthead
  \hline
  \sdju@columnhead
  \endhead
}{%
  \end{longtable}
}
\newcommand\sdju@columnhead{%
  \sdju@cell{1}{|}{.16}{\sdju@center}{\sdju@columnheight}{序号} &
  \sdju@cell{4}{}{.50}{\sdju@center}{\sdju@columnheight}{具体内容} &
  \sdju@cell{1}{}{.16}{\sdju@center}{\sdju@columnheight}{参考分值\par\smallskip（100 分）} &
  \sdju@cell{1}{}{.18}{\sdju@center}{\sdju@columnheight}{评分} \\ \hline
}
\newcommand\ScoreRow[3]{%
  \sdju@cell{1}{|}{.16}{\sdju@center}{\sdju@rowheight}{\stepcounter{scorerow}\arabic{scorerow}} &
  \sdju@cell{4}{}{.50}{\sdju@left}{\sdju@rowheight}{#1} &
  \sdju@cell{1}{}{.16}{\sdju@center}{\sdju@rowheight}{#2} &
  \sdju@cell{1}{}{.18}{\sdju@center}{\sdju@rowheight}{#3} \\ \hline
}
\newcommand\ScoreTotal{%
  \sdju@cell{6}{|}{.82}{\sdju@center}{\sdju@totalheight}{合计} &
  \sdju@cell{1}{}{.18}{\sdju@center}{\sdju@totalheight}{\raisebox{-4mm}{\underline{\makebox[20mm][c]{\sdju@total}}}} \\*
  \noalign{\hrule height\arrayrulewidth\nobreak}
}
\newcommand\ScoreSignature[2]{%
  \sdju@cell{3}{|}{.43}{\sdju@center}{\sdju@signatureheight}{#1（签名）} &
  \sdju@cell{4}{}{.57}{\sdju@left}{\sdju@signatureheight}{#2} \\ \hline
}
\newcommand\ScoreDefenseSignoff[2]{%
  \sdju@cell{1}{|}{.16}{\sdju@center}{\sdju@defenseheight}{答辩小组} &
  \sdju@cell{6}{}{.84}{\sdju@left}{\sdju@defenseheight}{%
    \let\ScoreSignature\sdju@defensesignature
    #1\par\vspace{8mm}#2} \\ \hline
}
\newcommand\sdju@defensesignature[2]{#1（签名）\underline{\makebox[.68\linewidth][c]{#2}}}
