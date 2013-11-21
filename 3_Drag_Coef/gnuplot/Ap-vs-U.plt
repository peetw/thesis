#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 4.5,3.5 font "NimbusRomNo9L-Regu,22" fontscale 0.4

set datafile separator ","

set xlabel "{/NimbusRomNo9L-ReguItal U} (m s^{-1})" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal A_{p}} (%)" offset 0.75,0
set xrange [0:2]
set yrange [0:120]
set xtics 0.5 scale 0.5 font ",20"
set ytics 20 scale 0.5 font ",20"
set key Left reverse box lw 0.5 height 0.3 width 0.75 samplen 3

set bmargin 3


##################################################################################################################
# PLOT FRONT FOL
##################################################################################################################

DATA = "../data/Ap-Cd-front-fol.csv"
set output "../images/Ap-vs-U-front-fol.pdf"

plot for [idx in "S1"] DATA index idx u 1:2:3:4 w yerrorlines ps 0.6 t idx


##################################################################################################################
# PLOT REAR FOL
##################################################################################################################

DATA = "../data/Ap-Cd-rear-fol.csv"
set output "../images/Ap-vs-U-rear-fol.pdf"

plot for [idx in "A3 A5 S1 S4 S6 S6B2"] DATA index idx u 1:2:3:4 w yerrorlines ps 0.6 t idx


##################################################################################################################
# PLOT REAR DEFOL
##################################################################################################################

DATA = "../data/Ap-Cd-rear-defol.csv"
set output "../images/Ap-vs-U-rear-defol.pdf"
set xrange [0:3]
set xtics 1

plot for [idx in "A1 A3 P1 S1"] DATA index idx u 1:2:3:4 w linespoints ps 0.6 t idx
