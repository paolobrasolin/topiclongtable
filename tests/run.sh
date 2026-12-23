#!/bin/bash
# Compile the test documents and check what the package wrote.
# Usage: tests/run.sh [document ...]; needs pdflatex and latexmk.
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
sed 's@<<DATE>>@2026/01/01@g;s/<<VERSION>>/TEST/g' "$here/../topiclongtable.sty" > "$work/topiclongtable.sty"
cp "$here"/*.tex "$work"
cd "$work" || exit 1
export max_print_line=1000
fails=0
ok() { if eval "$2"; then echo "ok: $1"; else echo "FAIL: $1"; fails=$((fails + 1)); fi; }
tex() { pdflatex -interaction=nonstopmode "$@" > /dev/null 2>&1; }
mk() { latexmk -pdf -interaction=nonstopmode "$1.tex" > "$1.mk" 2>&1; }
clean() { ! grep -qE '^!|Rerun to get|may have changed' "$1.log"; }
rows() { grep -oE 'TltSetDataRow \{TLT'"$2"'\}.*' "$1.aux" | sed 's/^[^}]*}//;s/ *{{\([^}]*\)}.*/\1/' | tr ',' '\n' | grep -v '^0$' | paste -sd,; }

t_pages() {
  tex pages; ok "first run asks for a rerun" "grep -q 'Rerun to get' pages.log"
  rm -f pages.*x pages.log; cp "$here/pages.tex" .
  ok "one latexmk call settles the tables" "mk pages && clean pages"
  ok "groups split at page breaks" "[ \$(( \$(rows pages 1 | tr , +) )) = 90 ] && [ \"\$(rows pages 1)\" != 12,12,12,12,12,12,12,6 ]"
  ok "no .tlt file" "[ ! -e pages.tlt ]"
  cp pages.aux before; tex pages
  ok "a further run changes nothing" "cmp -s before pages.aux && clean pages"
  sed -i 's/RowsTable{7}/RowsTable{8}/;s/^\\clearpage/x\\par\\clearpage/;s/begin{document}/&\\vspace*{5cm}/' pages.tex
  ok "latexmk settles an edited document" "mk pages && clean pages && ! cmp -s before pages.aux"
  sed -i '/usepackage{topic/d;/input{rows}/d;/TopicSetup/d;s/\\RowsTable{.*}/x/' pages.tex; tex pages
  ok "the .aux file is harmless without the package" "! grep -q '^!' pages.log"
}
t_keep() {
  ok "keep compiles" "mk keep && clean keep"
  ok "groups stay whole" "[ \"\$(rows keep 1)\" = 12,12,12,12,12,12,12,6 ]"
  ok "min-fill of 1 keeps only inner groups" "[ \"\$(rows keep 2)\" = 12,12,12,8,4,12,12,12,4,2 ]"
  ok "groups can be left to break anywhere" "[ \"\$(rows keep 3)\" != \"\$(rows keep 2)\" ]"
}
t_long() {
  ok "long compiles" "mk long && clean long"
  ok "a long group breaks between inner groups" "[ \"\$(rows long 1)\" = 44,26,18,44,8 ]"
  ok "no page is overfull" "! grep -q 'Overfull .vbox' long.log"
  ok "the header is not left alone" "[ \"\$(rows long 2)\" = 12,4 ]"
}
t_settings() {
  ok "settings compile" "mk settings && clean settings"
  ok "a longtable inside topiclongtable* is split" "grep -qF 'TLT3}{{1,1},{1,1},{}}' settings.aux"
  ok "settings end with their group" "grep -q '^RULES all' settings.log"
  ok "the rule color ends with topiclongtable*" "grep -q '^RULE COLOR RESTORED' settings.log"
}
t_include() {
  ok "include compiles" "mk include && clean include"
  cp part1.aux before; for i in 1 2 3; do tex -jobname=include '\def\ONLY{}\input{include}'; done
  ok "includeonly keeps the data of the other file" "cmp -s before part1.aux && clean include && grep -q 'TLT2' part2.aux"
}
levels() { grep -oE 'TltSetWidths \{TLT[0-9]+\}\{\{[0-9]+' "$1.aux" | grep -oE '[0-9]+$' | paste -sd,; }
t_headings() {
  ok "headings compile" "mk headings && clean headings"
  ok "as many levels are headings as the width needs" "[ \"\$(levels headings)\" = 1,2,0,1,2,2 ]"
  cp headings.aux before; tex headings
  ok "a further run keeps the headings" "cmp -s before headings.aux && clean headings"
  sed -i 's/{.dimexpr.linewidth-3cm}/{3cm}/;s/{.linewidth}/{3cm}/' headings.tex
  ok "headings go back to columns in a narrower table" "mk headings && clean headings && [ \"\$(levels headings)\" = 1,2,0,0,2,0 ]"
}
t_repeat() {
  ok "repeat compiles" "mk repeat && clean repeat && ! grep -q Overfull repeat.log"
  ok "headings repeat on the pages of their group" "[ \"\$(sed -n 's/^REPEATED on page //p' repeat.log | uniq | paste -sd,)\" = 2,4,8,9,10,11,12 ]"
}
t_marks() {
  ok "marks settle in one latexmk call" "mk marks && clean marks"
  ok "marks count for the width" "[ \"\$(levels marks)\" = 2 ]"
}
t_nofiles() { tex nofiles; ok "nofiles writes and asks nothing" "clean nofiles && [ ! -e nofiles.aux ]"; }
t_invalid() { tex invalid; ok "invalid settings are errors" "[ \"\$(grep -c '^!' invalid.log)\" = 4 ]"; }

[ $# -gt 0 ] || set -- pages keep long settings headings repeat marks include nofiles invalid
for t in "$@"; do "t_$t"; if [ -n "$KEEP" ]; then cp -r . "$KEEP"; fi; done
exit $((fails > 0))
