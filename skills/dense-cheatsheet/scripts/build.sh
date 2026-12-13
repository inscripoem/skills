#!/bin/sh
set -eu
bin=${DENSE_TYPST:-$(command -v typst || true)}
if [ ! -x "$bin" ]; then
  echo "Typst missing. Follow references/setup.md or set DENSE_TYPST to an absolute executable path." >&2
  exit 1
fi
cd "${1:?Pass the folder containing main.typ and sheet.typ}"
mkdir -p output
run_typst() {
  "$bin" "$@" --input "cjk=${DENSE_CJK:-}"
}
run_typst eval 'query(metadata).map(x=>x.value)' --in main.typ > output/metrics.json
cat output/metrics.json
run_typst compile main.typ 'output/page-{p}.png' --ppi 180
run_typst compile main.typ output/sheet.pdf
echo "Built $PWD/output/sheet.pdf"
