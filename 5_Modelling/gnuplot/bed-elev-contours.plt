#!/usr/bin/env gnuplot

##################################################################################################################
# SETTINGS
##################################################################################################################

# Data files and variables
DATA = "../data/Lopen_Brook_DTM.asc"
TMP_DATA = "tmp.asc"
TMP_CNTR = "contours.dat"
YMAX = 241

# Remove first 5 lines to ensure grid format
system(sprintf("tail -n +6 %s > %s", DATA, TMP_DATA))

set macro


##################################################################################################################
# PLOT
##################################################################################################################

# Create contour isolines
unset surface
set contour
set cntrparam levels 10
set table TMP_CNTR
splot TMP_DATA matrix u 1:(YMAX-$2):3
unset table

# Plot contours with labels
plot TMP_CNTR u 1:2 with lines lw 1.5 lc rgb 'grey' notitle

# Remove tmp files
!rm @TMP_DATA @TMP_CNTR
