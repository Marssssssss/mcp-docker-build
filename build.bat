@echo off
REM Build script for MCP CLI Development Environment Docker image (Windows version)

echo Building MCP CLI Development Environment Docker image...

REM Build the Docker image
docker build -t mcp-dev:latest .

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Build completed successfully!
    echo.
    echo Available commands:
    echo   docker run -it --rm mcp-dev:latest
    echo   docker-compose up -d
    echo.
    echo To start development environment:
    echo   docker-compose run --rm mcp-dev
    echo.
    echo To build and run in one command:
    echo   docker build -t mcp-dev:latest . ^&^& docker run -it --rm mcp-dev:latest
) else (
    echo.
    echo Build failed with error code %ERRORLEVEL%
    exit /b %ERRORLEVEL%
)
