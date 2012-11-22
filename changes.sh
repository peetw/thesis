#!/bin/sh

# ------------------------------------------------------------------------------------------------
# Use git-latexdiff to create a pdf highlighting changes from previous paper version
#
# Usage: ./changes [old-SHA] [new-SHA]
#	$1 key of previous commit (defaults to initial commit)
#	$2 key of commit to be compared to (defaults to HEAD)
# ------------------------------------------------------------------------------------------------

# Parse command line options
if [ $# = 0 ]; then
	OLD="17470fc"
	NEW="HEAD"
elif [ $# = 1 ]; then
	OLD=$1
	NEW="HEAD"
else
	OLD=$1
	NEW=$2
fi

# Run latexdiff using the two commit snapshots
git-latexdiff --verbose --bibtex --mode errorstopmode --main Thesis.tex --output changes.pdf $OLD $NEW

# Reset git index
git reset --mixed HEAD > /dev/null
