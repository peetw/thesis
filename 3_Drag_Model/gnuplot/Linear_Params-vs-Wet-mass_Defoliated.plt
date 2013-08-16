#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

DATA= "../data/Linear_Params-vs-Wet-mass_Defoliated.dat"

set term postscript size 3in,2.7in

set xrange[0:*]

set xlabel "Wet mass (kg)"

set key Left reverse box spacing 1.5 width -2


f(x) = m*x+c
g(x) = mean

######################################################################################################################################
# PLOT GRADIENT
######################################################################################################################################

NAME= "Linear_Params-vs-Wet-mass_Defoliated_m"

set output NAME.".eps"

set yrange[0:*]
set ylabel "Linear-force gradient, m (N/ms^{-1})"

set key left

fit f(x) DATA u ($4/1000):2 via m,c
SSR= FIT_WSSR

fit g(x) DATA u ($4/1000):2 via mean
SST= FIT_WSSR

Rsquare= 1 - SSR/SST

plot DATA u ($4/1000):2 w points pt 5 notitle, f(x) t sprintf("Lin. regr. (R^2 = %.3f)", Rsquare )


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE; eog @PNG_FILE &
!rm @EPS_FILE
!rm fit.log


######################################################################################################################################
# PLOT INTERCEPT
######################################################################################################################################

NAME= "Linear_Params-vs-Wet-mass_Defoliated_c"

set output NAME.".eps"

set yrange [-25:0]
set ylabel "Linear-force intercept, c (N)"

set key right

fit f(x) DATA u ($4/1000):3 via m,c
SSR= FIT_WSSR

fit g(x) DATA u ($4/1000):3 via mean
SST= FIT_WSSR

Rsquare= 1 - SSR/SST

plot DATA u ($4/1000):3 w points pt 5 notitle, f(x) t sprintf("Lin. regr. (R^2 = %.3f)", Rsquare )


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE; eog @PNG_FILE &
!rm @EPS_FILE
!rm fit.log
