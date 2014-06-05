#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

# Datafiles
FOL_DATA = "../data/~Cd-rigid-Re-model-fol.csv"
DEFOL_DATA = "../data/~Cd-rigid-Re-model-defol.csv"

# CSV input
set datafile separator comma

# Plot options
set terminal pdfcairo monochrome enhanced dashed size 2.6,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4
set xlabel "Measured, {/NimbusRomNo9L-ReguItal F} (N)" offset 0,0.6
set ylabel "Predicted, {/NimbusRomNo9L-ReguItal F} (N)" offset 2.5,0
set xrange [1:1000]
set yrange [1:1000]
set logscale xy
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key bottom Left reverse box lw 0.5 height 0.3 width -1.25 spacing 0.85 samplen 2 noautotitle font ",16"

set bmargin 2.5
set style data points
set pointsize 0.5

# Functions
f(x) = x

##################################################################################################################
# PLOT FOLIATED
##################################################################################################################

set output "../images/Cd-rigid-Re-model-fol.pdf"
set label 1 "(a)" at graph 0.05,0.91 font ",18"

plot	FOL_DATA index 0:4 u 1:2 pt 1, \
		1/0 w points pt 1 t "{/NimbusRomNo9L-ReguItal A. glutinosa}", \
		FOL_DATA index 5:7 u 1:2 pt 4, \
		1/0 w points pt 4 t "{/NimbusRomNo9L-ReguItal P. nigra}", \
		FOL_DATA index 8::1 u 1:2 pt 6, \
		1/0 w points pt 6 t "{/NimbusRomNo9L-ReguItal S. alba}", \
		f(x) w lines lt 2 t "1:1"


##################################################################################################################
# PLOT DEFOLIATED
##################################################################################################################

set output "../images/Cd-rigid-Re-model-defol.pdf"
set key width 1
set label 1 "(b)"

plot	DEFOL_DATA index "A1" u 1:2 pt 1 t "A1", \
		DEFOL_DATA index "P1" u 1:2 pt 4 t "P1", \
		DEFOL_DATA index "S1" u 1:2 pt 6 t "S1", \
		DEFOL_DATA index "S2" u 1:2 pt 8 t "S2", \
		f(x) w lines lt 2 t "1:1"
