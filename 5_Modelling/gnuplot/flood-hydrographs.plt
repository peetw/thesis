#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced font "NimbusRomNo9L-Regu,22"

DATA = "../data/flood-hydrographs.dat"
OUT = "../images/flood-hydrographs.eps"

set xrange [0:48]
#set yrange [:]

set xlabel "{/NimbusRomNo9L-ReguItal t} (hrs)"
set ylabel "{/NimbusRomNo9L-ReguItal Q} (m^3s^{-1})"

#set format x ""
#set format y ""

set xtics 6


set key Left reverse box lw 0.5 height 0.75 width 1 autotitle columnheader


##################################################################################################################
# PLOT
##################################################################################################################

set output OUT

plot for[i=0:6] DATA index i u ($1/(60.*60)):2 w lines
