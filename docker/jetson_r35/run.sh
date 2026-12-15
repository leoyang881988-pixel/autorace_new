#!/bin/bash

IMAGE_NAME="my_jetson_r35"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

MOUNT_DIR=$(dirname "$(dirname "$(cd "$(dirname "$0")" && pwd)")")

echo -e "${YELLOW}Running Docker container from image '$IMAGE_NAME'...${NC}"

docker run -it --rm \
           -v /dev:/dev \
           -v "$MOUNT_DIR":/workspace \
           -v /tmp/.X11-unix:/tmp/.X11-unix \
           -v ${HOME}/.Xauthority:/root/.Xauthority:rw \
           -e DISPLAY=$DISPLAY \
           -e QT_X11_NO_MITSHM=1 \
           -e XAUTHORITY=/root/.Xauthority \
           --net=host \
           --ipc=host \
           --privileged \
           --runtime nvidia \
           "$IMAGE_NAME"

if [ $? -eq 0 ]; then
  echo -e "${GREEN}Success:${NC} Docker container exited successfully."
else
  echo -e "${RED}Error:${NC} Docker container failed to run."
  exit 1
fi