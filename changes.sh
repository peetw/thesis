#!/bin/sh

# ------------------------------------------------------------------------------------------------
# Use git-latexdiff to create a pdf highlighting changes from previous Thesis version
#
# Usage: $1 SHA key of previous commit; $2 commit to be compared to (optional - defaults to HEAD)
# ------------------------------------------------------------------------------------------------

git-latexdiff --verbose --bibtex --main Thesis.tex --output changes.pdf $1 $2
