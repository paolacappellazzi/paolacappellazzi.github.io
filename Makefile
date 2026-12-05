# Rebuild the CV from cv/main.tex and publish it to assets/CV.pdf
.PHONY: cv sync-cv clean-cv

cv:
	cd cv && latexmk main.tex
	cp cv/build/main.pdf assets/CV.pdf

# Pull the CV from an Overleaf download (folder or zip), strip comments, rebuild.
# Usage: make sync-cv            (defaults to ~/Downloads/CV)
#        make sync-cv SRC=~/Downloads/CV.zip
sync-cv:
	./cv/sync.sh $(SRC)

clean-cv:
	cd cv && latexmk -C main.tex
