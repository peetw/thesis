#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced font "NimbusRomNo9L-Regu,22" dl 3

DATA = "../data/long-profiles.csv"

set datafile separator ","

set xlabel "Streamwise distance (km)"
set ylabel "Elevation AOD (m)"
set yrange [18.5:21.5]
set format y "%.1f"

set key Left reverse box lw 0.5 height 0.75 width -3

f(x) = m*x + c
g(x) = n*x + d


##################################################################################################################
# PLOT SURVEY DATA
##################################################################################################################

set output "../images/long-profile-survey.eps"

fit f(x) DATA index 0 u ($2/1000.):3 via m,c
fit g(x) DATA index 0 u ($2/1000.):4 via n,d

plot	DATA index 0 u ($2/1000.):3 w linespoints lt 1 pt 5 t "Thalweg", \
		f(x) w lines lt 0 lc rgb 'grey40' title sprintf("Bed slope 1:%.0f", -1000./m), \
		DATA index 0 u ($2/1000.):4 w lines lt 2 t "Water level", \
		g(x) w lines lt 0 lc rgb 'grey40' title sprintf("WL slope 1:%.0f", -1000./n)


##################################################################################################################
# PLOT MODEL DATA
##################################################################################################################

set output "../images/long-profile-model.eps"

set size 0.75,0.75

fit f(x) DATA index 1 u ($2/1000.):3 via m,c

plot	DATA index 1 u ($2/1000.):3 w linespoints lt 1 pt 5 ps 0.75 t "Thalweg", \
		f(x) w lines lt 0 lc rgb 'grey40' title sprintf("Bed slope 1:%.0f", -1000./m)


##################################################################################################################
# PLOT CALIBRATION DATA
##################################################################################################################

set output "../images/long-profile-calib.eps"

set size 0.9,0.9

$calib << EOD
	11.2805,21.1
	152.685,20.9
	268.426,20.6
	452.128,20.3
	1119.52,19.3
EOD

fit f(x) DATA index 2 u ($2/1000.):3 via m,c
fit g(x) DATA index 2 u ($2/1000.):4 via n,d

plot	DATA index 2 u ($2/1000.):3 w linespoints lt 1 pt 5 ps 0.9 t "Thalweg", \
		f(x) w lines lt 0 lc rgb 'grey40' title sprintf("Bed slope 1:%.0f", -1000./m), \
		DATA index 2 u ($2/1000.):4 w lines lt 2 t "Water level", \
		g(x) w lines lt 0 lc rgb 'grey40' title sprintf("WL slope 1:%.0f", -1000./n), \
		$calib u ($1/1000.):2 w points pt 2 t "WL calibration"

!rm fit.log
