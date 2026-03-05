#!/bin/bash

# Script to enter mcp-dev container, create it if it doesn't exist

echo "MCP Development Environment"
echo "==========================="

# First, check if container exists and is running
if docker ps --filter "name=mcp-dev" --format "{{.Names}}" | grep -q "mcp-dev"; then
    echo "Container is running. Attaching..."
    docker exec -it mcp-dev /bin/bash
    exit 0
fi

# Check if container exists but is stopped
if docker ps -a --filter "name=mcp-dev" --format "{{.Names}}" | grep -q "mcp-dev"; then
    echo "Container exists but is stopped. Starting..."
    docker start mcp-dev
    sleep 2
    echo "Attaching to container..."
    docker exec -it mcp-dev /bin/bash
    exit 0
fi

# Container doesn't exist, check if image exists
echo "Container doesn't exist."

if docker images mcp-dev --format "{{.Repository}}" | grep -q "mcp-dev"; then
    echo "Image exists. Creating and starting container..."
else
    echo "Image doesn't exist. Building image first..."
    ./build.sh
    if [ $? -ne 0 ]; then
        echo "Build failed. Exiting."
        exit 1
    fi
fi

echo "Creating and starting mcp-dev container..."
docker run -it --name mcp-dev -v "$(pwd):/workspace" mcp-dev:latest

echo "Done."
