#!/bin/bash

apps=("app_1" "app_2" "app_3")

for app in "${apps[@]}"; do
    echo "Starting $app ..."
    docker run --rm -it -d --name $app local_lb_app:v1
done
