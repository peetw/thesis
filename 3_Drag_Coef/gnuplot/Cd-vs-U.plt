#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 3.6,2.5 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA = "../data/Ap-Cd-front-fol.csv"
DATA_DEFOL = "../data/Cd0-vs-U-Re-defol.csv"
set datafile separator ","

set xlabel "{/NimbusRomNo9L-ReguItal U} (m s^{-1})" offset 0,0.6
set ylabel "{/NimbusRomNo9L-ReguItal C_{d}} (-)" offset 1.25,0
set xrange [0:3]
set yrange [0:1.5]
set xtics 1 scale 0.5 font ",18"
set ytics 0.3 scale 0.5 font ",18"
set key Left reverse box lw 0.5 height 0.3 width 1.5 samplen 3 font ",18"
set bmargin 2.75

set style increment user
set style line 1 lt 2 pt 1
set style line 2 lt 3 pt 2
set style line 3 lt 4 pt 3
set style line 4 lt 5 pt 4
set style line 5 lt 2 pt 6
set style line 6 lt 3 pt 8
set pointsize 0.6


##################################################################################################################
# PLOT FRONT FOL
##################################################################################################################

DATA = "../data/Ap-Cd-front-fol.csv"
set output "../images/Cd-vs-U-front-fol.pdf"

plot for [idx in "S1"] DATA index idx u 1:8:9:10 w yerrorlines t idx


##################################################################################################################
# PLOT REAR FOL
##################################################################################################################

DATA = "../data/Ap-Cd-rear-fol.csv"
set output "../images/Cd-vs-U-rear-fol.pdf"

plot for [idx in "A3 A5 S1 S4 S6"] DATA index idx u 1:8:9:10 w yerrorlines t idx


##################################################################################################################
# PLOT REAR DEFOL
##################################################################################################################

DATA = "../data/Ap-Cd-rear-defol.csv"
set output "../images/Cd-vs-U-rear-defol.pdf"

plot for [idx in "A1 P1 S1 S2"] DATA index idx u 1:8 w linespoints t idx
