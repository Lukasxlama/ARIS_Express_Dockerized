#!/bin/bash

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$DIR"
mkdir -p "./ARIS_Models"

echo "Checking/Building ARIS Express Image (BuildKit)..."
export DOCKER_BUILDKIT=1
docker buildx build -t aris-express . --load

xhost +local:docker > /dev/null

echo "Starting ARIS Express..."
docker run -d --rm \
    --name aris_app \
    --net=host \
    -e DISPLAY=$DISPLAY \
    -e _JAVA_AWT_WM_NONREPARENTING=1 \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v "$HOME/.Xauthority:/root/.Xauthority:rw" \
    -v "./ARIS_Models:/root/Documents/ARIS_Express" \
    --device /dev/dri:/dev/dri \
    aris-express
