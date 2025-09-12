#!/bin/bash
xhost +local:root
docker run -e DISPLAY=:0            -v /tmp/.X11-unix:/tmp/.X11-unix            -v /home/wipf/.Xauthority:/root/.Xauthority            --net=host            --rm -it x
