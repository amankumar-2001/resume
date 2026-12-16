#!/bin/sh
# Usage: ./build.sh <company|base|all|path/to/resume.tex>
# PDFs go to output/ (override with OUT=dir), LaTeX leftovers to .build/<name>/.
set -e
cd "$(dirname "$0")"
out=${OUT:-output}

build() {
  case $1 in
    base)       src=base/resume.tex; job=main ;;
    abnormal-ai) job=Aman_Kumar_AbnormalAI ;;
    apple)      job=Aman_Kumar_Apple ;;
    cultfit)    job=Aman_Kumar_Cultfit_SDE2 ;;
    gitlab)     job=Aman_Kumar_GitLab ;;
    google)     job=Aman_Kumar_Google ;;
    microsoft)  job=Aman_Kumar_Microsoft ;;
    myntra)     job=Aman_Kumar_Myntra ;;
    nutanix)    job=Aman_Kumar_Nutanix ;;
    rubrik)     job=Aman_Kumar_Rubrik ;;
    stripe)     job=Aman_Kumar_Stripe ;;
    *)          job=Aman_Kumar_$1 ;;
  esac
  [ "$1" = base ] || src=applications/$1/resume.tex
  [ -f "$src" ] || { echo "No such resume: $src" >&2; exit 1; }
  latexmk -pdf -interaction=nonstopmode -halt-on-error \
    -auxdir=".build/$1" -outdir="$out" -jobname="$job" "$src"
}

[ $# -eq 1 ] || { sed -n '2,3p' "$0" >&2; exit 1; }
case $1 in
  all)    build base; for d in applications/*/; do build "$(basename "$d")"; done ;;
  *.tex)  name=$(basename "$(dirname "$1")"); build "$name" ;;
  *)      build "$1" ;;
esac
