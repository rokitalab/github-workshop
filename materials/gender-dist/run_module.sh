#!/bin/bash

set -e
set -o pipefail

# Create the output folder if it does not exist
mkdir -p plots

# Plot gender distribution
Rscript --vanilla gender-distribution.R
