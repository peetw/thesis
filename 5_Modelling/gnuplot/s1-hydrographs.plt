#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced font "NimbusRomNo9L-Regu,22"

DATA = "../data/s1-hydrographs.dat"

set size 0.6,0.6
set xlabel "{/NimbusRomNo9L-ReguItal t} (hrs)"
set ylabel "{/NimbusRomNo9L-ReguItal Q} (m^{3}s^{-1})" offset 1,0
set xrange [0:48]
set yrange [0:10]
set xtics 6
set key Left reverse box lw 0.5 height 0.75 width -1 samplen 2


##################################################################################################################
# PLOT Q5
##################################################################################################################

set output "../images/s1-hydrograph-q5.eps"

plot	DATA index 0 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 0 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q10
##################################################################################################################

set output "../images/s1-hydrograph-q10.eps"

plot	DATA index 1 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 1 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q25
##################################################################################################################

set output "../images/s1-hydrograph-q25.eps"

plot	DATA index 2 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 2 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q50
##################################################################################################################

set output "../images/s1-hydrograph-q50.eps"

plot	DATA index 3 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 3 u 1:3 w lines lt 2 t "Downstream"


##################################################################################################################
# PLOT Q100
##################################################################################################################

set output "../images/s1-hydrograph-q100.eps"

plot	DATA index 4 u 1:2 w lines lt 1 t "Upstream", \
		DATA index 4 u 1:3 w lines lt 2 t "Downstream"
