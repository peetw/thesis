#!/usr/bin/env gnuplot

######################################################################################################################################
# SETTINGS
######################################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 5,7.25 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA = "../data/F-vs-U.csv"
DATA_LWI = "../data/LWI-F-vs-U.csv"
set datafile separator ","

set macro

RESET = 'set xlabel "{/NimbusRomNo9L-ReguItal U} (m s^{-1})"; \
	set ylabel "{/NimbusRomNo9L-ReguItal F} / {/NimbusRomNo9L-ReguItal U}^2  (N / m^{2}s^{-2})"; \
	set xrange [0.1:10]; \
	set yrange [1:1000]; \
	set xtics scale 0.85; \
	set ytics scale 0.85; \
	set logscale xy; \
	set border; \
	set multiplot; \
	unset key; \
	unset label'

SET_FOL = 'set origin 0,0.45; \
	set size 1,0.45; \
	set label 1 "(a)" at screen 0.16,0.86'

SET_DEFOL = 'set origin 0,0; \
	set label 1 "(b)" at screen 0.16,0.41'

SET_KEY = 'set origin 0,0.9; \
	set key horizontal Left reverse box lw 0.5 height 0.75 width 1 font ",18"; \
	unset xlabel; \
	unset ylabel; \
	unset xtics; \
	unset ytics; \
	unset border; \
	unset label 1'

LT_LINEAR = 1
LW_LINEAR = 4

set linetype 1 pt 1
set linetype 2 pt 2
set linetype 3 pt 3
set linetype 4 pt 4
set linetype 5 pt 6
set linetype 6 pt 8
set linetype 7 pt 10
set linetype 8 pt 12

set pointsize 0.8

lab_plot(x,y) = sprintf('set label "{/NimbusRomNo9L-ReguItal F} ∝ {/NimbusRomNo9L-ReguItal U}" at screen %f,%f font ",18"', x, y)


######################################################################################################################################
# ALNUS
######################################################################################################################################

set output "../images/specific-drag-alnus.pdf"
@RESET

# Foliated
@SET_FOL
f(x) = (x < 0.4 || x > 1.9 ? 1/0 : 200/x)

plot	for [i=1:21:5] DATA u i:(column(i+1)/column(i)**2) w linesp, \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR

# Defoliated
@SET_DEFOL
f(x) = (x < 0.8 || x > 2.9 ? 1/0 : 90/x)
style(n) = (n+4)/5

plot	for [i=1:1] DATA u i:(column(i+2)/column(i)**2) w linesp lt style(i), \
		for [i=11:21:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt style(i), \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR

# Key
@SET_KEY
set size 0.925,0.1
eval lab_plot(0.535,0.825)
eval lab_plot(0.63,0.31)

plot 	for [i=1:21:5] DATA u i:(NaN) w linesp t columnhead(i)

unset multiplot


######################################################################################################################################
# POPULUS
######################################################################################################################################

set output "../images/specific-drag-populus.pdf"
@RESET

# Foliated
@SET_FOL
f(x) = (x < 0.6 || x > 2.7 ? 1/0 : 170/x)
style(n) = (n-21)/5

plot	for [i=31:61:5] DATA u i:(column(i+1)/column(i)**2) w linesp lt style(i), \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR


# Defoliated
@SET_DEFOL
f(x) = (x < 1.0 || x > 2.8 ? 1/0 : 90/x)
style(n) = (n-21)/5

plot	for [i=26:26:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt style(i), \
		for [i=36:46:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt style(i), \
		for [i=56:61:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt style(i), \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR

# Key
@SET_KEY
set size 0.91,0.1
eval lab_plot(0.6,0.8)
eval lab_plot(0.65,0.305)

plot	for [i=26:61:5] DATA u i:(NaN) w linesp t columnhead(i)

unset multiplot


######################################################################################################################################
# SALIX
######################################################################################################################################

set output "../images/specific-drag-salix.pdf"
@RESET

# Foliated
@SET_FOL
f(x) = (x < 0.6 || x > 4 ? 1/0 : 275/x)
lines(n) = (n < 9 ? 1 : (n < 17 ? 3 : 0))
points(n) = (n < 5 ? n : (n < 9 ? n*2-4 : (n < 13 ? n-8 : (n < 17 ? (n-8)*2-4 : n-16))))

plot	for [i=66:156:5] DATA u i:(column(i+1)/column(i)**2) w linesp lt lines((i-61)/5) pt points((i-61)/5), \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR


# Defoliated
@SET_DEFOL
f(x) = (x < 0.8 || x > 6 ? 1/0 : 275/x)
lines(n) = (n < 7 ? 1 : (n < 14 ? 3 : 0))
points(n) = (n < 5 ? n : (n < 7 ? (n-1)*2 : (n < 8 ? 1 : (n < 14 ? (n-7)*2 : n-13))))

plot	for [i=66:81:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt lines((i-61)/5) pt points((i-61)/5), \
		for [i=91:96:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt lines((i-66)/5) pt points((i-66)/5), \
		for [i=106:111:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt lines((i-71)/5) pt points((i-71)/5), \
		for [i=121:156:5] DATA u i:(column(i+2)/column(i)**2) w linesp lt lines((i-76)/5) pt points((i-76)/5), \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR

# Key
@SET_KEY
set origin 0,0.92
set size 1,0.1
eval lab_plot(0.63,0.82)
eval lab_plot(0.7,0.35)

lines(n) = (n < 9 ? 1 : (n < 17 ? 3 : 0))
points(n) = (n < 5 ? n : (n < 9 ? n*2-4 : (n < 13 ? n-8 : (n < 17 ? (n-8)*2-4 : n-16))))

plot	for [i=66:156:5] DATA u i:(NaN) w linesp lt lines((i-61)/5) pt points((i-61)/5) t columnhead(i)

unset multiplot


######################################################################################################################################
# LWI
######################################################################################################################################

set output "../images/specific-drag-LWI.pdf"
@RESET

# Foliated
@SET_FOL
f(x) = (x < 0.4 || x > 1.2 ? 1/0 : 4/x)

plot	DATA_LWI u 1:($2/$1**2) w linespoints lt 1 pt 1, \
		DATA_LWI u 5:($6/$5**2) w linespoints lt 3 pt 4, \
		DATA_LWI u 9:($10/$9**2) w linespoints lt 4 pt 6, \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR

# Defoliated
@SET_DEFOL
f(x) = (x < 0.25 || x > 1.2 ? 1/0 : 4/x)

plot	DATA_LWI u 3:($4/$3**2) w linespoints lt 1 pt 1, \
		DATA_LWI u 7:($8/$7**2) w linespoints lt 3 pt 4, \
		DATA_LWI u 11:($12/$11**2) w linespoints lt 4 pt 6, \
		f(x) w lines lt LT_LINEAR lw LW_LINEAR

# Key
@SET_KEY
set size 0.8,0.1
eval lab_plot(0.5,0.65)
eval lab_plot(0.45,0.22)

plot	DATA_LWI u 1:(NaN) w linespoints lt 1 pt 1 t "WN", \
		DATA_LWI u 5:(NaN) w linespoints lt 3 pt 4 t "PN", \
		DATA_LWI u 9:(NaN) w linespoints lt 4 pt 6 t "PA"

unset multiplot
