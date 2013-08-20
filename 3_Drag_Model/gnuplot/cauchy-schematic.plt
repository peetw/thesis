#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced size 7cm,5cm font "NimbusRomNo9L-Regu,14" fontfile "/usr/share/texlive/texmf-dist/fonts/type1/public/txfonts/rtxmi.pfb"

set lmargin 4.2

set xrange [0:5]
set yrange [0:2.5]
set xlabel "{/NimbusRomNo9L-ReguItal U} (ms^{-1})" font ",17" offset 0,-0.25
set ylabel "{/NimbusRomNo9L-ReguItal C_d A_p} (m^2)" font ",17" offset -1,0
unset xtics
unset ytics
unset key

set samples 300

##################################################################################################################
# PLOT
##################################################################################################################

set output "../images/cauchy-schematic.eps"

set arrow 1 from 2,2.15 to 1,2.15 lw 0.75
set arrow 2 from 2,2.15 to 3,2.15 lw 0.75
set arrow 3 from 2,2.4 to 2,1.5 lt 2 nohead
set label 1 "{/NimbusRomNo9L-ReguItal C_Y} < 1" at 1.15,2.3
set label 2 "{/NimbusRomNo9L-ReguItal C_Y} > 1" at 2.3,2.3
set label 3 "{/NimbusRomNo9L-ReguItal C_Y} = 1" at 1.7,1.3

f(x) = (x<2 ? 2 : 8.0/x**2)

plot f(x) w lines
