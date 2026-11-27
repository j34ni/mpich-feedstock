# aarch64 (Grace) package build

Native build of `mpich 5.1.0a1` (shs stack, ch4:ofi + CXI) on Olivia `accel`
nodes with `--gpus=0` (billing 0.0 hours, verified 2026-11-24).
Toolchain: `rattler-build` inside an Ubuntu 24.04 apptainer container
(glibc 2.39, same as the published linux-64 packages).

## Run

```sh
git clone -b aarch64 https://github.com/j34ni/mpich-feedstock
cd mpich-feedstock/olivia
sbatch job-build-arm.sh
```

Package output: `olivia/mpich-arm/mpich-feedstock/recipe/output/linux-aarch64/*.conda`
(plus `linux-aarch64/repodata.json`).

## Upload (manual)

```sh
anaconda upload <the .conda file>
```

## Downstream stack (hdf5 / pnetcdf / netcdf-c / netcdf-fortran)

`mpich` is taken from the `j34ni` channel (aarch64), the packages built by the
previous step are fed to the next one as `file://` channels, in dependency
order. Compiler pins come from each feedstock's `conda_build_config.yaml`
(gcc 12.2.0, `c_stdlib: system`), same as the mpich build.

```sh
cd mpich-feedstock/olivia
sbatch job-build-arm-stack.sh
```

Package output: `olivia/<feedstock>/recipe/output/linux-aarch64/*.conda`.

```sh
anaconda upload hdf5-mpich-conda/recipe/output/linux-aarch64/*.conda \
  pnetcdf-mpich-conda/recipe/output/linux-aarch64/*.conda \
  netcdf-c-mpich-conda/recipe/output/linux-aarch64/*.conda \
  netcdf-fortran-mpich-conda/recipe/output/linux-aarch64/*.conda
```
