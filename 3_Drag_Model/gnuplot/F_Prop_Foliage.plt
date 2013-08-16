#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

set xrange[0:3]
set yrange[0:100]

set xlabel "Velocity, U (m/s)"
set ylabel "Drag force due to foliage (%)"

#set key autotitle columnhead
set key box
set key Left reverse horizontal width 10 # spacing 1
#set key Left reverse vertical font ",10" height 5

set style data linespoints

set macro

OUTPUT="F_Prop_Foliage"

######################################################################################################################################
# PLOT TO TABLE
######################################################################################################################################

DATA="../data/F_Ratio_Fol-Defol.dat"

set table

set output "temp.tab"

f(x,y) = (x - y) / x * 100

plot for [i=2:24] DATA u 1:(f(column(i),column(i+24))) t columnhead(i)

unset table


######################################################################################################################################
# PLOT FROM TABLE
######################################################################################################################################

set output OUTPUT.".eps"

DATA="temp.tab"

set datafile missing "0"

cmd(x)=sprintf("awk '$1 == \"#\" && $3 == %i {getline;print $4\" \"$5}' %s | sed \"s/\\\"//g\"",x,"temp.tab")

plot for [i=0:22] DATA index i u 1:2 t system(cmd(i))


######################################################################################################################################
# POST PROCESSING
######################################################################################################################################

EPS_FILE=OUTPUT.".eps"
PNG_FILE="../graphs/".OUTPUT.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE; eog @PNG_FILE &
!rm @EPS_FILE @DATA
