\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sdjugrading}[2026/12/01 v1.3 SDJU grading forms]
% 旧版 Word 附件 18–20 对应 2026 版附件 27–29。
\LoadClass[UTF8,a4paper,zihao=-4]{ctexart}
\RequirePackage[hmargin=89.85bp,vmargin=1in]{geometry}
\RequirePackage{longtable,array,graphicx}
\IfFontExistsTF{SimSun}{\setCJKfamilyfont{zhsong}{SimSun}}{}
\IfFontExistsTF{SimHei}{\setCJKfamilyfont{zhhei}[AutoFakeBold]{SimHei}}{}
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{\setmainfont{TeX Gyre Termes}}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\LTpre}{0pt}
\setlength{\arrayrulewidth}{.5bp}
\newcommand\sdju@class{}
\newcommand\sdju@id{}
\newcommand\sdju@major{}
\newcommand\sdju@total{}
\newcommand\classname[1]{\renewcommand\sdju@class{#1}}
\newcommand\studentid[1]{\renewcommand\sdju@id{#1}}
\newcommand\major[1]{\renewcommand\sdju@major{#1}}
\newcommand\scoretotal[1]{\renewcommand\sdju@total{#1}}

% 服务端通过配置文件启用签名角色；本表只有指导教师签名，无日期。
\newcommand\sdju@signrole[1]{\global\@namedef{sdju@sigon@#1}{}}
\newcommand\sdju@supervisorsign[1]{%
  \ifcsname sdju@sigon@supervisor\endcsname
    \IfFileExists{signatures/supervisor.png}{%
      \includegraphics[height=8mm,width=30mm,keepaspectratio]{signatures/supervisor.png}%
    }{#1}%
  \else #1\fi}
\InputIfFileExists{sdju-signatures.cfg}{}{}

\ExplSyntaxOn
% 数字均为 Word 的 twip（1/20 bp）。每种行型均使用自己的列分界。
\bool_new:N \l__sdju_score_defense_bool
\bool_new:N \l__sdju_score_advisor_bool
\cs_new_protected:Npn \sdju_score_advisor: {
  \bool_set_false:N \l__sdju_score_defense_bool
  \bool_set_true:N \l__sdju_score_advisor_bool
  \def\sdju@firstcols{1442,1546,1080,1440,1275,1841}
  \def\sdju@infocols{1442,7182}
  \def\sdju@scorecols{1442,4426,1440,1316}
  \def\sdju@totalcols{7308,1316}
  \def\sdju@signcols{3727,4897}
  \def\sdju@width{8624}
  \def\sdju@firstheight{907}
  \def\sdju@majorheight{774}
  \def\sdju@titleheight{907}
  \def\sdju@standardheight{691}
  \def\sdju@headheight{907}
  \def\sdju@totalheight{761}
  \def\sdju@signheight{907}
  \def\sdju@totalunderline{54bp}
}
\cs_new_protected:Npn \sdju_score_reviewer: {
  \sdju_score_advisor:
  \bool_set_false:N \l__sdju_score_advisor_bool
  \def\sdju@firstcols{1442,1546,1080,1305,1091,2160}
  \def\sdju@scorecols{1442,3931,1410,1841}
  \def\sdju@totalcols{6783,1841}
  \def\sdju@titleheight{740}
  \def\sdju@totalheight{907}
  \def\sdju@totalunderline{66bp}
}
\cs_new_protected:Npn \sdju_score_defense: {
  \sdju_score_advisor:
  \bool_set_false:N \l__sdju_score_advisor_bool
  \bool_set_true:N \l__sdju_score_defense_bool
  \def\sdju@firstcols{1384,1133,1134,1986,1133,1798}
  \def\sdju@infocols{1384,7184}
  \def\sdju@scorecols{1384,4253,1417,1514}
  \def\sdju@totalcols{7054,1514}
  \def\sdju@signcols{1355,7213}
  \def\sdju@width{8568}
  \def\sdju@firstheight{470}
  \def\sdju@majorheight{552}
  \def\sdju@titleheight{595}
  \def\sdju@standardheight{641}
  \def\sdju@headheight{765}
  \def\sdju@totalheight{618}
  \def\sdju@signheight{1124}
  \def\sdju@totalunderline{60bp}
}

\sdju_score_advisor:
% 附件号用于选表，不印出。省略附件号时按原有标题选表。
\NewDocumentCommand \ScoreHeader { O{} m } {
  \str_case:nnF {#1} {
    {27}{\sdju_score_advisor:}
    {28}{\sdju_score_reviewer:}
    {29}{\sdju_score_defense:}
  } {
    \str_case:nnF {#2} {
      {评阅教师评分表}{\sdju_score_reviewer:}
      {答辩评分表}{\sdju_score_defense:}
    } {\sdju_score_advisor:}
  }
  {\centering\heiti\bfseries\linespread{1}\fontsize{15bp}{18.75bp}\selectfont\strut
    上海电机学院本科生毕业设计（论文）#2\par}
}
\dim_new:N \l__sdju_score_row_height_dim
\dim_new:N \l__sdju_score_cell_width_dim
\dim_const:Nn \c__sdju_score_padding_dim {5.4bp}
\clist_new:N \l__sdju_score_widths_clist
\int_new:N \l__sdju_score_cell_int
\seq_new:N \l__sdju_score_cells_seq
\box_new:N \l__sdju_score_fit_box
\int_step_inline:nn {6} {\box_new:c {l__sdju_score_cell_#1_box}}
\cs_new:Npn \sdju_score_twips:n #1 {\dim_eval:n {#1bp / 20}}
% 先按各列的实际内宽排出段落，再用最大内容高度和最小行高决定整行高度。
\cs_new_protected:Npn \sdju_score_row:nnn #1#2#3 {
  \clist_set:Nx \l__sdju_score_widths_clist {#1}
  \dim_set:Nn \l__sdju_score_row_height_dim {\sdju_score_twips:n {#2} - \arrayrulewidth}
  \int_zero:N \l__sdju_score_cell_int
  \seq_clear:N \l__sdju_score_cells_seq
  #3
  \hbox:n {
    \vrule width .5\arrayrulewidth
    \seq_map_inline:Nn \l__sdju_score_cells_seq {##1}
    \skip_horizontal:n {-.5\arrayrulewidth}
  }
}
\cs_new_protected:Npn \sdju_score_cell:Nn #1#2 {
  \clist_pop:NN \l__sdju_score_widths_clist \l_tmpa_tl
  \int_incr:N \l__sdju_score_cell_int
  \tl_set:Nx \l_tmpb_tl {l__sdju_score_cell_\int_use:N \l__sdju_score_cell_int _box}
  \dim_set:Nn \l__sdju_score_cell_width_dim {
    \sdju_score_twips:n {\l_tmpa_tl} - 2\c__sdju_score_padding_dim - \arrayrulewidth
  }
  \vbox_set:cn {\l_tmpb_tl} {
    \@arrayparboxrestore
    \hsize=\l__sdju_score_cell_width_dim
    \linewidth=\hsize
    \centering
    \noindent\strut #2\strut\par
  }
  \box_set_wd:cn {\l_tmpb_tl} {\l__sdju_score_cell_width_dim}
  \dim_set:Nn \l__sdju_score_row_height_dim {
    \dim_max:nn {\l__sdju_score_row_height_dim}
      {\box_ht:c {\l_tmpb_tl} + \box_dp:c {\l_tmpb_tl}}
  }
  \seq_put_right:Nx \l__sdju_score_cells_seq {
    \exp_not:N \sdju_score_draw_cell:Nn \exp_not:N #1 {\l_tmpb_tl}
  }
}
\cs_new_protected:Npn \sdju_score_draw_cell:Nn #1#2 {
  \skip_horizontal:n {\c__sdju_score_padding_dim}
  \vbox_to_ht:nn {\l__sdju_score_row_height_dim} {
    \vfil \box_use:c {#2} #1 \kern0pt
  }
  \skip_horizontal:n {\c__sdju_score_padding_dim}
  \vrule width \arrayrulewidth
}
\cs_new_protected:Npn \sdju_score_cell:n #1 {\sdju_score_cell:Nn \vfil {#1}}
% 班级、学号、姓名适配一行，只有超出可用内宽时才等比缩小。
\cs_new_protected:Npn \sdju_score_fit:nn #1#2 {
  \hbox_set:Nn \l__sdju_score_fit_box {#2}
  \dim_compare:nNnTF {\box_wd:N \l__sdju_score_fit_box} > {#1}
    {\resizebox{#1}{!}{\box_use:N \l__sdju_score_fit_box}}
    {\box_use:N \l__sdju_score_fit_box}
}
\cs_new_protected:Npn \sdju_score_fit_cell:n #1 {
  \sdju_score_cell:n {\sdju_score_fit:nn {\linewidth} {#1}}
}
\newcounter{scorerow}
% 接受旧版的可选行高参数，以便已有稿件继续编译。尺寸由表型决定。
\NewDocumentEnvironment{ScoreTable}{o}{
  \setcounter{scorerow}{0}
  \songti\linespread{1}\fontsize{12bp}{15bp}\selectfont
  % Word 将首列的内边距对齐左页边距，表框可以宽于正文。
  \setlength{\LTleft}{-\c__sdju_score_padding_dim}
  \setlength{\LTright}{\dim_eval:n {
    \linewidth - \sdju_score_twips:n {\sdju@width} - \LTleft
  }}
  \renewcommand\arraystretch{0}
  \begin{longtable}{@{}l@{}}
  \hline
  \sdju_score_row:nnn {\sdju@firstcols} {\sdju@firstheight} {
    \sdju_score_cell:n {班级} \sdju_score_fit_cell:n {\sdju@class}
    \sdju_score_cell:n {学号} \sdju_score_fit_cell:n {\sdju@id}
    \sdju_score_cell:n {姓名} \sdju_score_fit_cell:n {\@author}
  } \\ \hline
  \sdju_score_row:nnn {\sdju@infocols} {\sdju@majorheight} {
    \sdju_score_cell:n {专业} \sdju_score_cell:n {\sdju@major}
  } \\ \hline
  \sdju_score_row:nnn {\sdju@infocols} {\sdju@titleheight} {
    \sdju_score_cell:n {课题名称} \sdju_score_cell:n {\@title}
  } \\ \hline
  \sdju_score_row:nnn {\sdju@width} {\sdju@standardheight} {
    \sdju_score_cell:n {评分标准}
  } \\ \hline
  \sdju_score_head:
  \endfirsthead
  \hline
  \sdju_score_head:
  \endhead
}{
  \end{longtable}
}
\cs_new_protected:Npn \sdju_score_head: {
  \sdju_score_row:nnn {\sdju@scorecols} {\sdju@headheight} {
    \sdju_score_cell:n {序号} \sdju_score_cell:n {具体内容}
    \sdju_score_cell:n {参考分值\par（100分）} \sdju_score_cell:n {评分}
  } \\ \hline
}
\NewDocumentCommand \ScoreRow { m m m } {
  \stepcounter{scorerow}
  \def\sdju@rowheight{907}
  \bool_if:NT \l__sdju_score_defense_bool {
    \int_compare:nNnT {\value{scorerow}} = {4} {\def\sdju@rowheight{854}}
    \str_if_eq:nnT {#1} {…} {\def\sdju@rowheight{592}}
  }
  \sdju_score_row:nnn {\sdju@scorecols} {\sdju@rowheight} {
    \sdju_score_cell:n {\arabic{scorerow}}
    \sdju_score_cell:n {\raggedright #1}
    \sdju_score_cell:n {#2} \sdju_score_cell:n {#3}
  } \\ \hline
}
\NewDocumentCommand \ScoreTotal {} {
  \sdju_score_row:nnn {\sdju@totalcols} {\sdju@totalheight} {
    \sdju_score_cell:n {合计}
    \sdju_score_cell:Nn \scan_stop: {
      \strut\underline{\makebox[\sdju@totalunderline]{\sdju_score_fit:nn {\sdju@totalunderline} {\sdju@total}}}
    }
  } \\*
  \noalign{
    \moveright\LTleft\vbox{
      \hrule width \sdju_score_twips:n {\sdju@width} height \arrayrulewidth
    }
    \nobreak
  }
}
\NewDocumentCommand \ScoreSignature { m m } {
  \sdju_score_row:nnn {\sdju@signcols} {\sdju@signheight} {
    \sdju_score_cell:n {#1（签名）}
    \sdju_score_cell:n {
      \bool_if:NTF \l__sdju_score_advisor_bool {
        \str_if_eq:nnTF {#1} {指导教师} {\sdju@supervisorsign{#2}} {#2}
      } {#2}
    }
  } \\ \hline
}
\cs_new_protected:Npn \sdju_score_sign_line:nnn #1#2#3 {
  \strut#2（签名）\underline{\makebox[#1]{\sdju_score_fit:nn {#1} {#3}}}
}
\NewDocumentCommand \ScoreDefenseSignoff { m m } {
  \sdju_score_row:nnn {\sdju@signcols} {\sdju@signheight} {
    \sdju_score_cell:n {答辩小组}
    \sdju_score_cell:Nn \scan_stop: {
      \raggedright
      % 原件的签名段落为 2.5 倍行距，第一段段前 15.6 磅、段后 5 磅。
      \fontsize{12bp}{30bp}\selectfont
      \vskip15.6bp
      \cs_set:Npn \ScoreSignature {\sdju_score_sign_line:nnn {138bp}}
      #1\par\vskip5bp
      \cs_set:Npn \ScoreSignature {\sdju_score_sign_line:nnn {258bp}}
      #2
    }
  } \\ \hline
}
\ExplSyntaxOff
