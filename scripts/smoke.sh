#!/usr/bin/env bash
set -eo pipefail
source /opt/ros/${ROS_DISTRO:-jazzy}/setup.bash
ros2 pkg prefix mola_lidar_odometry >/dev/null
ros2 pkg prefix mola_bridge_ros2 >/dev/null
test -f /opt/ros/jazzy/share/mola_lidar_odometry/mola-cli-launchs/lidar_odometry_ros2.yaml
command -v mola-cli >/dev/null
command -v slam-launch >/dev/null
