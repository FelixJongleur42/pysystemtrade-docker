# Use official Ubuntu as base image
FROM ubuntu:22.04

# Set environment variables to avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update and install dependencies
RUN apt-get update && \
    apt-get install -y software-properties-common && \
    add-apt-repository ppa:deadsnakes/ppa && \
    apt-get update && \
    apt-get install -y python3.10 python3.10-venv python3.10-dev python3-pip build-essential git && \
    rm -rf /var/lib/apt/lists/*

# Set python3.10 as default python3
RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.10 1

# Verify installation
RUN python3 --version && pip3 --version

# Create a system user 'pysystemtrade' with home at /opt/pysystemtrade
RUN useradd -r -s /bin/bash -d /opt/pysystemtrade pysystemtrade
# Create application directory and set ownership
RUN mkdir -p /opt/pysystemtrade && chown pysystemtrade:pysystemtrade /opt/pysystemtrade
# Set working directory
WORKDIR /opt/pysystemtrade
# Switch to the system user
USER pysystemtrade
# Clone the repository and checkout the specified tag
# Arguments for repo URL and tag. Declare as late as possible to allow for layer caching
ARG REPO_URL="https://github.com/robcarver17/pysystemtrade.git"
RUN git clone "$REPO_URL" .
ARG REPO_REF="1.8.2"
RUN git checkout "$REPO_REF"
# Set up Python virtual environment and install dependencies
RUN python3 -m venv .venv && \
    . .venv/bin/activate && \
    pip install --upgrade pip setuptools && \
    pip install -r requirements.txt && \
    python -m pip install .

CMD ["bash"]
