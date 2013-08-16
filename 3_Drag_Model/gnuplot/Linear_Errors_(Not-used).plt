#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

DATA = "../data/Linear_Errors.dat"

set xtics rotate by -45

set xrange [0:32]

unset grid

set xlabel "Specimen"
set ylabel "Mean error (%)"

set key left Left reverse box spacing 1.5


######################################################################################################################################
# PLOT FOLIATED
######################################################################################################################################

NAME = "Linear_errors_foliated"

set output NAME.".eps"

plot DATA u ($2):xtic(1) w points pt 4 t "Classical formula", DATA u ($3):xtic(1) w points pt 6 t "Wet mass relation", DATA u ($4):xtic(1) w points pt 8 t "Volume relation"


EPS_FILE = NAME.".eps"
PNG_FILE = "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE


######################################################################################################################################
# PLOT DEFOLIATED
######################################################################################################################################

NAME = "Linear_errors_defoliated"

set output NAME.".eps"

plot DATA u ($5):xtic(1) w points pt 4 t "Classical formula", DATA u ($6):xtic(1) w points pt 6 t "Wet mass relation", DATA u ($7):xtic(1) w points pt 8 t "Volume relation"


EPS_FILE = NAME.".eps"
PNG_FILE = "../graphs/".NAME.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE
