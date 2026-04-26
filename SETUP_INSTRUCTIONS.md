# Setup Instructions for Docker Hub & GitHub

## Step 1: Push Docker Image to Docker Hub

### Prerequisites
- Docker Hub account (sign up at https://hub.docker.com)
- Docker installed and running

### Steps

1. **Login to Docker Hub**
   ```bash
   docker login
   ```
   Enter your Docker Hub username and password

2. **Tag the image with your Docker Hub username**
   ```bash
   docker tag hermes-vps:latest YOUR_DOCKERHUB_USERNAME/hermes-agent-docker-vps:latest
   docker tag hermes-vps:latest YOUR_DOCKERHUB_USERNAME/hermes-agent-docker-vps:v1.0
   ```

3. **Push to Docker Hub**
   ```bash
   docker push YOUR_DOCKERHUB_USERNAME/hermes-agent-docker-vps:latest
   docker push YOUR_DOCKERHUB_USERNAME/hermes-agent-docker-vps:v1.0
   ```

4. **Verify on Docker Hub**
   - Go to https://hub.docker.com/repositories
   - Your repository should be listed

## Step 2: Create GitHub Repository

### Prerequisites
- GitHub account (sign up at https://github.com)
- Git installed on your machine

### Steps

1. **Create a new repository on GitHub**
   - Go to https://github.com/new
   - Repository name: `hermes-agent-docker-vps`
   - Description: "Docker VPS container for running Hermes Agent locally"
   - Make it Public (so others can discover it)
   - Do NOT initialize with README, .gitignore, or license
   - Click "Create repository"

2. **Add the repository as remote**
   ```bash
   cd C:\work-and-code\hermes-agent-docker-vps
   git remote add origin https://github.com/YOUR_USERNAME/hermes-agent-docker-vps.git
   git branch -M main
   git push -u origin main
   ```

3. **If GitHub asks for credentials**
   - Use your GitHub username
   - For password, use a Personal Access Token (PAT):
     - Go to GitHub → Settings → Developer settings → Personal access tokens
     - Generate new token with `repo` and `workflow` scopes
     - Copy and paste as password

## Step 3: Update README with Your Info

Edit the README.md and replace:
- `[YOUR_DOCKERHUB_USERNAME]` with your actual Docker Hub username
- `[YOUR_USERNAME]` with your GitHub username

Example:
```bash
# Before:
docker pull [YOUR_DOCKERHUB_USERNAME]/hermes-agent-docker-vps:latest

# After:
docker pull johndoe/hermes-agent-docker-vps:latest
```

Then commit and push:
```bash
git add README.md
git commit -m "Update README with Docker Hub username"
git push
```

## Step 4: Add Topics to GitHub Repo (Optional)

Make your repo more discoverable:
- Go to your GitHub repo
- Click "Settings" → "Topics"
- Add: `docker`, `hermes-agent`, `vps`, `ssh`, `ai-agent`

## Step 5: Verify Everything Works

Test from a fresh start:

```bash
# Pull from Docker Hub
docker pull YOUR_DOCKERHUB_USERNAME/hermes-agent-docker-vps:latest

# Run container
docker run -d --name test-hermes -p 2222:22 YOUR_DOCKERHUB_USERNAME/hermes-agent-docker-vps:latest

# Test SSH
ssh hermes@localhost -p 2222
# Password: hermes123

# Test Hermes installation
curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash
```

## Success! 🎉

Your repository is now public and ready for others to use:
- **Docker Hub**: https://hub.docker.com/r/YOUR_DOCKERHUB_USERNAME/hermes-agent-docker-vps
- **GitHub**: https://github.com/YOUR_USERNAME/hermes-agent-docker-vps

## Optional: Add GitHub Actions CI/CD

Create `.github/workflows/docker-build.yml` to automatically build and push to Docker Hub on push:

```yaml
name: Build and Push Docker Image

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: docker/setup-buildx-action@v2
      - uses: docker/login-action@v2
        with:
          username: ${{ secrets.DOCKER_USERNAME }}
          password: ${{ secrets.DOCKER_PASSWORD }}
      - uses: docker/build-push-action@v4
        with:
          context: .
          push: true
          tags: |
            ${{ secrets.DOCKER_USERNAME }}/hermes-agent-docker-vps:latest
            ${{ secrets.DOCKER_USERNAME }}/hermes-agent-docker-vps:${{ github.sha }}
```

Then add your Docker Hub credentials as GitHub secrets:
- Go to Settings → Secrets and variables → Actions
- Add `DOCKER_USERNAME` and `DOCKER_PASSWORD`
