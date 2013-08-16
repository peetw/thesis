#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

DATA= "../data/Linear_Params-vs-Wet-mass_Foliated.dat"

set term postscript size 3in,2.7in

set xrange[0:*]

set xlabel "Wet mass (kg)"

set key right Left reverse box spacing 1.5 width -2


f(x) = m*x+c


######################################################################################################################################
# PLOT GRADIENT
######################################################################################################################################

NAME= "Linear_Params-vs-Wet-mass_Foliated_m"

set output NAME.".eps"

set yrange[0:*]
set ylabel "Linear-force gradient, m (N/ms^{-1})"


fit f(x) DATA u ($4/1000):2 via m,c

plot DATA u ($4/1000):2 w points pt 5 notitle, f(x) t "Linear regression"


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
!rm fit.log


######################################################################################################################################
# PLOT INTERCEPT
######################################################################################################################################

NAME= "Linear_Params-vs-Wet-mass_Foliated_c"

set output NAME.".eps"

set yrange [-25:0]
set ylabel "Linear-force intercept, c (N)"


fit f(x) DATA u ($4/1000):3 via m,c

plot DATA u ($4/1000):3 w points pt 5 notitle, f(x) t "Linear regression"


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
!rm fit.log
