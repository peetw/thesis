#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

# Datafiles
FOL_DATA = "../data/~Cd-rigid-vs-Re-fol.csv"
DEFOL_DATA = "../data/~Cd-rigid-vs-Re-defol.csv"

# CSV input
set datafile separator comma

# Plot options
set terminal pdfcairo monochrome enhanced dashed size 2.6,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4
set xlabel "{/NimbusRomNo9L-ReguItal Re} (-)" offset 0,0.6
set ylabel "{/NimbusRomNo9L-ReguItal C@^{*}_{d}} (-)" offset 1,0
set xrange [1E4:1E7]
set yrange [1E-2:1E1]
set logscale xy
set format xy "10^{%L}"
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key Left reverse box lw 0.5 height 0.3 width -1.5 samplen 3 noautotitle font ",16"

set bmargin 2.75
set style data linespoints
set pointsize 0.5


##################################################################################################################
# PLOT FOLIATED
##################################################################################################################

set output "../images/Cd-rigid-vs-Re-fol.pdf"
set label 1 "(a)" at graph 0.05,0.91 font ",18"

plot	FOL_DATA index 0:4 u 1:2 lt 1 pt 1, \
		1/0 w linespoints lt 1 pt 1 t "{/NimbusRomNo9L-ReguItal A. glutinosa}", \
		FOL_DATA index 5:7 u 1:2 lt 2 pt 4, \
		1/0 w linespoints lt 2 pt 4 t "{/NimbusRomNo9L-ReguItal P. nigra}", \
		FOL_DATA index 8::1 u 1:2 lt 3 pt 6, \
		1/0 w linespoints lt 3 pt 6 t "{/NimbusRomNo9L-ReguItal S. alba}"


##################################################################################################################
# PLOT DEFOLIATED
##################################################################################################################

set output "../images/Cd-rigid-vs-Re-defol.pdf"
set key width 1.5
set label 1 "(b)"

plot	DEFOL_DATA index "A1" u 1:2 lt 1 pt 1 t "A1", \
		DEFOL_DATA index "P1" u 1:2 lt 2 pt 4 t "P1", \
		DEFOL_DATA index "S1" u 1:2 lt 3 pt 6 t "S1", \
		DEFOL_DATA index "S2" u 1:2 lt 3 pt 8 t "S2"
