#!/usr/bin/env bash
# Build a print PDF for an INTL-I 522 guide, styled to match the course site.
# Usage: ./build-print-pdf.sh guides/<name>.qmd _print/<OUTPUT>.pdf
# Requires: pandoc, python3 with playwright, fonts-open-sans, fonts-liberation.
set -euo pipefail
SRC="${1:?source .qmd}"; OUT="${2:?output .pdf}"
DIR="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

python3 - "$SRC" "$TMP" <<'PY'
import re, sys, pathlib
src, tmp = pathlib.Path(sys.argv[1]).read_text(), pathlib.Path(sys.argv[2])
m = re.match(r'^---\n(.*?)\n---\n', src, re.S)
meta, body = m.group(1), src[m.end():]
title = re.search(r'title:\s*"(.*?)"', meta).group(1)
body = re.sub(r'\[([^\]]+)\]\(\.\./[^)]+\)', r'\1', body)   # site links -> plain text
(tmp/'body.md').write_text(body); (tmp/'title.txt').write_text(title)
PY

pandoc "$TMP/body.md" -f markdown -t html5 --wrap=none -o "$TMP/body.html"

python3 - "$TMP" "$DIR/_print/print.css" <<'PY'
import sys, pathlib
tmp, css = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]).read_text()
title = (tmp/'title.txt').read_text().strip()
body  = (tmp/'body.html').read_text()
(tmp/'print.html').write_text(f"""<!doctype html><html lang="en"><head><meta charset="utf-8">
<title>{title}</title><style>{css}</style></head><body>
<div class="title-block"><h1>{title}</h1>
<p class="subtitle">INTL-I 522 Global Development &middot; Prof. Sarah Bauerle Danzman &middot; Fall 2026</p></div>
{body}</body></html>""")
PY

python3 - "$TMP/print.html" "$OUT" <<'PY'
import sys, pathlib
from playwright.sync_api import sync_playwright
FOOT = """<div style="width:100%; font-family:'Open Sans',Arial,sans-serif; font-size:7.5pt;
 color:#393939; padding:0 0.85in; display:flex; justify-content:space-between;">
 <span>INTL-I 522 &middot; Fall 2026</span><span class="pageNumber"></span></div>"""
with sync_playwright() as p:
    b = p.chromium.launch(); pg = b.new_page()
    pg.goto(pathlib.Path(sys.argv[1]).resolve().as_uri(), wait_until="networkidle")
    pg.pdf(path=sys.argv[2], format="Letter", print_background=True,
           display_header_footer=True, header_template="<div style='display:none'></div>",
           footer_template=FOOT,
           margin={"top":"0.85in","bottom":"0.75in","left":"0.85in","right":"0.85in"})
    b.close()
PY
echo "wrote $OUT"
