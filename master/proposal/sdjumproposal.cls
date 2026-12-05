\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sdjumproposal}[2026/11/28 v1.0 SDJU Master proposal]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper,UTF8,fontset=none,scheme=chinese,zihao=-4,oneside]{ctexart}
\RequirePackage[top=2.54cm,bottom=2.54cm,left=3.175cm,right=3.175cm]{geometry}
\RequirePackage{graphicx}

% 逐个检测字体，部分安装时仍能正确回退。
\IfFontExistsTF{SimSun}{%
  \setCJKmainfont[AutoFakeBold=2.5]{SimSun}%
  \setCJKfamilyfont{zhsong}[AutoFakeBold=2.5]{SimSun}%
}{\setCJKmainfont[BoldFont=FandolSong-Bold.otf]{FandolSong-Regular.otf}%
  \setCJKfamilyfont{zhsong}[BoldFont=FandolSong-Bold.otf]{FandolSong-Regular.otf}}
\IfFontExistsTF{SimHei}{\setCJKfamilyfont{zhhei}[AutoFakeBold=2.5]{SimHei}}%
  {\setCJKfamilyfont{zhhei}[BoldFont=FandolHei-Bold.otf]{FandolHei-Regular.otf}}
\IfFontExistsTF{KaiTi}{\setCJKfamilyfont{zhkai}[AutoFakeBold=2.5]{KaiTi}}%
  {\setCJKfamilyfont{zhkai}[AutoFakeBold=2.5]{FandolKai-Regular.otf}}
\IfFontExistsTF{FangSong}{\setCJKfamilyfont{zhfs}{FangSong}}%
  {\setCJKfamilyfont{zhfs}{FandolFang-Regular.otf}}
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}%
  {\setmainfont{TeX Gyre Termes}}
