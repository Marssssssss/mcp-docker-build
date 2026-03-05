# MCP CLI Development Environment Dockerfile
# This Docker image provides a complete development environment for Model Context Protocol (MCP) CLI tools

# Use Debian 12 as base image
FROM debian:12

# Set environment variables to avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

# Update package list and install essential tools
RUN apt-get update && apt-get install -y \
    # Basic development tools
    curl \
    wget \
    git \
    build-essential \
    ca-certificates \
    gnupg \
    # Python and pip
    python3 \
    python3-pip \
    python3-venv \
    # Additional useful tools
    vim \
    nano \
    less \
    jq \
    # Clean up
    && rm -rf /var/lib/apt/lists/*

# Install Python MCP packages using virtual environment
RUN python3 -m venv /opt/mcp-venv \
    && /opt/mcp-venv/bin/pip install --no-cache-dir \
        mcp \
        mcp[cli]
ENV PATH="/opt/mcp-venv/bin:${PATH}"

# Create a working directory
WORKDIR /workspace

# Create a non-root user for better security
RUN useradd -m -s /bin/bash developer && \
    chown -R developer:developer /workspace
USER developer

# Set up shell with useful aliases
RUN echo 'alias mcp-help="echo \"MCP Development Environment - Available tools:\n- Python: mcp, mcp[cli]\""' >> ~/.bashrc && \
    echo 'export PS1="\[\033[01;32m\]mcp-dev:\[\033[00m\] \[\033[01;34m\]\w\[\033[00m\] \$ "' >> ~/.bashrc

# Default command
CMD ["/bin/bash", "-l"]
