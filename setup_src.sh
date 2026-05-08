#!/bin/bash


#
# clones the repo
#
clonseRepo()
{
    MESSAGE="$1"
    URL="$2"
    BRANCH="$3"

    echo ""
    echo "${MESSAGE}"
    git clone -b ${BRANCH} ${URL}
}



#
# start from here
#

if [ -d "./src" ]
then
    rm -fr src > /dev/null 2>&1
fi

mkdir -p src > /dev/null
cd src

clonseRepo \
    "clone ros2_control_demos" \
    "https://github.com/ros-controls/ros2_control_demos" \
    "jazzy"

clonseRepo \
    "clone topic_based_ros2_control" \
    "https://github.com/PickNikRobotics/topic_based_ros2_control.git" \
    "main"

cd ..

echo ""
echo "build the sources with the following command, and ensure ROS 2 setup.sh sources out"
echo "export ROS_DISTRO=\"jazzy\""
echo "rosdep install -r --from-paths . --ignore-src --rosdistro $ROS_DISTRO -y"
echo "colcon build"
echo ""

exit 0
