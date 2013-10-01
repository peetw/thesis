#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced font "NimbusRomNo9L-Regu,22"

DATA = "../data/s1-inundation-area.dat"
OUT = "../images/s1-inundation-area.eps"

set output OUT
set size 0.85,0.85

set xlabel "{/NimbusRomNo9L-ReguItal Q} (yrs)"
set ylabel "{/NimbusRomNo9L-ReguItal A_i} (km^2)" offset 1,0
set xrange [1:500]
set yrange [0:0.1]
set logscale x
set xtic add("%g" 500)

set key left Left reverse box lw 0.5 height 0.75 width 1.5 samplen 2.5

##################################################################################################################
# PLOT
##################################################################################################################

plot	DATA u 1:($2 / 1000.**2) w points pt 1 t "{/NimbusRomNo9L-ReguItal C_{Re}}", \
		DATA u 1:($3 / 1000.**2) w points pt 2 t "{/NimbusRomNo9L-ReguItal C_H}", \
		DATA u 1:($3 / 1000.**2 - 0.0075):4 w labels notitle font ",18"
