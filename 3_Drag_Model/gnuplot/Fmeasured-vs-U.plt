#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

set xrange[0:6]

set xlabel "Velocity, U (m/s)"
set ylabel "Longitudinal drag force, F_x (N)"

set key autotitle columnhead
set key Left reverse
set key box
set key font ",10"
set key spacing 0.65
set key width -3

######################################################################################################################################
# FOLIATED
######################################################################################################################################

DATA_FILE = "Fmeasured-vs-U_Foliated"
DATA = "../data/".DATA_FILE.".dat"

set output DATA_FILE.".eps"

plot for [i=2:32] DATA u 1:i w linesp


EPS_FILE = DATA_FILE.".eps"
PNG_FILE = "../graphs/".DATA_FILE.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE


######################################################################################################################################
# DEFOLIATED
######################################################################################################################################

DATA_FILE = "Fmeasured-vs-U_Defoliated"
DATA = "../data/".DATA_FILE.".dat"

set output DATA_FILE.".eps"

plot for [i=2:24] DATA u 1:i w linesp


EPS_FILE = DATA_FILE.".eps"
PNG_FILE = "../graphs/".DATA_FILE.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
