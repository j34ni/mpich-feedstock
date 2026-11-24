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
