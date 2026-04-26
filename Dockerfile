# VPS-like container for Hermes Agent
FROM ubuntu:22.04

# Update system and install SSH server and required tools
RUN apt-get update && apt-get install -y \
    openssh-server \
    sudo \
    curl \
    wget \
    git \
    nano \
    vim \
    xz-utils \
    && rm -rf /var/lib/apt/lists/*

# Create SSH directory
RUN mkdir -p /run/sshd

# Create a non-root user for SSH access
RUN useradd -m -s /bin/bash hermes && \
    echo "hermes:hermes123" | chpasswd && \
    usermod -aG sudo hermes

# SSH configuration
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Expose SSH port
EXPOSE 22

# Start SSH daemon
CMD ["/usr/sbin/sshd", "-D"]
