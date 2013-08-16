#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

load "~/Documents/PhD/Thesis/common/gnuplot/header.plt"

set xrange[0:6]
set yrange[0:1.4]

set xlabel "Velocity, U (m/s)"
set ylabel "Characteristic drag coefficient, C_dA_p (m^2)"

set key Left reverse box

set style data linespoints

set datafile missing "0"

f(F) = F/(0.5*1000*$1**2)


######################################################################################################################################
# FOLIATED
######################################################################################################################################

DATA_FILE="CdAp-vs-U_Foliated"
DATA="../data/Fmeasured-vs-U_Foliated.dat"

set table

set output "temp.tab"

plot for [i=2:32] DATA u 1:(f(column(i))) title columnhead(i)

unset table


set output DATA_FILE.".eps"

system("grep -v ' u' temp.tab > tab.dat")
DATA="tab.dat"

cmd(x)=sprintf("awk '$1 == \"#\" && $3 == %i {getline;print $4\" \"$5}' %s | sed \"s/\\\"//g\"",x,"temp.tab")

plot for [i=0:30] DATA index i u 1:2 t system(cmd(i))


EPS_FILE = DATA_FILE.".eps"
PNG_FILE = "../graphs/".DATA_FILE.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE


######################################################################################################################################
# DEFOLIATED
######################################################################################################################################

DATA_FILE="CdAp-vs-U_Defoliated"
DATA="../data/Fmeasured-vs-U_Defoliated.dat"

set table

set output "temp.tab"

plot for [i=2:24] DATA u 1:(f(column(i))) title columnhead(i)

unset table


set output DATA_FILE.".eps"

system("grep -v ' u' temp.tab > tab.dat")
DATA="tab.dat"

cmd(x)=sprintf("awk '$1 == \"#\" && $3 == %i {getline;print $4\" \"$5}' %s | sed \"s/\\\"//g\"",x,"temp.tab")

plot for [i=0:22] DATA index i u 1:2 t system(cmd(i))



EPS_FILE = DATA_FILE.".eps"
PNG_FILE = "../graphs/".DATA_FILE.".png"

!convert -density 200 @EPS_FILE -flatten @PNG_FILE
!rm @EPS_FILE temp.tab tab.dat
