#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 4,3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

set output "../images/Cd0-vs-Re-fit.pdf"

DATA = "../data/Cd0-vs-U-Re-fol.csv"
set datafile separator ","

set xlabel "{/NimbusRomNo9L-ReguItal Re} (-)" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal C@^{*}_{d}} (-)" offset 0.5,0
set xrange [1E4:1E7]
set yrange [1E-2:1E1]
set logscale xy
set format xy "10^{%L}"
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key Left reverse box lw 0.5 height 0.5 width 0.25 samplen 3 font ",18"

set style data linespoints
set pointsize 0.6

f(x) = (x <= Re_t ? C : K * x**p)
Re_t = 1E5
C = 0.891
K = 2004
p = -0.671
Rsq = 0.819


##################################################################################################################
# PLOT
##################################################################################################################

plot	DATA index 8::1 u 2:3 lt 3 pt 6 notitle, \
		f(x) w lines lt 1 lw 1.5 t sprintf("{/NimbusRomNo9L-ReguItal R}^2 = %.3f", Rsq)
