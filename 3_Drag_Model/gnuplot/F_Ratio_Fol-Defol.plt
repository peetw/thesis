#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

set xrange[0:3]
#set yrange[100:*]

set xlabel "Velocity, U (m/s)"
set ylabel "Ratio of foliated to defoliated drag force"

set key box
set key Left reverse
set key spacing 0.95

set style data linespoints

set macro

######################################################################################################################################
# PLOT TO TABLE
######################################################################################################################################

DATA_FILE = "F_Ratio_Fol-Defol"
DATA = "../data/".DATA_FILE.".dat"

set table

set output "temp.tab"

f(x,y) = (x / y) #* 100

plot for [i=2:24] DATA u 1:(f(column(i),column(i+24))) t columnhead(i)

unset table


######################################################################################################################################
# PLOT FROM TABLE
######################################################################################################################################

set output DATA_FILE.".eps"

DATA = "temp.tab"

set datafile missing "0"

cmd(x)=sprintf("awk '$1 == \"#\" && $3 == %i {getline;print $4\" \"$5}' %s | sed \"s/\\\"//g\"",x,"temp.tab")

plot for [i=0:22] DATA index i u 1:2 t system(cmd(i))


######################################################################################################################################
# POST PROCESSING
######################################################################################################################################

EPS_FILE = DATA_FILE.".eps"
PNG_FILE = "../graphs/".DATA_FILE.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE @DATA
