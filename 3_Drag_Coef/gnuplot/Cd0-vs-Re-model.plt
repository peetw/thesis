#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 4,3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

set output "../images/Cd0-vs-Re-model.pdf"

DATA = "../data/F-vs-U.csv"
AP_DATA = "../data/specimen-Ap.csv"
set datafile separator ","

set xlabel "Measured, {/NimbusRomNo9L-ReguItal F} (N)" offset 0,0.5
set ylabel "Predicted, {/NimbusRomNo9L-ReguItal F} (N)" offset 1.5,0
set xrange [1:1000]
set yrange [1:1000]
set logscale xy
#set format xy "10^{%L}"
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
set key left Left reverse box lw 0.5 height 0.3 width -0.5 samplen 3 font ",18"

set style data points
set pointsize 0.6

specimen(i) = system(sprintf("awk -F, 'NR == 1 {print $%i}' %s", i, DATA))
Ap(i) = real(system(sprintf("awk -F, '$1 == \"%s\" {print $2}' %s | sed 's/NULL/NaN/'", specimen(i), AP_DATA)))
Re(i,U) = U * sqrt(Ap(i)) / 1.3E-6

Cd_alnus(Re) = (Re <= 9E4 ? 0.994 : 1640 * Re**-0.661)
Cd_populus(Re) = (Re <= 9E4 ? 0.756 : 294 * Re**-0.540)
Cd_salix(Re) = (Re <= 1E4 ? 0.891 : 2004 * Re**-0.671)

F_alnus(i,U) = 0.5 * 1000 * Cd_alnus(Re(i,U)) * Ap(i) * U**2
F_populus(i,U) = 0.5 * 1000 * Cd_populus(Re(i,U)) * Ap(i) * U**2
F_salix(i,U) = 0.5 * 1000 * Cd_salix(Re(i,U)) * Ap(i) * U**2

f(x) = x


##################################################################################################################
# PLOT
##################################################################################################################

plot	for [i=1:21:5] DATA u i+1:(F_alnus(i,column(i))) pt 1 notitle, \
		1/0 w points pt 1 t "Alder", \
		for [i=31:61:5] DATA u i+1:(F_populus(i,column(i))) pt 4 notitle, \
		1/0 w points pt 4 t "Poplar", \
		for [i=66:156:5] DATA u i+1:(F_salix(i,column(i))) pt 6 notitle, \
		1/0 w points pt 6 t "Willow", \
		f(x) w lines lt 2 t "1:1 agreement"
