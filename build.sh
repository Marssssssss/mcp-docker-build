#!/bin/bash

# Build script for MCP CLI Development Environment Docker image

set -e

echo "Building MCP CLI Development Environment Docker image..."

# Build the Docker image
docker build -t mcp-dev:latest .

echo ""
echo "Build completed successfully!"
echo ""
echo "Available commands:"
echo "  docker run -it --rm mcp-dev:latest"
echo "  docker-compose up -d"
echo ""
echo "To start development environment:"
echo "  docker-compose run --rm mcp-dev"
echo ""
echo "To build and run in one command:"
echo "  docker build -t mcp-dev:latest . && docker run -it --rm mcp-dev:latest"
