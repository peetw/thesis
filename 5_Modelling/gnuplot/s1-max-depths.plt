#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo enhanced size 5.2,2.5 font "NimbusRomNo9L-Regu,22" fontscale 0.4

XMAX = 886
YMAX = 241
DPMIN = 0.01
DPMAX = 2.5

set cblabel "{/NimbusRomNo9L-ReguItal H} (m)" offset -0.5,0
set xrange [0:XMAX]
set yrange [0:YMAX]
set cbrange [0:DPMAX]
set cbtics font ",20" offset -0.5,0

set view map
set lmargin at screen 0.11
set rmargin at screen 0.85
set bmargin at screen 0.17
set tmargin at screen 0.95
set palette defined(0 '#000090', 1 '#000fff', 2 '#0090ff', 3 '#0fffee', 4 '#90ff70', 5 '#ffee00', 6 '#ff7000', 7 '#ee0000', 8 '#7f0000')
unset key

set macro
PLOT = "set multiplot; \
	set xlabel \"{/NimbusRomNo9L-ReguItal x} (m)\" offset 0,1; \
	set ylabel \"{/NimbusRomNo9L-ReguItal y} (m)\" offset -0.5,0; \
	set xtics add (\"%g\" XMAX) font \",20\" offset 0,0.5; \
	set ytics add (\"%g\" YMAX) font \",20\"; \
	set border; \
	splot DATA u 1:2:($3+$4 > DPMIN ? $3+$4 : NaN) w image; \
	unset xlabel; \
	unset ylabel; \
	unset xtics; \
	unset ytics; \
	unset border; \
	load \"north-arrow.plt\"; \
	load \"bed-elev-contours.plt\"; \
	unset multiplot"


##################################################################################################################
# PLOT Q5
##################################################################################################################

set output "../images/s1-max-depth-q5.pdf"
DATA = "../data/s1-max-vals-q5.dat"

@PLOT


##################################################################################################################
# PLOT Q100
##################################################################################################################

set output "../images/s1-max-depth-q100.pdf"
DATA = "../data/s1-max-vals-q100.dat"

@PLOT
