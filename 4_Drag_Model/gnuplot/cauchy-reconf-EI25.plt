#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 5,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA_FOL = "../data/cauchy-reconf-EI25-fol.csv"
DATA_DEFOL = "../data/cauchy-reconf-EI25-defol.csv"
set datafile separator comma

set ylabel "{/rtxmi ℛ} (-)" offset 0.5,0
set xrange [1E-2:1E3]
set yrange [1E-2:2]
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set logscale xy
set format xy "10^{%L}"
set key bottom left Left reverse box lw 0.5 height 0.4 width 0.5 samplen 3 font ",18"
set style data points
set pointsize 0.6
set bmargin 3


##################################################################################################################
# PLOT FOL
##################################################################################################################

set output "../images/cauchy-reconf-EI25-fol.pdf"
set multiplot layout 1,2

set xlabel "{/NimbusRomNo9L-ReguItal Ca} (-)" offset 0,0.25
set label 1 "(a)" at 1.75E-2,1.25 font ",18"

plot	DATA_FOL index 0:4 u 1:3 pt 1 t "Alder", \
		DATA_FOL index 5:7 u 1:3 pt 4 t "Poplar", \
		DATA_FOL index 8::1 u 1:3 pt 6 t "Willow"


set xlabel "{/NimbusRomNo9L-ReguItal C͠a} (-)"
set label 1 "(b)"

plot	DATA_FOL index 0:4 u 2:3 pt 1 t "Alder", \
		DATA_FOL index 5:7 u 2:3 pt 4 t "Poplar", \
		DATA_FOL index 8::1 u 2:3 pt 6 t "Willow"

unset multiplot


##################################################################################################################
# PLOT DEFOL
##################################################################################################################

set output "../images/cauchy-reconf-EI25-defol.pdf"
set multiplot layout 1,2
set key width 1

set xlabel "{/NimbusRomNo9L-ReguItal Ca} (-)"
set label 1 "(a)"

plot	DATA_DEFOL index 0 u 1:3 pt 1 t "A1", \
		DATA_DEFOL index 1 u 1:3 pt 4 t "P1", \
		DATA_DEFOL index 2 u 1:3 pt 6 t "S2"


set xlabel "{/NimbusRomNo9L-ReguItal C͠a} (-)"
set label 1 "(b)"

plot	DATA_DEFOL index 0 u 2:3 pt 1 t "A1", \
		DATA_DEFOL index 1 u 2:3 pt 4 t "P1", \
		DATA_DEFOL index 2 u 2:3 pt 6 t "S2"
