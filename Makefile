.PHONY: all clean bin/main.pdf open

all: bin/main.pdf open

clean:
	rm -rf build/*

bin/main.pdf: main.tex
	latexmk -pdf $<
	mv build/$(@F) $@

open: bin/main.pdf
	open -a Skim $<
