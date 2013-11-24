#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 2.6,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA_FOL = "../data/Cd0-vs-U-Re-fol.csv"
DATA_DEFOL = "../data/Cd0-vs-U-Re-defol.csv"
set datafile separator ","

set xlabel "{/NimbusRomNo9L-ReguItal U} (m s^{-1})" offset 0,0.6
set ylabel "{/NimbusRomNo9L-ReguItal C_{d}}_0 (-)" offset 1.5,0
set xrange [0:4]
set yrange [0:1.5]
set xtics 1 scale 0.5 font ",18"
set ytics 0.3 scale 0.5 font ",18"
set key Left reverse box lw 0.5 height 0.3 samplen 3 font ",18"

set bmargin 2.75
set style data linespoints
set pointsize 0.5

lab_plot(s) = sprintf('set label 1 "(%s)" at screen 0.25,0.875 font ",18"', s)


##################################################################################################################
# PLOT FOLIATED
##################################################################################################################

set output "../images/Cd0-vs-U-fol.pdf"
eval lab_plot("a")

plot	DATA_FOL index 0:4 u 1:3 lt 1 pt 1 notitle, \
		1/0 w linespoints lt 1 pt 1 t "Alnus", \
		DATA_FOL index 5:7 u 1:3 lt 2 pt 4 notitle, \
		1/0 w linespoints lt 2 pt 4 t "Populus", \
		DATA_FOL index 8::1 u 1:3 lt 3 pt 6 notitle, \
		1/0 w linespoints lt 3 pt 6 t "Salix"


##################################################################################################################
# PLOT DEFOLIATED
##################################################################################################################

set output "../images/Cd0-vs-U-defol.pdf"
eval lab_plot("b")
set key width 0.75

plot	DATA_DEFOL index "A1" u 1:3 lt 1 pt 1 t "A1", \
		DATA_DEFOL index "P1" u 1:3 lt 2 pt 4 t "P1", \
		DATA_DEFOL index "S1" u 1:3 lt 3 pt 6 t "S1", \
		DATA_DEFOL index "S2" u 1:3 lt 3 pt 8 t "S2"
