#!/bin/bash

# Linux Bash script to compile
# the document.

pdflatex thesis.tex
makeindex thesis
# note: the following call to biber is without file ending!
biber thesis
# makeglossaries needs Perl, makeglossaries-lite does the
# same without it. compile.bat uses it, too.
makeglossaries-lite thesis
pdflatex thesis.tex
pdflatex thesis.tex

