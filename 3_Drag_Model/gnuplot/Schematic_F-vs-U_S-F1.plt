#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

DATA = "../data/S_F1.dat"
NAME = "Schematic_F-vs-U_S1"

set term postscript size 3in,2.7in
set output NAME.".eps"

set xtics format ""
set ytics format ""

set xlabel "Velocity, U (m/s)"
set ylabel "Drag force, F (N)"

set key left Left reverse box spacing 1.5 width -5


######################################################################################################################################
# PLOT
######################################################################################################################################

f(x) = B*x**(2-E)
fit f(x) DATA u 1:2 via B,E

plot DATA u 1:2 w points pt 5 t "Measured drag force", f(x) t "Regression fit: F = f(z_1, z_2, U)"


EPS_FILE = NAME.".eps"
PNG_FILE = "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
!rm fit.log

