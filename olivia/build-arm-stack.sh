#!/bin/bash
set -ex
WORK=${WORK:-$PWD}
cd "$WORK"

CHANS="-c j34ni -c conda-forge"
for R in hdf5-mpich-conda pnetcdf-mpich-conda netcdf-c-mpich-conda netcdf-fortran-mpich-conda; do
  [ -d "$R" ] || git clone "https://github.com/j34ni/$R"
  cd "$WORK/$R"
  git fetch origin
  git checkout main
  git reset --hard origin/main
  rattler-build build -r recipe -m recipe/conda_build_config.yaml \
    --channel-priority strict $CHANS --output-dir recipe/output
  CHANS="$CHANS -c file://$WORK/$R/recipe/output"
  cd "$WORK"
done

find "$WORK" -path '*/recipe/output/linux-aarch64/*.conda'