\IfFontExistsTF{Arial}{\setsansfont{Arial}}{\setsansfont{TeX Gyre Heros}}
\providecommand\songti{\CJKfamily{zhsong}}
\providecommand\heiti{\CJKfamily{zhhei}}
\providecommand\kaishu{\CJKfamily{zhkai}}
\providecommand\fangsong{\CJKfamily{zhfs}}
\NewDocumentCommand\sdjufont{mm}{\linespread{1}\fontsize{#1bp}{#2bp}\selectfont}
\ctexset{autoindent=2}
\setlength\parskip{0pt}
\raggedbottom

\RequirePackage{array,longtable,multirow,amssymb}
\newcommand\sdju@needspace[1]{%
  \par\ifinner\else\ifdim\pagegoal<\maxdimen
    \ifdim\dimexpr\pagegoal-\pagetotal\relax<#1\relax\newpage\fi
  \fi\fi}
\setlength\LTpre{0pt}
\setlength\LTpost{0pt}

% ------------------------------------------------------------------
% 表格的统一格式参数，取自学校 Word 原件（1 twip = 1/20 磅）。
%   正文（一至六）、开题意见（七）、评议表（八）各是一张 8640 twips 宽的表，居中排在
%   3.175 cm 页边距的版心上，两侧各伸出约 3 mm；单元格左右边距 108 twips，上下边距 0；
%   框线 0.5 磅；开题意见左侧栏名列 679 twips；两位导师意见栏、考核组意见栏的最小行高约
%   4835 twips；栏目标题行最小 25 磅；单元格内文字楷体小四号（填写事项：行距 1.25 倍）。
%   签字处的位置见下文 \sdju@setsign。
\newcommand\sdju@tw[1]{\dimexpr#1bp/20\relax}
\newlength\FormTableWidth   \setlength\FormTableWidth{\sdju@tw{8640}}
\newlength\sdju@cellpad     \setlength\sdju@cellpad{\sdju@tw{108}}
\newlength\sdju@labelcolumn \setlength\sdju@labelcolumn{\sdju@tw{679}}
\newlength\sdju@rowmin      \setlength\sdju@rowmin{25bp}
\newlength\sdju@opinionrow  \setlength\sdju@opinionrow{\sdju@tw{4835}}
\newlength\sdju@firstbase   \setlength\sdju@firstbase{15bp}
\newlength\sdju@signindent  \setlength\sdju@signindent{\sdju@tw{2100}}
\newlength\sdju@dateindent  \setlength\sdju@dateindent{\sdju@tw{4200}}
\setlength\arrayrulewidth{.5bp}
\newcommand\sdju@formfont{\kaishu\sdjufont{12}{19.5}}
% 以下位置以学校 Word 原件在 WPS 中排出的 PDF 为依据（用户 2026-12-05）。
% 三张表在原件中的宽度：正文 8640 twips，开题意见 8658 twips，评议表 8715 twips。
\newlength\sdju@defaultwidth \setlength\sdju@defaultwidth{\sdju@tw{8640}}
\@namedef{sdju@width@七、开题意见}{\sdju@tw{8658}}
\@namedef{sdju@width@八、学位论文开题报告评议表}{\sdju@tw{8715}}
% 栏目标题行：单倍行距；最小行高按原件（一 25 磅固定，二 481、三 508 twips，其余为一行字高 7.5 mm）。
\newlength\sdju@headmin \setlength\sdju@headmin{7.5mm}
\@namedef{sdju@headmin@一、课题选题背景及意义}{25bp}
\@namedef{sdju@headmin@二、国内外研究现状（文献综述）}{\sdju@tw{481}}
\@namedef{sdju@headmin@三、课题主要研究内容}{\sdju@tw{508}}
% 评议表考核组成员表各行（含标题行）行高 11.2 mm（含框线；表格默认行高取 10.9 mm）。
\@namedef{sdju@tablerow@八、学位论文开题报告评议表}{10.9mm}
% 进度表的内容单元格：原件最小行高 4138 twips，各阶段之间不画横线。
\newlength\sdju@schedulemin \setlength\sdju@schedulemin{\sdju@tw{4138}}
% 签字处：“签字：”“负责人：”与下一行“日期：”左对齐，整块固定在栏内右下（距单元格文字左端
%   的位置、日期行基线到栏底的距离、两行行距、“年”“月”“日”前的空白均按原件）：
%   开题意见两位导师栏：76.2 mm，栏底上 10.5 mm，行距 15.6 磅，空白 3、1.5、1.5 字；
%   学院审核意见：4200 twips，栏底上 1.3 mm，行距 23.5 磅，空白 4、1.5、1.5 字；
%   开题考核组意见栏的组长签名行：日期在 4200 twips，空白 2、1.5、1.5 字。
%   意见文字从栏顶往下排；文字长到与签字块相接时，栏目随内容增高。
\newdimen\sdju@signx \newdimen\sdju@datex \newdimen\sdju@signbottom
\newlength\sdju@signpitch \setlength\sdju@signpitch{15.6bp}
\newcommand\sdju@signdefault{\sdju@signx=\sdju@tw{2100}\sdju@datex=\sdju@tw{4200}\sdju@signbottom=\z@
  \sdju@signpitch=15.6bp\def\sdju@dategaps{{3em}{1.5em}{1.5em}}}
\newcommand\sdju@setsign[6]{\@namedef{sdju@sign@#1}{\sdju@signx=#2\sdju@datex=#3\sdju@signbottom=#4
  \sdju@signpitch=#5\def\sdju@dategaps{#6}}}
\sdju@setsign{校内导师意见}{76.2mm}{76.2mm}{10.5mm}{15.6bp}{{3em}{1.5em}{1.5em}}
\sdju@setsign{企业导师意见}{76.2mm}{76.2mm}{10.5mm}{15.6bp}{{3em}{1.5em}{1.5em}}
\sdju@setsign{开题考核组意见}{76.2mm}{\sdju@tw{4200}}{\z@}{15.6bp}{{2em}{1.5em}{1.5em}}
\sdju@setsign{学院审核意见}{\sdju@tw{4200}}{\sdju@tw{4200}}{1.3mm}{23.5bp}{{4em}{1.5em}{1.5em}}
% 开题考核组意见栏（按原件测得）：首行基线距栏顶 12.0 mm，行距 18.6 磅（段前段后各 3 磅），
%   各行缩进两字，“专家人数：”“审查结果：”按原件字间空格，“（同意…）”另起一行（2100 twips），
%   第二个选择框在 76.2 mm，“考核组组长签名：”缩进 420 twips。
\newlength\sdju@reviewtop   \setlength\sdju@reviewtop{12mm}
\newlength\sdju@reviewpitch \setlength\sdju@reviewpitch{18.6bp}
% 考核组成员表的标题行：测得约 6 mm。表格默认最小行高取此值，其余行由 \RowHeight、\FormRow 给出。
\newlength\sdju@tablerowmin \setlength\sdju@tablerowmin{6mm}

% 栏目名对应的原件行高。这些栏目在原件中各占一整行、不跨页，排版时整栏放在同一页。
\newcommand\sdju@setrow[2]{\@namedef{sdju@row@#1}{#2}}
\sdju@setrow{校内导师意见}{\sdju@tw{4890}}
\sdju@setrow{企业导师意见}{\sdju@tw{4833}}
\sdju@setrow{开题考核组意见}{46.1mm}% 测得；组长签名行前空一行
\sdju@setrow{考核组对开题报告的意见}{\dimexpr\sdju@opinionrow+\sdju@rowmin\relax}
\sdju@setrow{学院审核意见}{38.7mm}
% 原件中栏目首段的特殊排法：评议表的“报告时间及地点”单独成一行（下有框线），
% 学院审核意见的提示语加粗。
\@namedef{sdju@first@考核组对开题报告的意见}{\sdju@firstrow}
\@namedef{sdju@first@学院审核意见}{\sdju@firstbold}
\ExplSyntaxOn
\tl_new:N \l__sdju_body_tl
\cs_new_protected:Npn \sdju@filterbody #1#2
  {
    \tl_set:Nn \l__sdju_body_tl {#2}
    % 旧写法的签字处（flushright 中的 tabular）不按原件位置重排
    \tl_if_in:NnF \l__sdju_body_tl { \FormSignature } { \sdju@signbottom = \c_zero_dim }
    \cs_if_exist:cTF { sdju@row@#1 }
      { \cs_if_exist_use:c { sdju@filter@#1 } }
      { \__sdju_headings: }
    \tl_set_eq:NN \sdju@filtered \l__sdju_body_tl
  }
\cs_new:Npn \sdju@filtered { }
% 正文小标题加粗：单独成段、以“1.1”“2.3.1”或“（1）”开头、不超过 40 字且不含句读的段落。
% 编号式小标题顶格（原件“1.1 课题来源”顶格），“（1）”式保留首行缩进；已写成 \textbf{1.1…} 的也顶格。
\seq_new:N \l__sdju_par_seq
\tl_new:N \l__sdju_par_tl
\bool_new:N \l__sdju_first_bool
\regex_const:Nn \c__sdju_num_regex { \A\s*(?:\c{noindent}\s*)?[0-9]+(?:\.[0-9]+)+ }
\regex_const:Nn \c__sdju_item_regex { \A\s*(?:\c{noindent}\s*)?[（\(][0-9]+[）\)] }
\regex_const:Nn \c__sdju_bfnum_regex { \A\s*(?:\c{noindent}\s*)?\c{textbf}\cB\{\s*[0-9]+(?:\.[0-9]+)+.*\cE\}\s*\Z }
\regex_const:Nn \c__sdju_stop_regex { [。，；！？]|\c{begin}|\c{item}|\c{cite}|\c{supercite} }
\cs_new_protected:Npn \__sdju_headings:
  {
    \seq_set_split_keep_spaces:NnV \l__sdju_par_seq { \par } \l__sdju_body_tl
    \tl_clear:N \l__sdju_body_tl
    \bool_set_true:N \l__sdju_first_bool
    \seq_map_inline:Nn \l__sdju_par_seq
      {
        \bool_if:NTF \l__sdju_first_bool
          { \bool_set_false:N \l__sdju_first_bool }
          { \tl_put_right:Nn \l__sdju_body_tl { \par } }
        \__sdju_heading:n {##1}
        \tl_put_right:NV \l__sdju_body_tl \l__sdju_par_tl
      }
  }
\cs_new_protected:Npn \__sdju_heading:n #1
  {
    \tl_set:Nn \l__sdju_par_tl {#1}
    \bool_set_false:N \l_tmpa_bool
    \int_compare:nNnT { \tl_count:n {#1} } < { 48 }
      { \regex_match:NVF \c__sdju_stop_regex \l__sdju_par_tl { \bool_set_true:N \l_tmpa_bool } }
    \bool_if:NTF \l_tmpa_bool
      {
        \regex_match:NVTF \c__sdju_bfnum_regex \l__sdju_par_tl
          { \regex_replace_once:nnN { \A\s*(?:\c{noindent}\s*)? } { \c{noindent} } \l__sdju_par_tl }
          {
            \regex_match:NVTF \c__sdju_num_regex \l__sdju_par_tl
              {
                \regex_replace_once:nnN { \A\s*(?:\c{noindent}\s*)? } { } \l__sdju_par_tl
                \tl_set:Ne \l__sdju_par_tl { \exp_not:N \noindent { \exp_not:N \bfseries \exp_not:V \l__sdju_par_tl } }
              }
              {
                \regex_match:NVT \c__sdju_item_regex \l__sdju_par_tl
                  { \tl_set:Ne \l__sdju_par_tl { { \exp_not:N \bfseries \exp_not:V \l__sdju_par_tl } } }
              }
          }
      }
      { }
  }
\cs_generate_variant:Nn \regex_match:NnTF { NV }
\cs_generate_variant:Nn \regex_match:NnT { NV }
\cs_generate_variant:Nn \regex_match:NnF { NV }
\cs_new_protected:cpn { sdju@filter@开题考核组意见 }
  {
    \tl_put_left:Nn \l__sdju_body_tl { \sdju@reviewsetup }
    % 人数未填时照原件印出“人”（原件在冒号后约四字处）
    \tl_replace_once:Nnn \l__sdju_body_tl { 专家人数：\par } { 专家人数：\hspace*{4.5em}人\par }
    \tl_replace_once:Nnn \l__sdju_body_tl { 专家人数： } { 专家\hspace{.5em}人\hspace{.5em}数\hspace{.5em}： }
    \tl_if_in:NnTF \l__sdju_body_tl { \quad }
      { \tl_replace_once:Nnn \l__sdju_body_tl { 审查结果： } { \sdju@reviewline } }
      { \tl_replace_once:Nnn \l__sdju_body_tl { 审查结果： } { \sdju@spread{审查结果：} } }
    \tl_replace_all:Nnn \l__sdju_body_tl { \,不通过 } { \hspace{1em}不\hspace{.5em}通\hspace{.5em}过 }
    \tl_replace_all:Nnn \l__sdju_body_tl { \,通过 } { \hspace{1em}通\hspace{.5em}过 }
    % 原件在“审查结果”下固定印“（同意　　人；不同意　　人）”：源码写了人数的按原件格式排，
    % 没写的照原件印出空白（见 \sdju@reviewline）
    \sdju@votesgivenfalse
    \regex_extract_once:NVNT \c__sdju_votes_regex \l__sdju_body_tl \l__sdju_votes_seq
      {
        \sdju@votesgiventrue
        \regex_replace_once:NnN \c__sdju_votes_regex { \c{sdju@votesmark} } \l__sdju_body_tl
        \tl_set:Ne \l_tmpa_tl
          { \exp_not:N \sdju@votes { \seq_item:Nn \l__sdju_votes_seq { 2 } } { \seq_item:Nn \l__sdju_votes_seq { 3 } } }
        \tl_replace_once:NnV \l__sdju_body_tl { \sdju@votesmark } \l_tmpa_tl
      }
    % 组长签名行在栏底（原件在空一行后的最后一段）
    \tl_if_in:NnTF \l__sdju_body_tl { \noindent 考核组组长签名： }
      {
        \tl_replace_once:Nnn \l__sdju_body_tl { \noindent 考核组组长签名： }
          { \par\vfill\noindent\hspace*{\sdju@tw{420}}考核组组长签名： }
      }
      {
        \tl_replace_once:Nnn \l__sdju_body_tl { 考核组组长签名： }
          { \hspace*{\sdju@tw{420}}考核组组长签名： }
      }
  }
\seq_new:N \l__sdju_votes_seq
\regex_const:Nn \c__sdju_votes_regex
  { （\s*同意\s*([0-9]*)\s*人\s*[，；,;]?\s*不同意\s*([0-9]*)\s*人\s*） }
\cs_generate_variant:Nn \regex_extract_once:NnNT { NV }
\cs_generate_variant:Nn \tl_replace_once:Nnn { NnV }
% 报告时间及地点一行（原件：“报告时间及地点：　年　月　日　时，　　室”，空白宽 2.5、1、1、2、7 字）。
% 源码只写“报告时间及地点：”时照原件印出空白；写成“…：2026年11月28日9时，测试室”的，数值填入空白
% （超出空白时按实际宽度）；其他写法照原样排。
\tl_new:N \l__sdju_report_tl
\seq_new:N \l__sdju_report_seq
\cs_new_protected:Npn \sdju@reportline
  {
    \tl_set_eq:NN \l__sdju_report_tl \sdju@firstpar
    \regex_replace_all:nnN { \c{noindent} | \s } { } \l__sdju_report_tl
    \regex_match:nVTF { \A 报告时间及地点： \Z } \l__sdju_report_tl
      { \sdju@reportfill { } { } { } { } { } { 室 } }
      {
        \regex_extract_once:nVNTF
          { \A 报告时间及地点：([0-9]*)年([0-9]*)月([0-9]*)日([0-9]*)时[，,]?(.*?)(室?)\Z }
          \l__sdju_report_tl \l__sdju_report_seq
          {
            \use:e
              {
                \exp_not:N \sdju@reportfill
                  { \seq_item:Nn \l__sdju_report_seq { 2 } } { \seq_item:Nn \l__sdju_report_seq { 3 } }
                  { \seq_item:Nn \l__sdju_report_seq { 4 } } { \seq_item:Nn \l__sdju_report_seq { 5 } }
                  { \seq_item:Nn \l__sdju_report_seq { 6 } } { \seq_item:Nn \l__sdju_report_seq { 7 } }
              }
          }
          { \sdju@firstpar }
      }
  }
\cs_generate_variant:Nn \regex_match:nnTF { nV }
\cs_generate_variant:Nn \regex_extract_once:nnNTF { nV }
\ExplSyntaxOff
\newcommand\sdju@slot[3][\hspace{.25em}]{%
  \setbox\@tempboxa\hbox{\ifx\relax#3\relax\else\hspace{.25em}#3#1\fi}%
  \ifdim\wd\@tempboxa<#2\hbox to#2{\hss\box\@tempboxa\hss}\else\box\@tempboxa\fi}
\newcommand\sdju@reportfill[6]{%
  \noindent 报告时间及地点：\sdju@slot{2.5em}{#1}年\sdju@slot{1em}{#2}月\sdju@slot{1em}{#3}日%
  \sdju@slot{2em}{#4}时，\sdju@slot[]{7em}{#5}%
  \ifx\relax#6\relax\ifx\relax#5\relax 室\fi\else#6\fi}

\newcolumntype{C}[1]{>{\centering\arraybackslash}m{#1}}
% 按原件单元格宽度（含左右边距、框线）给出的列：M 居中，L 居左，均垂直居中。
\newcolumntype{M}[1]{>{\centering\arraybackslash}m{\dimexpr#1-2\tabcolsep-\arrayrulewidth\relax}}
\newcolumntype{L}[1]{>{\raggedright\arraybackslash}m{\dimexpr#1-2\tabcolsep-\arrayrulewidth\relax}}
% 行高为 #1，文字在行内垂直居中。
\newdimen\sdju@rowsum
\NewDocumentCommand\RowHeight{m}{\rule[\dimexpr.38em-.5\dimexpr#1\relax\relax]{0pt}{#1}%
  \global\advance\sdju@rowsum by \dimexpr#1\relax}
\NewDocumentCommand\FormRow{m}{\rule[\dimexpr.38em-.5\dimexpr#1\relax\relax]{0pt}{#1}}
% 进度表末行（写作 \ScheduleEnd\\\hline）：原件进度表的内容是一个单元格，各阶段之间不画横线；
% 这一行不加表格的默认行高，只把各阶段行高之和补足到原件的最小行高。须在行首展开，故用 \def。
\def\ScheduleEnd{\noalign{\global\setbox\@arstrutbox\hbox{}}\sdju@schedpad&}
\newcommand\sdju@schedpad{%
  \ifdim\sdju@rowsum<\sdju@schedulemin
    \rule{0pt}{\dimexpr\sdju@schedulemin-\sdju@rowsum\relax}\fi}
% 竖排栏名：楷体小四加粗，单倍行距（15.6 磅网格），整体在栏内上下居中，字距不随栏高拉开。
\NewDocumentCommand\VerticalLabel{m}{%
  \vbox{\hsize=\dimexpr\sdju@labelcolumn-\arrayrulewidth\relax
    \sdju@formfont\baselineskip=15.6bp\bfseries\centering\let\\\par\noindent#1\par}}
% 原件的选择框：约一字宽的方框（楷体“□”在部分字体中过小，改为按字号画出）。
\NewDocumentCommand\FormCheckBox{}{\leavevmode\hbox to1em{\hss\raisebox{-.1em}{\hbox{%
  \vrule width\arrayrulewidth
  \vbox to.8em{\hrule width.8em height\arrayrulewidth\vss\hrule height\arrayrulewidth}%
  \vrule width\arrayrulewidth}}\hss}}
% 末行下方的空白：与首行上方对称；末项深度较大（如居中的 minipage 图）时不得为负，
% 否则末项会伸出单元格、压到下一栏。
\newcommand\sdju@bottomkern{%
  \@tempdima=\dimexpr\baselineskip-\sdju@firstbase-\prevdepth\relax
  \ifdim\@tempdima<2bp \@tempdima=2bp\fi
  \kern\@tempdima}
% 单元格内的横线：把上一段与下一段分成原件中的两行。
\NewDocumentCommand\FormRule{}{\par
  \sdju@bottomkern
  \nointerlineskip\hbox to\linewidth{\kern-\sdju@cellpad
    \vrule width\dimexpr\linewidth+2\sdju@cellpad\relax height\arrayrulewidth\hss}%
  \prevdepth=\dimexpr\baselineskip-\sdju@firstbase\relax}
% 签字两行：#1 “签字：…”或“负责人：…”，#2 “日期：…”，按原件位置缩进。
% 在开题意见、学院审核意见栏中由栏目统一排到原件位置（见 \sdju@cellbox）。
\newbox\sdju@signbox
\newbox\sdju@cellbody
\newif\ifsdju@signdefer
\newbox\sdju@datebox
\NewDocumentCommand\FormSignature{mm}{%
  \setbox\@tempboxa\hbox{\hspace*{\sdju@signx}#1}%
  \setbox\sdju@datebox\hbox{\hspace*{\sdju@datex}#2}%
  \global\setbox\sdju@signbox\vbox{\copy\@tempboxa\nointerlineskip
    \kern\dimexpr\sdju@signpitch-\dp\@tempboxa-\ht\sdju@datebox\relax
    \box\sdju@datebox}%
  \ifsdju@signdefer\else\par\noindent\box\sdju@signbox\par\fi}
% 同一行中把日期排到原件的日期位置。
\NewDocumentCommand\FormDate{m}{%
  \hfill\makebox[\dimexpr\linewidth-\sdju@datex\relax][l]{#1}}
% 开题考核组意见栏的排法。
\newcommand\sdju@reviewsetup{%
  \baselineskip=\sdju@reviewpitch
  \kern\dimexpr\sdju@reviewtop-\sdju@reviewpitch+\prevdepth\relax}
\newcommand\sdju@spread[1]{\leavevmode\hbox to7em{\sdju@distribute{#1}}}
% “审查结果：”后的第一个选项排在标签后半字处，第二个选项与日期同列。
\newif\ifsdju@votesgiven
\def\sdju@votesmark{}
\long\def\sdju@reviewline#1\quad#2\par{\sdju@spread{审查结果：}%
  \hspace{.5em}\hbox to\dimexpr\sdju@signx-9.5em\relax{#1\hss}#2%
  \ifsdju@votesgiven\else\sdju@votes{}{}\fi\par}
% “（同意　　人；不同意　　人）”：另起一行，与“负责人”同列（2100 twips），人数写在两字宽的空白中。
\newcommand\sdju@votes[2]{\par\noindent\hspace*{\sdju@tw{2100}}%
  （\hspace{.5em}同意\hbox to2em{\hss#1\hss}人；\hspace{.5em}不同意\hbox to2em{\hss#2\hss}人\hspace{.5em}）}

% ------------------------------------------------------------------
% 表格行的排法。每个栏目（\FormHeading 标题行、formbox 内容行）排成一个整宽的框，
% 上下相邻的框共用一条框线；内容行跨页时在页底封口、下页顶部重画上框线，不重复栏目标题，
% 与 Word 跨页表格一致。同名的相邻 formbox（如实施方案的两部分）属于原件的同一单元格，
% 中间不画横线。
\newbox\sdju@body
\newbox\sdju@piece
\newdimen\sdju@available
\newdimen\sdju@total
\newdimen\sdju@cellwidth
\newif\ifsdju@pending   % 上一内容行末片尚未画底线
\newif\ifsdju@keep      % 本栏整栏排在一页
\newif\ifsdju@join      % 本栏接续上一同名栏目
\newif\ifsdju@signline  % \Signature 是否画签字线（表格内不画）
\sdju@signlinetrue
\def\sdju@lastlabel{}
\def\sdju@vlabel{}
% 给上一内容行补画底线；随后的框线与之重合。
\newcommand\sdju@flush{%
  \ifsdju@pending\ifvmode\ifinner\else
    \global\sdju@pendingfalse
    \nointerlineskip
    \moveleft\dimexpr(\FormTableWidth-\textwidth)/2\relax\vbox{\hrule width\FormTableWidth height\arrayrulewidth}%
    \nointerlineskip\kern-\arrayrulewidth
  \fi\fi\fi}
\newcommand\sdju@getavailable{%
  \ifdim\pagegoal=\maxdimen \sdju@available=\textheight
  \else \sdju@available=\dimexpr\pagegoal-\pagetotal\relax\fi
  \advance\sdju@available by -2\arrayrulewidth}
% 画一片：#1 是否画上框线，#2 是否画下框线（1/0），#3 片内高度；内容取自 \sdju@piece。
\newcommand\sdju@drawpiece[3]{%
  \nointerlineskip
  \moveleft\dimexpr(\FormTableWidth-\textwidth)/2\relax\vbox{%
    \ifnum#1=1 \hrule height\arrayrulewidth\fi
    \hbox to\FormTableWidth{\vrule width\arrayrulewidth
      \ifx\sdju@vlabel\@empty\else
        \vbox to#3{\vss\VerticalLabel{\sdju@vlabel}\vss}%
        \vrule width\arrayrulewidth
      \fi
      \kern\sdju@cellpad\vbox to#3{\box\sdju@piece\vss}\hfil\kern\sdju@cellpad
      \vrule width\arrayrulewidth}%
    \ifnum#2=1 \hrule height\arrayrulewidth\fi}%
  \ifnum#2=1 \nointerlineskip\kern-\arrayrulewidth\fi}
% 单元格内容：首行基线距上框线 \sdju@firstbase，末行下方留出与首行对称的空白。
\newcommand\sdju@cellbox[2]{% #1 宽度，#2 内容
  \vbox{\hsize=#1\linewidth=\hsize\columnwidth=\hsize
    \sdju@formfont\sdju@signlinefalse
    % 单元格比版心窄，不能断开的西文长词（如 SWE-agent[12]）可能顶出栏框：
    % 允许个别行适当放宽字距后再断行，只作用于原本排不下的段落。
    \emergencystretch=3em
    \global\setbox\sdju@signbox\box\voidb@x
    \ifdim\sdju@signbottom>\z@ \sdju@signdefertrue\let\vfill\relax\def\flushright{}\def\endflushright{}\fi
    \setbox\sdju@cellbody\vbox{%
      \prevdepth=\dimexpr\baselineskip-\sdju@firstbase\relax
      #2\par
      \ifdim\prevdepth>-1000pt
        \sdju@bottomkern
      \else\kern\dimexpr\baselineskip-\sdju@firstbase\relax\fi}%
    \dimen@=\dimexpr\ht\sdju@cellbody+\dp\sdju@cellbody\relax
    \unvbox\sdju@cellbody
    \ifvoid\sdju@signbox\else
      % 签字块排在栏底（单元格按原件行高拉开时由这里的 fill 推到底部），与正文至少隔一行
      \kern12bp
      \vskip\z@\@plus1fill
      \box\sdju@signbox
      \kern\dimexpr\sdju@signbottom-\prevdepth\relax
    \fi}}
\newcommand\sdju@firstrow{%
  \prevdepth=\dimexpr\baselineskip-\sdju@firstbase-(\sdju@rowmin-\baselineskip)/2\relax
  \sdju@reportline\par
  \kern\dimexpr(\sdju@rowmin-\baselineskip)/2\relax
  \FormRule
  % 下一段是原件印好的提示语“考核组对开题报告的意见（…）：”，单倍行距
  \expandafter\sdju@splitfirst\sdju@rest\par\sdju@nil
  {\baselineskip=15.6bp\sdju@firstpar\par}}
% 学院审核意见的提示语加粗，首行基线距栏顶 12.5 bp（原件）。
\newcommand\sdju@firstbold{\prevdepth=\dimexpr\baselineskip-12.5bp\relax{\bfseries\sdju@firstpar\par}}
\long\def\sdju@splitfirst#1\par#2\sdju@nil{\def\sdju@firstpar{#1}\def\sdju@rest{#2}}

\NewDocumentCommand\FormHeading{m}{%
  \par
  \sdju@flush
  \ifcsname sdju@width@#1\endcsname
    \global\FormTableWidth=\csname sdju@width@#1\endcsname\relax
  \else\global\FormTableWidth=\sdju@defaultwidth\fi
  \ifcsname sdju@tablerow@#1\endcsname
    \global\sdju@tablerowmin=\csname sdju@tablerow@#1\endcsname\relax
  \else\global\sdju@tablerowmin=6mm\fi
  \setbox\sdju@body=\sdju@cellbox{\dimexpr\FormTableWidth-2\sdju@cellpad-2\arrayrulewidth\relax}
    {\baselineskip=15.6bp\prevdepth=2.6bp\bfseries\noindent#1}% 首行基线距上框线 13 bp
  \sdju@total=\dimexpr\ht\sdju@body+\dp\sdju@body\relax
  \ifcsname sdju@headmin@#1\endcsname
    \dimen@=\csname sdju@headmin@#1\endcsname\relax\else\dimen@=\sdju@headmin\fi
  \ifdim\sdju@total<\dimen@ \sdju@total=\dimen@\fi
  \sdju@flush
  \sdju@needspace{\dimexpr\sdju@total+3\baselineskip+2\arrayrulewidth\relax}%
  \setbox\sdju@piece=\vbox to\sdju@total{\vss\unvbox\sdju@body\vss}%
  \begingroup\let\sdju@vlabel\@empty\sdju@drawpiece{1}{1}{\sdju@total}\endgroup
  \nobreak
  \global\sdju@pendingfalse\gdef\sdju@lastlabel{}}

% formbox{最小高度}[栏目名][竖排栏名]：栏目名用于识别原件的行高和同一单元格的接续，不再印出。
\NewDocumentEnvironment{formbox}{m O{} O{} +b}{%
  \par
  \def\sdju@label{#2}\def\sdju@vlabel{#3}%
  \sdju@keepfalse \sdju@joinfalse
  \sdju@total=#1\relax
  \ifcsname sdju@row@#2\endcsname
    \sdju@keeptrue
    % 原件行高以类文件为准，不取源码中给的最小高度
    \sdju@total=\csname sdju@row@#2\endcsname\relax
  \fi
  \ifx\sdju@vlabel\@empty\else\sdju@keeptrue\fi
  \ifsdju@pending\ifx\sdju@vlabel\@empty\ifx\sdju@label\@empty\else
    \ifx\sdju@label\sdju@lastlabel \sdju@jointrue\fi\fi\fi\fi
  \sdju@cellwidth=\dimexpr\FormTableWidth-2\sdju@cellpad-2\arrayrulewidth\relax
  \ifx\sdju@vlabel\@empty\else
    \advance\sdju@cellwidth by -\sdju@labelcolumn
    \setbox\sdju@piece=\VerticalLabel{\sdju@vlabel}%
    \ifdim\sdju@total<\dimexpr\ht\sdju@piece+\dp\sdju@piece+4bp\relax
      \sdju@total=\dimexpr\ht\sdju@piece+\dp\sdju@piece+4bp\relax\fi
  \fi
  \sdju@signdefault
  \ifcsname sdju@sign@#2\endcsname\csname sdju@sign@#2\endcsname\fi
  \sdju@filterbody{#2}{#4}%
  \ifcsname sdju@first@#2\endcsname
    \expandafter\sdju@splitfirst\sdju@filtered\par\sdju@nil
    \setbox\sdju@body=\sdju@cellbox{\sdju@cellwidth}%
      {\csname sdju@first@#2\endcsname\sdju@rest}%
  \else
    \setbox\sdju@body=\sdju@cellbox{\sdju@cellwidth}{\sdju@filtered}%
  \fi
  \ifdim\sdju@total<\dimexpr\ht\sdju@body+\dp\sdju@body\relax
    \sdju@total=\dimexpr\ht\sdju@body+\dp\sdju@body\relax\fi
  % 换页：接续的栏目至少要放下两行；整栏排的栏目放不下时整栏移到下页；其余栏目至少放下两行。
  \sdju@getavailable
  \ifsdju@keep
    \ifdim\sdju@total>\sdju@available\ifdim\sdju@total<\textheight
      \sdju@flush\newpage\sdju@joinfalse\sdju@getavailable\fi\fi
  \else
    \ifdim\sdju@available<\dimexpr2\baselineskip+2\sdju@cellpad\relax
      \sdju@flush\newpage\sdju@joinfalse\sdju@getavailable\fi
  \fi
  \ifsdju@join\global\sdju@pendingfalse\else\sdju@flush\fi
  % 跨页拆分时末行深度不超过预留的底部空白（4.5 bp），深度大的盒子不会伸出页底框线
  \splittopskip=\sdju@firstbase\splitmaxdepth=4.5bp\vbadness=10000
  \loop\ifdim\dimexpr\ht\sdju@body+\dp\sdju@body\relax>\sdju@available
    \setbox\sdju@piece=\vsplit\sdju@body to\dimexpr\sdju@available-\splitmaxdepth\relax
    \ifsdju@join\sdju@drawpiece{0}{1}{\sdju@available}\else
      \sdju@drawpiece{1}{1}{\sdju@available}\fi
    \sdju@joinfalse
    \newpage\sdju@getavailable
    \sdju@total=\dimexpr\ht\sdju@body+\dp\sdju@body\relax
  \repeat
  % 末片：最小高度在本页放不下时只排到页底，不把空白带到下一页。
  \ifdim\sdju@total>\sdju@available \sdju@total=\sdju@available\fi
  \setbox\sdju@piece=\vbox to\sdju@total{\unvbox\sdju@body\vfil}%
  \ifsdju@join\sdju@drawpiece{0}{0}{\sdju@total}\else
    \sdju@drawpiece{1}{0}{\sdju@total}\fi
  \nobreak
  \global\sdju@pendingtrue
  \global\let\sdju@lastlabel\sdju@label
}{}
\AddToHook{para/before}{\sdju@flush}
\AddToHook{cmd/newpage/before}{\sdju@flush}
\AddToHook{cmd/clearpage/before}{\sdju@flush}
\AddToHook{enddocument}{\sdju@flush}
% 进度表、考核组成员表：与上下栏目共用框线，列宽按原件单元格宽度给出。
\AddToHook{env/longtable/before}{\sdju@flush\nointerlineskip\kern-\arrayrulewidth}
\AddToHook{env/longtable/begin}{%
  \setlength\tabcolsep{\sdju@cellpad}%
  \setlength\LTleft{0pt plus 1fill minus 1fill}\setlength\LTright{\LTleft}%
  \sdju@formfont\sdju@signlinefalse
  \global\sdju@rowsum=\z@
  \edef\arraystretch{\fpeval{\sdju@tablerowmin/\baselineskip}}}
\AddToHook{env/longtable/after}{\nointerlineskip\kern-\arrayrulewidth}
\ExplSyntaxOn
\seq_new:N \l__sdju_ws_seq
\tl_new:N \l__sdju_ws_tl
\tl_new:N \l__sdju_wsa_tl
\tl_new:N \l__sdju_wsb_tl
\tl_new:N \sdju@wsA
\tl_new:N \sdju@wsB
\box_new:N \l__sdju_ws_box
\bool_new:N \g__sdju_ws_bool
\cs_new_protected:Npn \sdju@wsmark { }
\cs_new_protected:Npn \sdju@wordsplit #1#2#3
  {
    \bool_gset_false:N \g__sdju_ws_bool
    \tl_set:No \l__sdju_ws_tl {#1}
    \tl_if_in:NnF \l__sdju_ws_tl { \\ }
      {
        \regex_replace_all:nnN { (的|之|与|和|及|或|、|：|级) } { \1\c{sdju@wsmark} } \l__sdju_ws_tl
        \regex_replace_all:nnN
          { (系统|设计|研究|实现|分析|控制|平台|装置|方法|算法|模型|技术|应用|优化|检测|监测|识别|管理|开发|仿真|评价|评估|预测|策略|机制|框架|方案|结构|电路|软件|网站|小程序|机器人|智能|自动|远程|在线|实时|无线|多功能|一体化|发电|电机|机组|风力|光伏|储能|电池|充电|数据|信息|网络|物联网|传感|控制器|监控|安全|校园|家居|环境|车辆|无人机|图像|视频|语音|深度|机器|神经|卷积|强化|嵌入式|单片机|教学|医疗|农业|工业|交通|物流|能源|材料|工艺|生产|制造|加工|测试|测量|驱动|伺服|电源|变频|变桨|偏航|液压|气动|机械|结构|零件|模具|夹具|数字|虚拟|可视化|云|边缘|移动|微信|用户|服务|调度|规划|路径|定位|导航|通信|协议) }
          { \c{sdju@wsmark}\1 } \l__sdju_ws_tl
        \seq_set_split_keep_spaces:NnV \l__sdju_ws_seq { \sdju@wsmark } \l__sdju_ws_tl
        \int_step_inline:nn { \seq_count:N \l__sdju_ws_seq - 1 }
          {
            \tl_clear:N \l__sdju_wsa_tl
            \tl_clear:N \l__sdju_wsb_tl
            \seq_map_indexed_inline:Nn \l__sdju_ws_seq
              {
                \int_compare:nNnTF {####1} > {##1}
                  { \tl_put_right:Nn \l__sdju_wsb_tl {####2} }
                  { \tl_put_right:Nn \l__sdju_wsa_tl {####2} }
              }
            \tl_trim_spaces:N \l__sdju_wsa_tl
            \tl_trim_spaces:N \l__sdju_wsb_tl
            \bool_lazy_or:nnF { \tl_if_empty_p:N \l__sdju_wsa_tl } { \tl_if_empty_p:N \l__sdju_wsb_tl }
              {
                \hbox_set:Nn \l__sdju_ws_box { \l__sdju_wsa_tl }
                \dim_compare:nNnF { \box_wd:N \l__sdju_ws_box } > {#2}
                  {
                    \hbox_set:Nn \l__sdju_ws_box { \l__sdju_wsb_tl }
                    \dim_compare:nNnF { \box_wd:N \l__sdju_ws_box } > {#3}
                      {
                        \tl_set_eq:NN \sdju@wsA \l__sdju_wsa_tl
                        \tl_set_eq:NN \sdju@wsB \l__sdju_wsb_tl
                        \bool_gset_true:N \g__sdju_ws_bool
                      }
                  }
              }
          }
      }
  }
\cs_new:Npn \sdju@ifws { \bool_if:NTF \g__sdju_ws_bool }
\ExplSyntaxOff

% 采用本科开题报告的中文词界规则，允许用手工换行覆盖。
\NewDocumentCommand\TitleText{m}{%
  \begingroup\centering
  \sdju@wordsplit{#1}{\linewidth}{\linewidth}%
  \sdju@ifws{%
    \setbox\z@\hbox{#1}%
    \ifdim\wd\z@>\linewidth \sdju@wsA\\\sdju@wsB\else #1\fi
  }{#1}\par\endgroup}
% 校名图样取自本模板的 Word 原件。
\NewDocumentCommand\CoverLogo{}{%
  \par\centering\includegraphics[width=299bp]{sdju-wordmark.jpg}\par}
% 原件封面标题：黑体一号，基线在校名图样下方 \sdju@titlebase 处。
\NewDocumentCommand\CoverTitle{m}{%
  \par\nointerlineskip
  \vbox to\sdju@titlebase{\vss\hbox to\linewidth{\hss\heiti\sdjufont{\sdju@coversize}{32}#1\hss}}%
  \par}
% 原件封面栏名：楷体小三号，在 2520 twips 宽的单元格中分散对齐。
% 填写内容排成一行，在填写线上左右居中（用户 2026-12-04、12-05）。超出填写线时先允许像原件那样
% 向右略伸出（至多 884 twips，伸出时从填写线左端起排），仍排不下则逐级缩小字号：小三、四号、小四、五号。
% 可选参数保留兼容，不再使用。
\newbox\sdju@coverbox
\newif\ifsdju@fitted
\newcommand\sdju@coverfit[1]{%
  \sdju@fittedfalse
  \@for\sdju@sz:=15,14,12,10.5\do{%
    \ifsdju@fitted\else
      \global\setbox\sdju@coverbox\hbox{\fontsize{\sdju@sz bp}{19bp}\selectfont#1}%
      \ifdim\wd\sdju@coverbox>\dimexpr\sdju@tw{4557}+\sdju@tw{884}\relax\else\sdju@fittedtrue\fi
    \fi}}
\NewDocumentCommand\CoverField{O{}mm}{%
  \rule{0pt}{\sdju@fieldheight}\hbox to\linewidth{\sdju@distribute{#2}} &
  \sdju@coverfit{#3}%
  \ifdim\wd\sdju@coverbox>\linewidth
    \hbox to\linewidth{\box\sdju@coverbox\hss}% 伸出部分在右侧，不压栏名
  \else\hbox to\linewidth{\hss\box\sdju@coverbox\hss}\fi\\\cline{2-2}}
\ExplSyntaxOn
% 分散对齐：逐字之间加等宽的弹性空白。
\cs_new_protected:Npn \sdju@distribute #1
  {
    \bool_set_true:N \l_tmpa_bool
    \tl_map_inline:nn {#1}
      { \bool_if:NTF \l_tmpa_bool { \bool_set_false:N \l_tmpa_bool } { \hfil } ##1 }
  }
\ExplSyntaxOff

% 导言区基本信息命令。
\author{}
\newcommand\sdju@studentid{}
\newcommand\studentid[1]{\renewcommand\sdju@studentid{#1}}
\newcommand\sdju@school{}
\newcommand\school[1]{\renewcommand\sdju@school{#1}}
\newcommand\sdju@supervisor{}
\newcommand\supervisor[1]{\renewcommand\sdju@supervisor{#1}}
\newcommand\sdju@companysupervisor{}
\newcommand\companysupervisor[1]{\renewcommand\sdju@companysupervisor{#1}}
\title{}
\newcommand\sdju@researchdirection{}
\newcommand\researchdirection[1]{\renewcommand\sdju@researchdirection{#1}}
\newcommand\sdju@degreefield{}
\newcommand\degreefield[1]{\renewcommand\sdju@degreefield{#1}}
\newcommand\sdju@companysupervisorunit{}
\newcommand\companysupervisorunit[1]{\renewcommand\sdju@companysupervisorunit{#1}}
\newcommand\sdju@thesisperiod{}
\newcommand\thesisperiod[1]{\renewcommand\sdju@thesisperiod{#1}}
\newcommand\sdju@proposaldatesrc{}
\newcommand\proposaldate[1]{\renewcommand\sdju@proposaldatesrc{#1}}
\newcommand\sdju@proposaldate{%
  \ifx\sdju@proposaldatesrc\@empty
    \hbox to\linewidth{\hspace*{\dimexpr\sdju@tw{108}+3em\relax}年\hspace{2em}月\hspace{2em}日\hss}%
  \else\sdju@proposaldatesrc\fi}

% 封面题目：楷体，靠左，首行缩进 300 twips；按词界换行（见 \TitleText）。
\newcommand\sdju@covertitle{\@title}
\newcommand\sdju@companymentor{%
  \sdju@companysupervisor
  \ifx\sdju@companysupervisorunit\@empty\else
    \ifx\sdju@companysupervisor\@empty\else，\fi
    \sdju@companysupervisorunit
  \fi}

\newcommand\makecover{%
  \begin{titlepage}
  \centering
  \vspace*{\dimexpr10.9mm-12bp\relax}
  \CoverLogo
  \CoverTitle{硕士研究生学位论文开题报告}
  \vspace{\sdju@fieldskip}
  \begin{coverfields}
  \CoverField[up]{论文题目}{\sdju@covertitle}
  \CoverField{类别（领域）}{\sdju@degreefield}
  \CoverField{研究方向}{\sdju@researchdirection}
  \CoverField{校内导师}{\sdju@supervisor}
  \CoverField{企业导师及单位}{\sdju@companymentor}
  \CoverField{学号}{\sdju@studentid}
  \CoverField{姓名}{\@author}
  \CoverField{学院}{\sdju@school}
  \CoverField{论文起止年限}{\sdju@thesisperiod}
  \CoverField{申请开题日期}{\sdju@proposaldate}
  \end{coverfields}
  \vfill
  {\songti\bfseries\sdjufont{14}{21}上海电机学院研究生处\par}
  \vspace{3.1mm}
  \end{titlepage}}

% 原件封面栏目表：距左页边距 828 twips，栏名单元格 2520 twips（左右边距各 108 twips），
% 填写处 4557 twips，下边框即填写线。填写内容楷体小三。
\NewDocumentEnvironment{coverfields}{}{%
  \par\raggedright\kaishu\sdjufont{\sdju@fieldsize}{19}%
  \noindent\hspace*{\sdju@tw{828}}%
  \begin{tabular}{@{}p{\sdju@tw{2304}}@{\hspace{\sdju@tw{108}}}p{\sdju@tw{4557}}@{}}%
}{\end{tabular}\par}
\newcommand\sdju@coversize{26}
\newcommand\sdju@fieldsize{15}
\newcommand\sdju@titlebase{11.6mm}
\newcommand\sdju@fieldskip{30.55mm}
% 学校开题报告原件封面：单行字段的基线间距为 35.5 磅。
% 以单元格内的支柱设置行高，避免 m 列的垂直居中改变整张表的参考点。
\newcommand\sdju@fieldheight{29.8bp}
\AtBeginDocument{\sdjufont{12}{19.5}\pagestyle{empty}}
\RequirePackage[backend=biber,style=gb7714-2005,gbnamefmt=lowercase,
  gbpub=false,gbtype=true,url=true]{biblatex}
\RequirePackage[hidelinks,unicode]{hyperref}
% 参考文献也是填写内容：楷体小四号。
\renewcommand*\bibfont{\sdju@formfont}
\newcommand\sdju@signrole[1]{\global\@namedef{sdju@sigon@#1}{}}
\newcommand\sdju@signdate[4]{\global\@namedef{sdju@sdate@#1}{{#2}{#3}{#4}}}
\newcommand\sdju@signdir{signatures/}
% \sdju@ifsign{角色}{有签名时}{没有时}
\newcommand\sdju@ifsign[3]{%
  \ifcsname sdju@sigon@#1\endcsname
    \IfFileExists{\sdju@signdir#1.png}{#2}{%
      \ClassWarningNoLine{sdjumproposal}{配置文件声明了签名角色 #1，但找不到 \sdju@signdir#1.png，该处留空}#3}%
  \else #3\fi}
\newbox\sdju@sigbox
% 签名图片（零尺寸，参考点在签字处左端的签字线上）：#1 角色，#2 签字处宽度，#3 签名高度；
%   图片在签字处中水平居中
\newcommand\sdju@sign[3]{\sdju@ifsign{#1}{%
  \setbox\sdju@sigbox\hbox{\includegraphics[height=#3,width=#2,keepaspectratio]{\sdju@signdir#1.png}}%
  \smash{\rlap{\kern\dimexpr(#2-\wd\sdju@sigbox)/2\relax\box\sdju@sigbox}}}{}}
\newif\ifsdju@hasdate
\newcount\sdju@dbest \newcount\sdju@dcur
\newcommand\sdju@getdate[1]{%
  \global\sdju@hasdatefalse \sdju@dbest=\m@ne
  \gdef\sdju@dy{}\gdef\sdju@dm{}\gdef\sdju@dd{}%
  \@for\sdju@r:=#1\do{%
    \ifcsname sdju@sdate@\sdju@r\endcsname
      \expandafter\expandafter\expandafter\sdju@getdate@i\csname sdju@sdate@\sdju@r\endcsname
    \fi}}
\newcommand\sdju@getdate@i[3]{%
  \sdju@dcur=\numexpr(#1)*10000+(#2)*100+(#3)\relax
  \ifnum\sdju@dcur>\sdju@dbest
    \sdju@dbest=\sdju@dcur \global\sdju@hasdatetrue
    \gdef\sdju@dy{#1}\gdef\sdju@dm{#2}\gdef\sdju@dd{#3}%
  \fi}
% 「年 月 日」填入日期：#1 角色列表，#2「年」前空白的宽度（年份右对齐写在其中；为 0 时年份写在
%   「年」左侧之外，不占宽度），#3、#4「月」「日」前空白的宽度（月、日在其中居中）。没有日期时
%   与原来的「年\hspace{#3}月\hspace{#4}日」相同。数字放在 \hbox 中（不用 \makebox：xeCJK 会在
%   汉字与 \makebox 之间加中西文间距，使「月」「日」右移），填入日期后「年」「月」「日」的位置不变
\newcommand\sdju@datefill[4]{%
  \sdju@getdate{#1}%
  \ifsdju@hasdate\else\gdef\sdju@dy{}\gdef\sdju@dm{}\gdef\sdju@dd{}\fi
  \ifdim#2=\z@ \llap{\sdju@dy}\else\sdju@dateslot{#2}{\hss\sdju@dy\hss}\fi
  年\sdju@dateslot{#3}{\hss\sdju@dm\hss}月\sdju@dateslot{#4}{\hss\sdju@dd\hss}日}
% 承诺页的年、月、日空白带下划线（原件），表格中不带。
\newcommand\sdju@dateslot[2]{\ifsdju@signline\rlap{\rule[-1bp]{#1}{\arrayrulewidth}}\fi\hbox to#1{#2}}

% 角色由原件的签字位置决定，空处可供手签。原件只在承诺页的签字处画下划线，
% 表格中的“签字：”后留空白。
\newcommand\sdju@signwidth{26mm}
\NewDocumentCommand\Signature{O{\sdju@signwidth}m}{%
  \leavevmode\raisebox{-.8bp}[0pt][0pt]{\sdju@sign{#2}{#1}{20bp}}%
  \ifsdju@signline\rule[-1bp]{#1}{\arrayrulewidth}\else\hspace*{#1}\fi}
% 年、月、日前的空白：承诺页按原模板；开题意见、评议表按原件测得（3、1.5、1.5 字）。
\newcommand\sdju@dategaps{{2.5em}{1.4em}{1.4em}}
\NewDocumentCommand\SignatureDate{m}{%
  \leavevmode\expandafter\sdju@signaturedate\sdju@dategaps{#1}}
\newcommand\sdju@signaturedate[4]{%
  \hbox to\dimexpr#1+#2+#3+3em\relax{\sdju@datefill{#4}{#1}{#2}{#3}\hss}}
\InputIfFileExists{sdju-signatures.cfg}{}{}

% 填写事项页（原件：标题楷体小二，正文楷体四号、首行缩进两字，按 15.6 磅文档网格排成 31.2 磅行距）。
\NewDocumentEnvironment{noticepage}{m}{%
  \clearpage\vspace*{\sdju@noticetop}%
  {\centering\kaishu\sdjufont{18}{31.2}#1\par}%
  \vspace{\sdju@noticeskip}%
  \kaishu\sdjufont{14}{31.2}\parindent=2em\relax}{\par\clearpage}
\newcommand\sdju@noticetop{14.6mm}
\newcommand\sdju@noticeskip{10.4mm}
% 承诺页（原件：楷体四号，固定行距 35 磅，右缩进 746 twips；签字行距左页边距 54.95 mm，
% “研究生”与“校内导师”同宽，签字处下划线 32.1 mm；“日期：”距左页边距 66.65 mm，年、月、日前
% 各留两字宽的下划线）。
\NewDocumentEnvironment{promisepage}{}{%
  \clearpage\vspace*{\sdju@promisetop}%
  \kaishu\sdjufont{14}{35}\parindent=2em\rightskip=\sdju@tw{746}\relax}{\par\clearpage}
\NewDocumentEnvironment{promisesignatures}{+b}{%
  \par\vspace{35bp}\rightskip\z@\parindent\z@\leftskip=54.95mm\relax
  \def\sdju@signwidth{32.1mm}\def\sdju@dategaps{{2em}{2em}{2em}}\def\\{\par}%
  \sdju@promisefilter{#1}\sdju@filtered}{\par}
\NewDocumentCommand\PromiseDate{m}{\par\noindent\hspace*{\dimexpr66.65mm-\leftskip\relax}#1\par}
\newcommand\sdju@promisetop{20.8mm}
\newcommand\sdju@fourwide[1]{\leavevmode\hbox to4em{\sdju@distribute{#1}}}
\ExplSyntaxOn
\cs_new_protected:Npn \sdju@promisefilter #1
  {
    \tl_set:Nn \l__sdju_body_tl {#1}
    \tl_replace_once:Nnn \l__sdju_body_tl { 研\ 究\ 生（签字） } { \sdju@fourwide{研究生}（签字） }
    \tl_replace_once:Nnn \l__sdju_body_tl { 研究生（签字） } { \sdju@fourwide{研究生}（签字） }
    \tl_set_eq:NN \sdju@filtered \l__sdju_body_tl
  }
\ExplSyntaxOff

% 原件从开题正文开始编号，意见表及评议表单独归档。
\setlength\footskip{11bp}
\newcommand\ps@proposalbody{%
  \let\@oddhead\@empty\let\@evenhead\@empty
  \def\@oddfoot{\hfil\normalfont\sdjufont{9}{11.7}\thepage\hfil}%
  \let\@evenfoot\@oddfoot}
