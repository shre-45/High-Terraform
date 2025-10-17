#!/bin/bash
set -e

# Update packages
sudo apt-get update -y

# Install Nginx
sudo apt-get install -y nginx

# Enable and start the service
sudo systemctl enable nginx
sudo systemctl start nginx

# Add your custom app installations below
# Example:
# sudo apt-get install -y git curl unzip
# sudo systemctl restart nginx

echo "Nginx and additional packages installed successfully!"

# Arguments: $1 = admin username
ADMIN_USER=$1

# Update and install dependencies
#Install Docker
sudo apt update
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker



# --- Install Docker Compose using apt (simpler method) ---
# --- Install Docker Compose (Official Binary) ---
DOCKER_COMPOSE_VERSION="2.23.3"
sudo curl -L "https://github.com/docker/compose/releases/download/v${DOCKER_COMPOSE_VERSION}/docker-compose-$(uname -s)-$(uname -m)" \
  -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Verify installation
docker-compose --version

# Add user to docker group
sudo usermod -aG docker azureuser

# Clone the microservice repo (if it doesn't exist)
cd /home/azureuser
if [ ! -d "microservice" ]; then
  git clone https://github.com/shre-45/microservice.git
fi

# Go into your app folder
cd microservice/Microservice

# Run app via Docker Compose
sudo docker-compose up -d