# Hermes Agent Docker VPS

A ready-to-use Docker container configured as a VPS environment for running [Hermes Agent](https://github.com/NousResearch/hermes-agent) by Nous Research.

## 🎯 Purpose

This repository provides an easy way to get started with Hermes Agent without cluttering your local machine. Instead of installing Hermes Agent directly on your computer, you can:

- Run it inside a Docker container that behaves like a VPS
- SSH into the container and install/configure the agent
- Keep your host machine clean and separate
- Eventually migrate the entire setup to a real VPS with minimal changes

**Perfect for:** Testing Hermes Agent locally before deploying to production VPS.

## 📋 What's Included

- Ubuntu 22.04 base image
- SSH server pre-configured for remote access
- All dependencies needed for Hermes Agent installation:
  - Python 3.11+
  - Git
  - Node.js support
  - `xz-utils` (required for Node.js extraction)
  - curl, wget, nano, vim
- Non-root user with sudo privileges for security

## 🚀 Quick Start

### Prerequisites
- Docker installed and running
- SSH client (included on Windows 10+, macOS, Linux)

### Option 1: Using Pre-built Image (Recommended)

```bash
# Pull the image from Docker Hub
docker pull [YOUR_DOCKERHUB_USERNAME]/hermes-agent-docker-vps:latest

# Run the container
docker run -d --name hermes-vps -p 2222:22 [YOUR_DOCKERHUB_USERNAME]/hermes-agent-docker-vps:latest

# SSH into the container
ssh hermes@localhost -p 2222
# Password: hermes123
```

### Option 2: Build Locally

```bash
# Clone this repository
git clone https://github.com/[YOUR_USERNAME]/hermes-agent-docker-vps.git
cd hermes-agent-docker-vps

# Build the image
docker build -t hermes-agent-vps:latest .

# Run the container
docker run -d --name hermes-vps -p 2222:22 hermes-agent-vps:latest

# SSH into the container
ssh hermes@localhost -p 2222
# Password: hermes123
```

### Option 3: Using Docker Compose (Easiest)

```bash
# Run with docker-compose
docker-compose up -d

# SSH into the container
ssh hermes@localhost -p 2222
# Password: hermes123
```

## 🔧 Installing Hermes Agent

Once you're SSH'd into the container:

```bash
curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash
```

The installer will:
- Download and configure uv package manager
- Install Python 3.11
- Install Node.js 22 LTS
- Set up the Hermes Agent environment

Follow the on-screen prompts to complete the installation.

## 📡 SSH Connection Details

| Setting | Value |
|---------|-------|
| **Host** | `localhost` |
| **Port** | `2222` |
| **Username** | `hermes` |
| **Password** | `hermes123` |
| **Command** | `ssh hermes@localhost -p 2222` |

## 🔐 Security Notes

- ⚠️ **For development only**: The default password is simple for ease of use in local testing
- The `hermes` user has sudo privileges but is non-root
- Root SSH login is disabled for security
- Consider changing the password after first login: `passwd`

## 📂 Container Management

### View running containers
```bash
docker ps
```

### Stop the container
```bash
docker stop hermes-vps
```

### Start a stopped container
```bash
docker start hermes-vps
```

### Remove the container
```bash
docker rm hermes-vps
```

### Remove the image
```bash
docker rmi hermes-agent-vps:latest
```

## 🐛 Troubleshooting

### SSH Connection Refused
- Ensure Docker daemon is running
- Check if container is running: `docker ps`
- Verify port 2222 is not in use: `netstat -an | grep 2222`

### "Host key has changed" Error
Remove the old host key:
```bash
ssh-keygen -R [localhost]:2222
```
Then try connecting again.

### Installation Script Fails
Make sure you're running the latest image that includes all dependencies:
```bash
docker pull [YOUR_DOCKERHUB_USERNAME]/hermes-agent-docker-vps:latest
```

## 📝 Customization

### Changing SSH Port
Modify the port mapping in docker run:
```bash
docker run -d --name hermes-vps -p 3333:22 hermes-agent-vps:latest
# Then SSH with: ssh hermes@localhost -p 3333
```

### Changing Default Password
1. SSH into the container
2. Run: `passwd`
3. Follow the prompts

### Adding More Tools
Edit the Dockerfile to add additional packages in the `apt-get install` line.

## 🚀 Moving to Production VPS

Once you're comfortable with Hermes Agent:

1. **Test thoroughly** in this Docker environment
2. **Choose a VPS provider** (AWS, DigitalOcean, Linode, etc.)
3. **SSH into your VPS** and follow the same Hermes Agent installation steps
4. Your experience will be identical since the VPS is a Linux environment
5. Configure your VPS based on your learnings from this Docker setup

## 📚 Resources

- [Hermes Agent GitHub](https://github.com/NousResearch/hermes-agent)
- [Hermes Agent Documentation](https://docs.nous.ai/hermes)
- [Docker Documentation](https://docs.docker.com/)

## 🤝 Contributing

Found a bug or have suggestions? Feel free to open an issue or submit a pull request!

## 📄 License

This Docker configuration is provided as-is for learning and testing purposes.

## ⭐ Support

If this helped you, please consider starring the repository! It helps others discover this resource.

---

**Ready to get started?** Follow the Quick Start section above!
