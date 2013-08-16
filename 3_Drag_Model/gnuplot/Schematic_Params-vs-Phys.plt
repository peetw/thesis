#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

DATA= "../data/Schematic_Params-vs-Phys.dat"

set term postscript size 3in,2.7in

set xtics format ""
set ytics format ""

set xrange[*:*]

set xlabel "Physical property, x"

set key left Left reverse box spacing 1.5 width -3

f(x) = m*x+c

######################################################################################################################################
# PLOT PARAMETER 1
######################################################################################################################################

NAME= "Schematic_Params-vs-Phys_1"

set output NAME.".eps"

set ylabel "Regression parameter, z_1"


fit f(x) DATA u 3:2 via m,c

plot DATA u 3:2 w points pt 5 t "Parameter z_1 values", f(x) t "Linear regression: z_1 = p_{z_1}x + q_{z_1}"


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
!rm fit.log


######################################################################################################################################
# PLOT PARAMETER 2
######################################################################################################################################

NAME= "Schematic_Params-vs-Phys_2"

set output NAME.".eps"

set xtics 5 format ""

set ylabel "Regression parameter, z_2"


fit f(x) DATA u 4:2 via m,c

plot DATA u 4:2 w points pt 5 t "Parameter z_2 values", f(x) t "Linear regression: z_2 = p_{z_2}x + q_{z_2}"


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
!rm fit.log
