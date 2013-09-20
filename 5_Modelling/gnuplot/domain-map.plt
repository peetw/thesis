#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced size 5.2,2.5 font "NimbusRomNo9L-Regu,22"

XMAX = 886
YMAX = 241

set xlabel "{/NimbusRomNo9L-ReguItal x} (m)"
set ylabel "{/NimbusRomNo9L-ReguItal y} (m)" offset 1,0
set xrange [0:XMAX]
set yrange [0:YMAX]
set xtics add ("%g" XMAX) font ",20"
set ytics add ("%g" YMAX) font ",20"
unset key


##################################################################################################################
# PLOT
##################################################################################################################

set output "../images/domain-map.eps"

set label 1 "Lopen Brook" at 280,125 tc rgb 'grey50' font ",12"

load "north-arrow.plt"
load "bed-elev-contours.plt"
