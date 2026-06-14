# Splatograph MOLA ROS2 Jazzy Container

CPU/AMD-compatible ROS2 Jazzy MOLA image for Splatograph pose input.

## Image

```bash
docker pull ghcr.io/bjoernellens1/splatograph-basalt-mola:jazzy
```

## Run

```bash
docker compose up slam
```

For bag replay from `./bags`:

```bash
BAG_PATH=/bags/input docker compose --profile bag up bag slam
```

For Splatograph integration:

```bash
docker compose -f compose.splatograph.yml up
```

## ROS Contract

Default input/output topics are documented in `config/default.yaml`. Provider output is normalized for Splatograph around `/slam/pose`, `/slam/odom`, `/slam/path`, and `/tf` where the upstream method publishes those streams.

## Upstream

- Upstream: https://github.com/MOLAorg/mola
- Packaged entrypoint: `ros-jazzy-mola`, `ros-jazzy-mola-lidar-odometry`
- ROS distro: Jazzy
- Platform: `linux/amd64`
- Runtime policy: CPU/AMD-compatible, no NVIDIA runtime dependency

## Ecosystem

This is part of the **Splatograph** streaming 3DGS stack. See
[bjoernellens1/splatograph/docs/ECOSYSTEM_CONTRIBUTIONS.md](https://github.com/bjoernellens1/splatograph/blob/main/docs/ECOSYSTEM_CONTRIBUTIONS.md)
for the full dependency graph, per-repo contributions, and AMD/ROCm
(gfx1151) + NVIDIA/CUDA port notes.

## Jazzy Basalt Note

`MOLAorg/mola_vision` `develop@7a1252c33c71de2def6d46866106d4b5ab925849` was evaluated for a source-built Basalt/VIO image, but it does not currently compile against Jazzy's packaged MRPT headers. The observed blockers are MRPT image API/header drift around `mrpt/img/CImagePyramid.h`, `mrpt/img/camera_geometry.h`, and `CImage::extract_patch`. This repository therefore ships the supported Jazzy binary MOLA stack instead of a broken source-build VIO image.

## Smoke Test

```bash
docker build -t ghcr.io/bjoernellens1/splatograph-basalt-mola:jazzy .
docker run --rm ghcr.io/bjoernellens1/splatograph-basalt-mola:jazzy splatograph-smoke
docker compose config
```
