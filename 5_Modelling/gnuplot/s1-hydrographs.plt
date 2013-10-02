#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 3,2 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA = "../data/s1-hydrographs.dat"

set xlabel "{/NimbusRomNo9L-ReguItal t} (hrs)"
set ylabel "{/NimbusRomNo9L-ReguItal Q} (m^{3}s^{-1})" offset 1,0
set xrange [0:48]
set yrange [0:10]
set xtics 6 scale 0.5
set ytics scale 0.5
set key Left reverse box lw 0.5 width 1 samplen 2


##################################################################################################################
# PLOT Q5
##################################################################################################################

set output "../images/s1-hydrograph-q5.pdf"

plot	DATA index 0 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 0 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q10
##################################################################################################################

set output "../images/s1-hydrograph-q10.pdf"

plot	DATA index 1 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 1 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q25
##################################################################################################################

set output "../images/s1-hydrograph-q25.pdf"

plot	DATA index 2 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 2 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q50
##################################################################################################################

set output "../images/s1-hydrograph-q50.pdf"

plot	DATA index 3 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 3 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q100
##################################################################################################################

set output "../images/s1-hydrograph-q100.pdf"

plot	DATA index 4 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 4 u 1:3 w lines lt 2 t "Downstream"
