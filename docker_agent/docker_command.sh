#!/bin/bash

# Get the Docker group ID from the host
DOCKER_GID=$(getent group docker | cut -d: -f3)
echo "Docker group GID: $DOCKER_GID"

# Stop and remove existing container if it exists
docker stop jenkins-docker-agent 2>/dev/null || true
docker rm jenkins-docker-agent 2>/dev/null || true

# Build the image with the correct Docker GID
docker build --build-arg DOCKER_GID=$DOCKER_GID -t jenkins-agent .

# Run the container with proper permissions
docker run -d --restart=always \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v jenkins-data:/var/jenkins_home \
  -e "JENKINS_AGENT_SSH_PUBKEY=$(cat ~/.ssh/id_rsa.pub)" \
  --group-add $DOCKER_GID \
  --name jenkins-docker-agent \
  jenkins-agent

echo "Container started. Testing Docker access..."

# Wait a moment for container to start
sleep 3

# Test Docker access inside the container
docker exec jenkins-docker-agent docker --version
docker exec jenkins-docker-agent docker ps

echo "Setup complete!"