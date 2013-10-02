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

# Contour variables
xi = 0; xa = XMAX; yi = 0; ya = YMAX;
xl = xi + 0.1*(xa - xi); xh = xa - 0.1*(xa-xi);
yl = yi + 0.1*(ya - yi); yh = ya - 0.1*(ya-yi);
x0 = 0; y0 = 0; b = 0

g(x,y)=(((x > xl && x < xh && y > yl && y < yh) ? (x0 = x, y0 = y) : 1), 1/0)
ws(x,y) = ( (x == x0 && y == y0) ? 1 : 1/0)
lab(x,y) = ( (x == x0 && y == y0) ? stringcolumn(3) : "")

ZERO = "x0 = xi - (xa-xi), y0 = yi - (ya-yi), b = b+1"
SEARCH = "TMP_CNTR index b u 1:(g($1,$2)) notitle"
PLOT = "TMP_CNTR index b u 1:2 w lines lt 1 lw 1.5 lc rgb 'grey' notitle"
SPACE = "TMP_CNTR index b u 1:2:(ws($1,$2)) w points pt 5 ps 1.5 lc rgb 'white' notitle"
LABEL = "TMP_CNTR index b u 1:2:(lab($1,$2)) w labels tc rgb 'grey50' font ',16' notitle"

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
plot @SEARCH, @PLOT, @SPACE, @LABEL, @ZERO, \
@SEARCH, @PLOT, @SPACE, @LABEL, @ZERO, \
@SEARCH, @PLOT, @SPACE, @LABEL, @ZERO, \
@SEARCH, @PLOT, @SPACE, @LABEL, @ZERO, \
@SEARCH, @PLOT, @SPACE, @LABEL, @ZERO, \
@SEARCH, @PLOT, @SPACE, @LABEL, @ZERO, \
@SEARCH, @PLOT, @SPACE, @LABEL

# Remove tmp files
!rm @TMP_DATA @TMP_CNTR
