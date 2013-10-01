#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced font "NimbusRomNo9L-Regu,22" dl 2

OUT = "../images/chezy-comparison.eps"

set output OUT
set size 0.85,0.85

set xlabel "Re (-)"
set ylabel "{/NimbusRomNo9L-ReguItal C} (m^{1/2}s^{-1})"

set xrange [10**3:10**5]
set yrange [0:50]
set logscale x
set format x "10^{%L}"

set key Left reverse box lw 0.5 height 0.75 width -4


##################################################################################################################
# PLOT
##################################################################################################################

ks = 0.075
c(dp) = -18 * log10(ks / (12.*dp))
c_re(dp,re,ctmp) = -18*log10(ks / (12.*dp) + 5*ctmp / (18.*re))
c_iter(dp,re,ctmp) = (abs(c_re(dp,re,ctmp)-ctmp) < 0.5 ? c_re(dp,re,ctmp) : c_iter(dp,re,c_re(dp,re,ctmp)))

set label 1 "{/NimbusRomNo9L-ReguItal H} = 0.1 m" at 40000,c(0.1)+2 font ",18"
set label 2 "{/NimbusRomNo9L-ReguItal H} = 0.5 m" at 40000,c(0.5)+2 font ",18"

plot	NaN w lines lt 1 t "Without Re effects", \
		for [i=1:5] c(i/10.) w lines lt 1 notitle, \
		NaN w lines lt 2 t "With Re effects", \
		for [i=1:5] c_iter(i/10.,x,c(i/10.)) w lines lt 2 notitle
