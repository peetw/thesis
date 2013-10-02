#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced size 5,3.5 font "NimbusRomNo9L-Regu,34" fontscale 0.4

DATA = "../data/xs-upstream-downstream.dat"

set xlabel "{/NimbusRomNo9L-ReguItal x} (m)" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal h} (mAOD)"
set xtics scale 0.5
set ytics 1 scale 0.5
set key Left reverse box lw 0.5 height 0.5 width -1


##################################################################################################################
# PLOT UPSTREAM
##################################################################################################################

set output "../images/xs-upstream.pdf"
set yrange [20:24]

plot	DATA index 0 u 1:2:3 w filledcurves below lc rgb 'grey' t "Water level", \
		DATA index 0 u 1:2 w lines lt 1 notitle


##################################################################################################################
# PLOT DOWNSTREAM
##################################################################################################################

set output "../images/xs-downstream.pdf"
set yrange [18:22]

plot	DATA index 1 u 1:2:3 w filledcurves below lc rgb 'grey' t "Water level", \
		DATA index 1 u 1:2 w lines lt 1 notitle
