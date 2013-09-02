#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

set terminal postscript eps enhanced size 18cm,8cm font "NimbusRomNo9L-Regu,20" fontfile "/usr/share/texlive/texmf-dist/fonts/type1/public/txfonts/rtxmi.pfb"

DATA = "../data/Lopen_Brook_DTM.asc"
TMP = "../data/tmp.asc"
XMAX = 886
YMAX = 241
ANGLE = 35

set macro
set view map
set border front
set rmargin at screen 0.875

set xrange [0:XMAX]
set yrange [0:YMAX]
set xlabel 'Eastings (m)'
set ylabel 'Northings (m)'
set cblabel 'Elevation AOD (m)'
set xtics add ("%g" XMAX)
set ytics add ("%g" YMAX)
set palette gray
unset key

# Add comment markers to header
system(sprintf("cp %s %s; sed -i '1,5 s/^/# /' %s", DATA, TMP, TMP))


##################################################################################################################
# PLOT
##################################################################################################################

set output "../images/WB-flow-locations.eps"

ARROW_STYLE = 'nohead lw 2 front'
LABEL_STYLE = 'font ",30" front'

set arrow 1 from 5,195 to 5,175 @ARROW_STYLE
set arrow 2 from 115,165 to 125,185 @ARROW_STYLE
set arrow 3 from 232,137 to 240,160 @ARROW_STYLE
set arrow 4 from 332,100 to 335,122 @ARROW_STYLE
set arrow 5 from 875,190 to 838,205 @ARROW_STYLE

set label 1 "A" at 15,200 @LABEL_STYLE
set label 2 "B" at 130,190 @LABEL_STYLE
set label 3 "C" at 245,165 @LABEL_STYLE
set label 4 "D" at 340,125 @LABEL_STYLE
set label 5 "E" at 810,200 @LABEL_STYLE

set angles degrees
set arrow 10 from graph 0.94,0.15 length graph 0.03 angle (90-ANGLE) size graph 0.02,15,45 filled front
set arrow 11 from graph 0.94,0.15 length graph 0.04 angle (270-ANGLE) nohead front
set arrow 12 from graph 0.94,0.15 length graph 0.02 angle (180-ANGLE) nohead front
set arrow 13 from graph 0.94,0.15 length graph 0.02 angle (360-ANGLE) nohead front
set label 10 'N' at graph 0.94,0.15 center rotate by (360-ANGLE) offset graph (0.05*cos(90-ANGLE)),(2*0.05*sin(90-ANGLE)) front

plot TMP matrix u 1:(YMAX-$2):3 w image

# Remove tmp file
!rm @TMP
