#!/bin/bash

# X11: allow connections from the container to the Mac
# xhost + = allow all connections, only ok for local development
xhost +localhost 2>/dev/null
xhost +127.0.0.1 2>/dev/null

# Export UID and GID so docker-compose knows them
export UID=$(id -u)
export GID=$(id -g)

# Start the container, pass through arguments
# "$@" = all arguments passed to start.sh
docker compose run --rm plasma-dev "$@"