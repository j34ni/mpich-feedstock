#!/bin/bash
set -ex
WORK=${WORK:-$PWD}
REPO_URL=${REPO_URL:-https://github.com/j34ni/mpich-feedstock}
BRANCH=${BRANCH:-aarch64}

cd "$WORK"
if [ ! -d mpich-feedstock ]; then
  git clone "$REPO_URL"
fi
cd mpich-feedstock
git fetch origin
git checkout "$BRANCH"
git reset --hard "origin/$BRANCH"

export HOME="$WORK"
rattler-build build -r recipe -m recipe/conda_build_config.yaml -o recipe/output
ls -la recipe/output/linux-aarch64/
