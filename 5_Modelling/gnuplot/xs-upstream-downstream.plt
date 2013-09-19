#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced font "NimbusRomNo9L-Regu,34"

DATA = "../data/xs-upstream-downstream.dat"

set xlabel "{/NimbusRomNo9L-ReguItal x} (m)"
set ylabel "{/NimbusRomNo9L-ReguItal h} (m AOD)"
set ytics 1
set key Left reverse box lw 0.5 height 0.75 width -2


##################################################################################################################
# PLOT UPSTREAM
##################################################################################################################

set output "../images/xs-upstream.eps"
set yrange [20:24]

plot	DATA index 0 u 1:2:3 w filledcurves below lc rgb 'grey' t "Water level", \
		DATA index 0 u 1:2 w lines lt 1 notitle


##################################################################################################################
# PLOT DOWNSTREAM
##################################################################################################################

set output "../images/xs-downstream.eps"
set yrange [18:22]

plot	DATA index 1 u 1:2:3 w filledcurves below lc rgb 'grey' t "Water level", \
		DATA index 1 u 1:2 w lines lt 1 notitle
