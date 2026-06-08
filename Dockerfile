FROM ros:jazzy-ros-base-noble

SHELL ["/bin/bash", "-o", "pipefail", "-c"]
LABEL org.opencontainers.image.source="https://github.com/bjoernellens1/splatograph-basalt-mola" \
      org.opencontainers.image.description="ROS2 Jazzy MOLA container for Splatograph pose input" \
      org.opencontainers.image.licenses="BSD-3-Clause"

ENV ROS_DISTRO=jazzy \
    DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      ros-jazzy-mola \
      ros-jazzy-mola-lidar-odometry \
    && rm -rf /var/lib/apt/lists/*

COPY scripts/slam-launch /usr/local/bin/slam-launch
COPY scripts/smoke.sh /usr/local/bin/splatograph-smoke
RUN chmod +x /usr/local/bin/slam-launch /usr/local/bin/splatograph-smoke

ENTRYPOINT ["/ros_entrypoint.sh"]
CMD ["slam-launch"]
