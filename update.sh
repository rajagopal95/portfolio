#!/bin/bash
set -e
cd "$(dirname "$0")"
pdflatex -interaction=nonstopmode -halt-on-error -jobname="Rajagopal Resume" resume.tex
rm -f "Rajagopal Resume".{aux,log,out}
git add resume.tex "Rajagopal Resume.pdf" update.sh
git commit -m "${1:-Update resume}"
git push
