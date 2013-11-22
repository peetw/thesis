#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 2.6,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA_FOL = "../data/Cd0-vs-U-Re-fol.csv"
DATA_DEFOL = "../data/Cd0-vs-U-Re-defol.csv"
set datafile separator ","

set xlabel "{/NimbusRomNo9L-ReguItal Re} (-)" offset 0,0.6
set ylabel "{/NimbusRomNo9L-ReguItal C_{d0}} (-)" offset 1,0
set xrange [1E4:1E7]
set yrange [1E-2:1E1]
set logscale xy
set format xy "10^{%L}"
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key Left reverse box lw 0.5 height 0.3 width 0.75 samplen 2 font ",18"

set bmargin 2.75
set style data linespoints
set pointsize 0.5

lab_plot(s) = sprintf('set label 1 "(%s)" at screen 0.23,0.875 font ",18"', s)


##################################################################################################################
# PLOT FOLIATED
##################################################################################################################

set output "../images/Cd0-vs-Re-fol.pdf"
eval lab_plot("a")
set label 2 "S2" at 1E5,5 center font ",18"
set arrow 1 from 7.25E4,3.9 to 3E4,1.85

plot	DATA_FOL index 0:4 u 2:3 lt 1 pt 1 notitle, \
		1/0 w linespoints lt 1 pt 1 t "Alnus", \
		DATA_FOL index 5:7 u 2:3 lt 2 pt 4 notitle, \
		1/0 w linespoints lt 2 pt 4 t "Populus", \
		DATA_FOL index 8::1 u 2:3 lt 3 pt 6 notitle, \
		1/0 w linespoints lt 3 pt 6 t "Salix"


##################################################################################################################
# PLOT DEFOLIATED
##################################################################################################################

set output "../images/Cd0-vs-Re-defol.pdf"
eval lab_plot("b")
unset label 2
unset arrow 1

plot	DATA_DEFOL index "A1" u 2:3 lt 1 pt 1 t "A1", \
		DATA_DEFOL index "P1" u 2:3 lt 2 pt 4 t "P1", \
		DATA_DEFOL index "S1" u 2:3 lt 3 pt 6 t "S1"
