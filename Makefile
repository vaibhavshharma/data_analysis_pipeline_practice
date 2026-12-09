# Makefile
# Runs the word count analysis of 4 novels and renders the report.
# Replaces runall.sh: only the steps whose inputs changed are rerun.
#
# usage:
#   make all     # run the whole pipeline
#   make clean   # delete everything the pipeline makes

.PHONY : all clean

all : report/count_report.html

# count the words in each book
results/isles.dat : data/isles.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/isles.txt --output_file=results/isles.dat

results/abyss.dat : data/abyss.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/abyss.txt --output_file=results/abyss.dat

results/last.dat : data/last.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/last.txt --output_file=results/last.dat

results/sierra.dat : data/sierra.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/sierra.txt --output_file=results/sierra.dat

# plot the 10 most frequent words in each book
results/figure/isles.png : results/isles.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/isles.dat --output_file=results/figure/isles.png

results/figure/abyss.png : results/abyss.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/abyss.dat --output_file=results/figure/abyss.png

results/figure/last.png : results/last.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/last.dat --output_file=results/figure/last.png

results/figure/sierra.png : results/sierra.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/sierra.dat --output_file=results/figure/sierra.png

# render the report from the four figures
report/count_report.html : report/count_report.qmd \
results/figure/isles.png \
results/figure/abyss.png \
results/figure/last.png \
results/figure/sierra.png
	quarto render report/count_report.qmd

# delete everything the pipeline makes (keeps the template's README.md files)
clean :
	rm -f results/isles.dat results/abyss.dat results/last.dat results/sierra.dat
	rm -f results/figure/isles.png results/figure/abyss.png \
		results/figure/last.png results/figure/sierra.png
	rm -f report/count_report.html
	rm -rf report/count_report_files
