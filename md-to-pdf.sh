#!/usr/bin/env bash
# Convert markdown file(s) to PDF. Output lands in the directory
# the command is called from, regardless of where the .md file lives.
#
# Uses pandoc if installed (best output); otherwise falls back to
# python-markdown + LibreOffice headless, which are already on this system.
set -euo pipefail

if [[ $# -eq 0 ]]; then
    echo "usage: md2pdf <file.md> [more.md ...]" >&2
    exit 1
fi

convert_fallback() {
    local src=$1 out=$2
    local tmp
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' RETURN

    {
        printf '<!DOCTYPE html><html><head><meta charset="utf-8"><style>\n'
        printf 'body{font-family:sans-serif;line-height:1.5;margin:2.5cm}\n'
        printf 'code,pre{font-family:monospace;background:#f4f4f4}\n'
        printf 'pre{padding:8px}\n'
        printf 'table{border-collapse:collapse}td,th{border:1px solid #999;padding:4px 8px}\n'
        printf '</style></head><body>\n'
        python -m markdown -x extra -x fenced_code -x tables "$src"
        printf '</body></html>\n'
    } > "$tmp/doc.html"

    soffice --headless --convert-to pdf --outdir "$tmp" "$tmp/doc.html" >/dev/null
    mv "$tmp/doc.pdf" "$out"
}

for src in "$@"; do
    if [[ ! -f "$src" ]]; then
        echo "skipping: '$src' not found" >&2
        continue
    fi
    out="$PWD/$(basename "${src%.*}").pdf"

    if command -v pandoc >/dev/null 2>&1; then
        pandoc "$src" --pdf-engine=xelatex -V geometry:margin=2.5cm -o "$out"
    else
        convert_fallback "$src" "$out"
    fi
    echo "created: $out"
done
