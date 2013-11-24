#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed font "NimbusRomNo9L-Regu,22" fontscale 0.4

set output "../images/specimen-Ap.pdf"

DATA = "../data/specimen-Ap.csv"
set datafile separator ","

set xlabel "Specimen" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal A_{p0}} (m^2)" offset 1,0
set xrange [0:24]
set xtics rotate by -45 scale 0.5 font ",18"
set ytics 0.4 scale 0.5
set key left Left reverse box lw 0.5 height 0.25 width -1 samplen 2 noautotitle


######################################################################################################################################
# GET AVERAGE VALUES
######################################################################################################################################

stats DATA every :::0::0 u 2 name "ALNUS" nooutput

stats DATA every :::1::1 u 2 name "POPULUS" nooutput

stats DATA every :::2::2 u 2 name "SALIX" nooutput


##################################################################################################################
# PLOT
##################################################################################################################

xspacing(x) = (x<5 ? x+1 : (x<7 ? x+2 : (x<11 ? x : (x<18 ? x-1 : (x<21 ? x-3 : (x<24 ? x-5 : x-8))))))
mean(x,min,max,val) = (x >= min && x <= max ? val : NaN)

plot	DATA u (xspacing($0)):($0 == 5 || $0 == 14 ? $8 : $2):($0 == 5 || $0 == 14 ? $9 : $3):($0 == 5 || $0 == 14 ? $11 : $5):xtic(1) w yerrorbars pt 7 ps 0.5, \
		mean(x,0.25,5.75,ALNUS_mean) w lines lt 2 lw 2 t "Species avrg.", \
		mean(x,7.25,10.75,POPULUS_mean) w lines lt 2 lw 2, \
		mean(x,11.25,23.75,SALIX_mean) w lines lt 2 lw 2
