#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

DATA= "../data/S_D4.dat"

set term postscript size 3in,2.7in

set xlabel "Velocity, U (m/s)"
set ylabel "Drag force, F (N)"


f(x) = m*x + c


######################################################################################################################################
# PLOT LINEAR ONLY
######################################################################################################################################

NAME= "Linear_Regression_S-D4_Pre"
set output NAME.".eps"

set key left Left reverse box spacing 1.5 width -3


fit f(x) DATA u 1:2 via m,c

plot DATA u 1:2 w points pt 5 t "Measured drag force", f(x) t "Linear regression only"


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
!rm fit.log


######################################################################################################################################
# PLOT LINEAR & QUADRATIC
######################################################################################################################################

NAME = "Linear_Regression_S-D4_Post"
set output NAME.".eps"

Ut= (m - sqrt(m**2 + 4*m*c)) / (2*m)

set table "mx2.txt"
plot [0:Ut] m*x**2
unset table

set table "fx.txt"
plot [Ut:2.5] f(x)
unset table

set xtics add ("U_t" Ut)

set key left Left reverse box spacing 1.5 width -3


plot DATA u 1:2 w points pt 5 t "Measured drag force", "mx2.txt" w lines lt 2 t "Linear and quadratic regression", "fx.txt" w lines lt 2 notitle


EPS_FILE= NAME.".eps"
PNG_FILE= "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
!rm mx2.txt fx.txt
