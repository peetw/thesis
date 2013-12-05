#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 3.6,2.5 font "NimbusRomNo9L-Regu,22" fontscale 0.4

set output "../images/cauchy-regr.pdf"

DATA = "../data/F-vs-U.csv"
set datafile separator comma

set xlabel "{/NimbusRomNo9L-ReguItal U} (m s^{-1})" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal F} (N)" offset 1.5,0
set xrange [0:1.5]
set yrange [0:150]
set xtics 0.5 scale 0.5 font ",18"
set ytics 30 scale 0.5 font ",18"
set key left Left reverse box lw 0.5 height 0.4 width 0.5 samplen 3 font ",18"
set bmargin 2.75
set pointsize 0.7

RHO = 1000
CD = 0.79
AP = 0.6544
HEIGHT = 3.24
WIDTH = 1.254
EI_25 = 258
b = -0.825
max(x,y) = (x > y ? x : y)
cauchy(U) = max(1, (RHO * U**2 * AP * HEIGHT * WIDTH) / EI_25)
f(U) = 0.5 * RHO * CD * AP * cauchy(U)**(b/2) * U**2


##################################################################################################################
# PLOT
##################################################################################################################

set arrow 1 from 0.2,50 to 0.3,30
set label 1 "{/NimbusRomNo9L-ReguItal U_t}" at 0.16,60 center font ",18"

plot	DATA u 146:147 w points pt 1 notitle, \
		f(x) w lines lt 1 t "R^2 = 0.999"
