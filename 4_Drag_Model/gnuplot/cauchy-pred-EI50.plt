#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 4,3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA_FOL = "../data/cauchy-pred-EI50-fol.csv"
DATA_DEFOL = "../data/cauchy-pred-EI50-defol.csv"
set datafile separator comma

set xlabel "Measured, {/NimbusRomNo9L-ReguItal F} (N)" offset 0,0.5
set ylabel "Predicted, {/NimbusRomNo9L-ReguItal F} (N)" offset 1.5,0
set xrange [1:1000]
set yrange [1:1000]
set logscale xy
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key left Left reverse box lw 0.5 height 0.3 width -0.5 samplen 3 font ",18"
set style data points
set pointsize 0.6

f(x) = x


##################################################################################################################
# FOLIATED
##################################################################################################################

set output "../images/cauchy-pred-EI50-fol.pdf"

plot	DATA_FOL index 0:4 u 1:2 pt 1 t "Alder", \
		DATA_FOL index 5:7 u 1:2 pt 4 t "Poplar", \
		DATA_FOL index 8::1 u 1:2 pt 6 t "Willow", \
		f(x) w lines lt 2 t "1:1 agreement"


##################################################################################################################
# DEFOLIATED
##################################################################################################################

set output "../images/cauchy-pred-EI50-defol.pdf"

plot	DATA_DEFOL index 0 u 1:2 pt 1 t "A1", \
		DATA_DEFOL index 1 u 1:2 pt 4 t "P1", \
		DATA_DEFOL index 2 u 1:2 pt 6 t "S2", \
		f(x) w lines lt 2 t "1:1 agreement"
