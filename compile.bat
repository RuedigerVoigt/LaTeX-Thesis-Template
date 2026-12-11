:: Windows batch file to compile
:: the document

pdflatex thesis.tex
makeindex thesis
:: note: the following call to biber is without file ending!
biber thesis
:: makeglossaries needs Perl, which Windows lacks by default.
:: makeglossaries-lite does the same without Perl.
makeglossaries-lite thesis
pdflatex thesis.tex
pdflatex thesis.tex

pause
