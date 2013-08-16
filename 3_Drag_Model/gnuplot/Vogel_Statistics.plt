#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

DATA_FILE = "../data/Vogel_Results.dat"

set xtics rotate by -45

unset grid

set xrange [0:32]
set yrange [-1.2:-0.4]

set xlabel "Specimen"
set ylabel "Vogel exponent, {/Symbol=y} (-)"

set nokey


######################################################################################################################################
# PLOT FOLIATED
######################################################################################################################################

f(x) = mean_y
fit f(x) DATA_FILE u 0:($3*-1) via mean_y

plot DATA_FILE u 0:($3*-1)

min_y = GPVAL_DATA_Y_MIN
max_y = GPVAL_DATA_Y_MAX

g(x) = min_y
h(x) = max_y


set output "Foliated.eps"

plot DATA_FILE u ($3*-1):xtic(1) w points pt 5 notitle, f(x) w lines lt 1 lw 3 t "Average", g(x) w lines lt 2 lw 2 t "Minimum", h(x) w lines lt 2 lw 2 t "Maximum"

!convert -density 200 Foliated.eps -flatten Vogel_statistics_foliated.png


######################################################################################################################################
# PLOT DEFOLIATED
######################################################################################################################################

set output "abc.eps"

f(x) = mean_y
fit f(x) DATA_FILE u 0:($6*-1) via mean_y

plot DATA_FILE u 0:($6*-1)

min_y = GPVAL_DATA_Y_MIN
max_y = GPVAL_DATA_Y_MAX

g(x) = min_y
h(x) = max_y


set output "Defoliated.eps"

plot DATA_FILE u ($6*-1):xtic(1) w points pt 5 notitle, f(x) w lines lt 1 lw 3 t "Average", g(x) w lines lt 2 lw 2 t "Minimum", h(x) w lines lt 2 lw 2 t "Maximum"


!convert -density 200 Defoliated.eps -flatten Vogel_statistics_defoliated.png

!mv *.png ../graphs/
!rm *.eps
!rm fit.log
