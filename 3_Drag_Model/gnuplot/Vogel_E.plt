#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

set term postscript enhanced

set xtics rotate by -45
set mytics 2

unset grid

set xrange [0:32]
set yrange [-1.2:0]

set xlabel "Specimen"
set ylabel "Vogel exponent, {/Symbol=y} (-)"

set key Left reverse box spacing 1.5


######################################################################################################################################
# PLOT
######################################################################################################################################

OUT="Vogel_E"
set output OUT.".eps"

DATA_FILE="../data/Vogel_Results.dat"



#set label 1 "Alnus" at first 1,-0.1
#set label 2 "Populus" at first 6.5,-0.1
#set label 3 "Salix" at first 13.5,-0.1

#set label 1 "&{sp}Alnus\nspecimens" at first 1,-0.3
#set label 2 "&{s}Populus\nspecimens" at first 7,-0.3
#set label 3 "&{sp}Salix\nspecimens" at first 21,-0.3

set label 1 "Alnus" at first 1.75,-0.3
set label 2 "Populus" at first 7.5,-0.3
set label 3 "Salix" at first 22,-0.3

f(x) = mean_y_fol
fit f(x) DATA_FILE u 0:($3*-1) via mean_y_fol

g(x) = mean_y_defol
fit g(x) DATA_FILE u 0:($6*-1) via mean_y_defol

set parametric
set trange [-2:32]

plot DATA_FILE u ($3*-1):xtic(1) w points pt 6 t "Foliated exponents", t,mean_y_fol w lines lt 2 lw 2 t "Foliated average", DATA_FILE u ($6*-1):xtic(1) w points pt 9 t "Defoliated exponents", t,mean_y_defol w lines lt 6 lw 2 t "Defoliated average", 5.5,t w lines lt 0 notitle, 12.5,t w lines lt 0 notitle


######################################################################################################################################
# POST PROCESSING
######################################################################################################################################

EPS_FILE=OUT.".eps"
PNG_FILE="../graphs/".OUT.".png"
!convert -density 200 @EPS_FILE -flatten @PNG_FILE

!rm fit.log
!rm *.eps
