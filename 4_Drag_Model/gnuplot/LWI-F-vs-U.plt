#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 2.6,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA = "../data/LWI-F-vs-U.csv"
set datafile separator comma

set xlabel "{/NimbusRomNo9L-ReguItal U} (m s^{-1})" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal F} (N)" offset 1.5,0
set xrange [0:1]
set yrange [0:2]
set xtics 0.25 scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key left Left reverse box lw 0.5 height 0.3 samplen 3 font ",16" #maxrows 4
set pointsize 0.6
set bmargin 3
set style data linespoints


##################################################################################################################
# PLOT PARTIALLY SUBMERGED
##################################################################################################################

set output "../images/LWI-F-vs-U-h12.pdf"
set label 1 "(a)" at screen 0.8,0.875 font ",18"

plot	DATA index 4 u 1:2 lt 1 pt 1 t "Willow (N)", \
		DATA index 2 u 1:2 lt 2 pt 2 t "Willow (A)", \
		DATA index 6 u 1:2 lt 3 pt 4 t "Poplar (N)", \
		DATA index 8 u 1:2 lt 4 pt 6 t "Poplar (A)", \
		DATA index 10 u 1:2 lt 5 pt 8 t "Sedge (A)"


##################################################################################################################
# PLOT FULLY SUBMERGED
##################################################################################################################

set output "../images/LWI-F-vs-U-h25.pdf"
set label 1 "(b)"

plot	DATA index 3 u 1:2 lt 1 pt 1 t "Willow (N)", \
		DATA index 1 u 1:2 lt 2 pt 2 t "Willow (A)", \
		DATA index 5 u 1:2 lt 3 pt 4 t "Poplar (N)", \
		DATA index 7 u 1:2 lt 4 pt 6 t "Poplar (A)", \
		DATA index 9 u 1:2 lt 5 pt 8 t "Sedge (A)"
