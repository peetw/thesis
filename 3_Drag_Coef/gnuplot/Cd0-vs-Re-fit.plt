#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 4,3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

set output "../images/Cd0-vs-Re-fit.pdf"

DATA = "../data/Cd0-vs-U-Re-fol.csv"
set datafile separator ","

set xlabel "{/NimbusRomNo9L-ReguItal Re} (-)" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal C_{d0}} (-)" offset 0.5,0
set xrange [1E4:1E7]
set yrange [1E-2:1E1]
set logscale xy
set format xy "10^{%L}"
set xtics scale 0.5 font ",18"
set ytics scale 0.5 font ",18"
#set key Left reverse box lw 0.5 height 0.5 width -3 samplen 3 font ",16"
set key Left reverse box lw 0.5 height 0.3 samplen 3 font ",18"

set style data linespoints
set pointsize 0.6

g(x) = mean

##################################################################################################################
# POWER REGR
##################################################################################################################

f_pow(x) = K_pow * x**b_pow

K_pow = 1000
b_pow = -0.75
fit f_pow(x) DATA index 8::1 u 2:3 via K_pow,b_pow
SSR = FIT_WSSR

mean = 1
fit g(x) DATA index 8::1 u 2:3 via mean
SST = FIT_WSSR

RSQ_pow = 1 - SSR/SST


##################################################################################################################
# LOG REGR
##################################################################################################################

f_log(x) = K_log * log(x) + b_log

K_log = -0.25
b_log = 5
fit f_log(x) DATA index 8::1 u 2:3 via K_log,b_log
SSR = FIT_WSSR

mean = 1
fit g(x) DATA index 8::1 u 2:3 via mean
SST = FIT_WSSR

RSQ_log = 1 - SSR/SST


##################################################################################################################
# EXP REGR
##################################################################################################################

f_exp(x) = K_exp * exp(b_exp*x)

K_exp = 0.75
b_exp = -1.5E-6
fit f_exp(x) DATA index 8::1 u 2:3 via K_exp,b_exp
SSR = FIT_WSSR

mean = 1
fit g(x) DATA index 8::1 u 2:3 via mean
SST = FIT_WSSR

RSQ_exp = 1 - SSR/SST


##################################################################################################################
# PLOT
##################################################################################################################

#plot	DATA index 8::1 u 2:3 lt 3 pt 6 notitle, \
		#f_pow(x) w lines lt 1 lw 2 t sprintf("%.0f x^{%.2f}\t\t(R^2 = %.2f)", K_pow, b_pow, RSQ_pow), \
		#f_log(x) w lines lt 2 lw 2 t sprintf("%.2f ln(x) + %.2f\t(R^2 = %.2f)", K_log, b_log, RSQ_log), \
		#f_exp(x) w lines lt 4 lw 2 t sprintf("%.2f exp(%.2ex) (R^2 = %.2f)", K_exp, b_exp, RSQ_exp)

plot	DATA index 8::1 u 2:3 lt 3 pt 6 notitle, \
		f_pow(x) w lines lt 1 lw 2 t sprintf("Power\t\t(R^2 = %.2f)", RSQ_pow), \
		f_log(x) w lines lt 2 lw 2 t sprintf("Logarithmic\t(R^2 = %.2f)", RSQ_log), \
		f_exp(x) w lines lt 4 lw 2 t sprintf("Exponential\t(R^2 = %.2f)", RSQ_exp)

!rm fit.log
