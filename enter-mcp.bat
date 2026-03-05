@echo off
REM Simple script to enter mcp-dev container

echo MCP Development Environment
echo ===========================

REM First, check if container exists and is running
docker ps --filter "name=mcp-dev" --format "{{.Names}}" | findstr "mcp-dev" > nul
if %ERRORLEVEL% EQU 0 (
    echo Container is running. Attaching...
    docker exec -it mcp-dev /bin/bash
    goto :end
)

REM Check if container exists but is stopped
docker ps -a --filter "name=mcp-dev" --format "{{.Names}}" | findstr "mcp-dev" > nul
if %ERRORLEVEL% EQU 0 (
    echo Container exists but is stopped. Starting...
    docker start mcp-dev
    timeout /t 2 /nobreak > nul
    echo Attaching to container...
    docker exec -it mcp-dev /bin/bash
    goto :end
)

REM Container doesn't exist, check if image exists
echo Container doesn't exist.
docker images mcp-dev --format "{{.Repository}}" | findstr "mcp-dev" > nul
if %ERRORLEVEL% EQU 0 (
    echo Image exists. Creating and starting container...
) else (
    echo Image doesn't exist. Building image first...
    call build.bat
    if %ERRORLEVEL% NEQ 0 (
        echo Build failed. Exiting.
        exit /b 1
    )
)

echo Creating and starting mcp-dev container...
docker run -it --name mcp-dev -v "%cd%:/workspace" mcp-dev:latest

:end
echo Done.