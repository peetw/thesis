#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced size 3,2 font "NimbusRomNo9L-Regu,22" fontscale 0.4

set output "../images/cauchy-schematic.pdf"

set xrange [0:5]
set yrange [0:2.5]
set xlabel "{/NimbusRomNo9L-ReguItal U} (ms^{-1})" offset 0,0.25
set ylabel "{/NimbusRomNo9L-ReguItal C_d A_p} (m^2)"
unset xtics
unset ytics
unset key

set samples 300

##################################################################################################################
# PLOT
##################################################################################################################

set arrow 1 from 2,2.15 to 1,2.15 lw 0.75 size 0.25,10
set arrow 2 from 2,2.15 to 3,2.15 lw 0.75 size 0.25,10
set arrow 3 from 2,2.4 to 2,1.5 lt 2 nohead
set label 1 "{/NimbusRomNo9L-ReguItal C_Y} < 1" at 1.15,2.35 font ",18"
set label 2 "{/NimbusRomNo9L-ReguItal C_Y} > 1" at 2.25,2.35 font ",18"
set label 3 "{/NimbusRomNo9L-ReguItal C_Y} = 1" at 1.6,1.2 font ",18"

f(x) = (x<2 ? 2 : 8.0/x**2)

plot f(x) w lines
