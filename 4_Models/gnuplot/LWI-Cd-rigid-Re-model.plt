#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

# Datafiles
DATA = "../data/~LWI-Cd-rigid-Re-model.csv"

# CSV input
set datafile separator comma

# Plot options
set terminal pdfcairo monochrome enhanced dashed size 2.6,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4
set xlabel "Measured, {/NimbusRomNo9L-ReguItal F} (N)" offset 0,0.6
set ylabel "Predicted, {/NimbusRomNo9L-ReguItal F} (N)" offset 2.5,0
set xrange [0.1:10]
set yrange [0.1:10]
set logscale xy
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key bottom Left reverse box lw 0.5 height 0.3 width 1 samplen 3 font ",16"

set bmargin 2.5
set style data points
set pointsize 0.5

# Functions
f(x) = x

##################################################################################################################
# PLOT PARTIALLY SUBMERGED
##################################################################################################################

set output "../images/LWI-Cd-rigid-Re-model-h12.pdf"
set label 1 "(a)" at graph 0.05,0.91 font ",18"

plot	DATA index "WN_h12" u 1:2 pt 1 t "WN", \
		DATA index "PN_h12" u 1:2 pt 4 t "PN", \
		DATA index "PA_h12" u 1:2 pt 6 t "PA", \
		f(x) w lines lt 2 t "1:1"


##################################################################################################################
# PLOT FULLY SUBMERGED
##################################################################################################################

set output "../images/LWI-Cd-rigid-Re-model-h25.pdf"
set label 1 "(b)"

plot	DATA index "WN_h25" u 1:2 pt 1 t "WN", \
		DATA index "PN_h25" u 1:2 pt 4 t "PN", \
		DATA index "PA_h25" u 1:2 pt 6 t "PA", \
		f(x) w lines lt 2 t "1:1"
