#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal pdfcairo monochrome enhanced dashed size 2.6,2.3 font "NimbusRomNo9L-Regu,22" fontscale 0.4

DATA = "../data/F-vs-U.csv"
set datafile separator ","

set xlabel "{/NimbusRomNo9L-ReguItal U} (m s^{-1})" offset 0,0.5
set ylabel "{/NimbusRomNo9L-ReguItal F_{fol}} (%)" offset 1.5,0
set xrange [0:4]
set yrange [0:100]
set xtics 1 scale 0.5 font ",18"
set ytics 20 scale 0.5 font ",18"
set key Left reverse box lw 0.5 height 0.3 width 1.5 samplen 2 font ",18" autotitle columnheader maxrows 4
set pointsize 0.6
set bmargin 3


##################################################################################################################
# PLOT ALNUS
##################################################################################################################

set output "../images/foliage-drag-alnus.pdf"
set label 1 "(a)" at 0.2,90 font ",18"

plot	for [i=4:4:5] DATA u (column(i-3)):i w linesp, \
		for [i=14:24:5] DATA u (column(i-3)):i w linesp


##################################################################################################################
# PLOT POPULUS
##################################################################################################################

set output "../images/foliage-drag-populus.pdf"
set label 1 "(b)" at 0.2,90 font ",18"

plot	for [i=39:49:5] DATA u (column(i-3)):i w linesp, \
		for [i=59:64:5] DATA u (column(i-3)):i w linesp


##################################################################################################################
# PLOT SALIX
##################################################################################################################

set terminal pdfcairo size 4,3
set output "../images/foliage-drag-salix.pdf"
set label 1 "(c)" at 0.12,93 font ",18"

plot	for [i=69:84:5] DATA u (column(i-3)):i w linesp, \
		for [i=94:99:5] DATA u (column(i-3)):i w linesp, \
		for [i=109:114:5] DATA u (column(i-3)):i w linesp, \
		for [i=124:159:5] DATA u (column(i-3)):i w linesp
